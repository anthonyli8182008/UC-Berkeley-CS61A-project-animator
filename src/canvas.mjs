// The canvas animation loop. Gleam computes every path once, whenever the code
// or the shape slider changes, and pushes it here via `setDrawing`. One
// requestAnimationFrame loop owns the clock.
//
// Each frame clears and redraws the revealed prefixes. The clock is not a
// trail, and the camera is not part of the clock: `setDrawing`, `setSpeed`,
// and `resetClock` do not read or write it.
//
// The paint path is WebGL2 when the canvas can create that context. The ribbon
// lies in the plane z = 0. A program point (x, y) is world (x, -y, 0), so a
// downward y still points down the screen when the camera looks at the sheet
// from in front. Width is thickness in that world, not gl.lineWidth. Round
// caps and round joins come from the fragment's distance to the centerline.
// Below one pixel of screen width the footprint stays one pixel and the
// coverage drops, so a grazing turn thins the stroke instead of deleting it.
// The quads are the sheet, expanded in the plane; they are not turned to face
// the camera. When the projected width is under that one-pixel floor, the
// vertices are pushed out in clip space only far enough for the footprint and
// the antialias fringe to have fragments.
//
// If WebGL2 is missing, or the page is opened with ?renderer=2d, the step 3
// 2D loop draws the same prefixes. That loop has no camera and no handmade
// perspective. A canvas has one context mode, so WebGL2 is requested before
// "2d" is ever tried.
//
// Values cross the Gleam/JS boundary directly — no JSON: a Gleam record arrives
// as an object with named fields, and a Gleam list is iterable.


let canvas = null;
let ctx = null;
let gl = null;
let mode = null; // "webgl" or "2d", chosen per canvas element
// { paths: [{ pts: Float64Array [x0,y0,...], thickness, color, start, end }] }
let drawing = null;
let rate = 1; // a multiple of normal speed; negative plays the drawing backward
let clock = 0; // the drawing's time, in tenths of a second, in [0, endClock]
let lastTs = 0;
let running = false;
let framesWithoutCanvas = 0;

const TENTHS_PER_SECOND = 10;
// How many frames (about 10 seconds' worth) to wait for the canvas to appear
// before reporting that it hasn't.
const MAX_FRAMES_WITHOUT_CANVAS = 600;
// Device-pixel ceiling for the bitmap. The buffer is the CSS size times
// min(devicePixelRatio, 2), then scaled down uniformly so it stays inside this.
const MAX_BITMAP_WIDTH = 3840;
const MAX_BITMAP_HEIGHT = 2160;

// The sheet's clear color, the same hex as the page and the canvas CSS background.
const CLEAR = [0x24 / 255, 0x0d / 255, 0x00 / 255, 1];

// Opening camera. Fixed, not fitted to the paths. See the plan's camera section.
const FOV_Y_DEG = 50;
const NEAR = 50;
const FAR = 12000;
const OPEN_DIST = 1035.57;
const MIN_DIST = 900;
const MAX_DIST = 6000;
const OPEN = OPEN_DIST / Math.sqrt(3);
const POLE_EPS = 1e-6;
const DAMPING = 0.05;
const ROTATE_SPEED = 1;
const ZOOM_SPEED = 1;
const PAN_SPEED = 1;
const KEY_PAN_SPEED = 7;
// Rougier's filter radius, in pixels. The Gaussian fringe is exhausted by ~2.5px.
const AA_PX = 1;
const FRINGE_PX = 2.5;

const WEBGL_ATTRIBS = {
  antialias: true,
  depth: true,
  alpha: false,
  powerPreference: "default",
  preserveDrawingBuffer: false,
  failIfMajorPerformanceCaveat: false,
};

// Replace the drawing being animated. `pathList` is the List(RenderPath) built
// by render.gleam; each path's points are packed into a flat Float64Array so
// the per-frame draw loop touches only contiguous numbers.
export function setDrawing(pathList) {
  const paths = [];
  for (const p of pathList) {
    const flat = [];
    for (const q of p.points) flat.push(q.x, q.y);
    paths.push({
      pts: new Float64Array(flat),
      thickness: p.thickness,
      color: p.color,
      start: p.start,
      end: p.end,
    });
  }
  // Keep the current clock across drawing swaps: dragging the shape slider on an
  // already-finished drawing shows the new shape complete, rather than restarting.
  // `endClock` is the moment the last path finishes drawing, past which the frame
  // loop holds time still (see frame).
  drawing = { paths, endClock: drawingEndClock(paths) };
  if (!running) {
    running = true;
    lastTs = performance.now();
    requestAnimationFrame(frame);
  }
}

// The clock at which every path has fully drawn — the largest per-path finish
// time (u = 1). A path finishes at its `end` time, or right at `start` when it
// has no positive duration (end ≤ start, an instant path). An empty drawing
// has nothing to finish, so time runs on unbounded (Infinity).
function drawingEndClock(paths) {
  let end = Infinity;
  for (const p of paths) {
    const finish = Math.max(p.start, p.end);
    end = end === Infinity ? finish : Math.max(end, finish);
  }
  return end;
}

export function setSpeed(r) {
  rate = r;
}

// Jump the animation back to clock 0. An instant path is complete, and any
// other path with clock >= start shows its start cap.
export function resetClock() {
  clock = 0;
}

function frame(ts) {
  // Cap dt so a backgrounded/paused tab can't jump the clock far ahead.
  const dt = Math.min((ts - lastTs) / 1000, 0.1);
  lastTs = ts;
  // The clock runs forward, each path drawing in over its window and then
  // staying; there is no loop back to clock 0. It is bounded at both
  // ends: reverse rewinds only as far as the start (0), and forward stops the
  // instant the last path has fully drawn (endClock), so time never runs on past
  // a finished drawing.
  clock += dt * rate * TENTHS_PER_SECOND;
  clock = clamp(clock, 0, drawing.endClock);
  render();
  requestAnimationFrame(frame);
}

// The element and the pixel ratio the bitmap was last fitted to. The attributes
// are rewritten only when one of those changes, not on every frame.
let sizedFor = null;
let sizedCssW = -1;
let sizedCssH = -1;
let sizedRatio = NaN;

// Match the backing store to the element's CSS size times min(devicePixelRatio, 2).
// If either side would pass 3840×2160, scale that device-pixel size down
// uniformly so the width stays at most 3840 and the height at most 2160.
function ensureSize() {
  const cssW = canvas.clientWidth;
  const cssH = canvas.clientHeight;
  const ratio = window.devicePixelRatio || 1;
  if (
    canvas === sizedFor &&
    cssW === sizedCssW &&
    cssH === sizedCssH &&
    ratio === sizedRatio
  ) {
    return;
  }
  sizedFor = canvas;
  sizedCssW = cssW;
  sizedCssH = cssH;
  sizedRatio = ratio;
  const [w, h] = bitmapPixels(cssW, cssH, ratio);
  if (w > 0 && h > 0 && (canvas.width !== w || canvas.height !== h)) {
    canvas.width = w;
    canvas.height = h;
  }
}

function bitmapPixels(cssW, cssH, pixelRatio) {
  const ratio = Math.min(pixelRatio > 0 ? pixelRatio : 1, 2);
  let w = cssW * ratio;
  let h = cssH * ratio;
  if (w > MAX_BITMAP_WIDTH || h > MAX_BITMAP_HEIGHT) {
    const scale = Math.min(MAX_BITMAP_WIDTH / w, MAX_BITMAP_HEIGHT / h);
    w *= scale;
    h *= scale;
  }
  w = Math.round(w);
  h = Math.round(h);
  // Rounding can land one pixel past the ceiling. Scale again and floor.
  if (w > MAX_BITMAP_WIDTH || h > MAX_BITMAP_HEIGHT) {
    const scale = Math.min(MAX_BITMAP_WIDTH / w, MAX_BITMAP_HEIGHT / h);
    w = Math.floor(w * scale);
    h = Math.floor(h * scale);
  }
  return [w, h];
}

// Find the page's canvas, which Lustre can add to the page after the first drawing
// arrives, and can replace later. Returns whether it is there. A replaced node
// gets its own context; the clock and the camera stay where they are.
function findCanvas() {
  const el = document.getElementById("animation-canvas");
  if (!el) {
    framesWithoutCanvas += 1;
    if (framesWithoutCanvas === MAX_FRAMES_WITHOUT_CANVAS) {
      console.error('The page has no <canvas id="animation-canvas"> element to draw on.');
    }
    return false;
  }
  if (el !== canvas) {
    canvas = el;
    chooseContext(el);
  }
  return true;
}

function wantsFlatFallback() {
  if (typeof location === "undefined") return false;
  return new URLSearchParams(location.search).get("renderer") === "2d";
}

// WebGL2 first. A failed request leaves the mode unset, so "2d" can still run.
// The reverse order would make the 3D context impossible for the life of the element.
function chooseContext(el) {
  gl = null;
  ctx = null;
  glReady = false;
  mode = null;
  if (!wantsFlatFallback()) {
    gl = el.getContext("webgl2", WEBGL_ATTRIBS);
  }
  if (gl) {
    mode = "webgl";
    createGlResources();
    el.addEventListener("webglcontextlost", onContextLost);
    el.addEventListener("webglcontextrestored", onContextRestored);
    bindCameraInput(el);
    el.style.touchAction = "none";
  } else {
    mode = "2d";
    ctx = el.getContext("2d");
  }
}

function render() {
  if (!findCanvas()) return;
  ensureSize();
  if (mode === "webgl") renderSheet();
  else render2d();
}

function render2d() {
  if (!ctx) return;
  const w = canvas.width;
  const h = canvas.height;
  ctx.setTransform(1, 0, 0, 1, 0, 0);
  // Leave the buffer transparent. The canvas element's CSS background is
  // #240d00, the same ground as the page, so the square matches the room
  // before the first stroke and anywhere a stroke has not covered.
  ctx.clearRect(0, 0, w, h);
  // Draw functions work in a 0..1000 world centred on the origin: scale it to
  // fill the canvas and translate (0, 0) to the middle, so positive coordinates
  // run toward the bottom-right corner.
  ctx.setTransform(w / 1000, 0, 0, h / 1000, w / 2, h / 2);
  ctx.lineCap = "round";
  ctx.lineJoin = "round";
  for (const p of drawing.paths) {
    // Each path is revealed by a parameter u ∈ [0, 1] that advances at a steady
    // rate. A path is complete once u reaches 1.
    const u = penU(p);
    // `u` clamps to 0 both before a path starts and at the very instant it
    // does, so it can't tell "not yet" from "just begun". Gate on the start
    // time instead, so a just-begun path is shown at rest at u = 0
    // rather than staying hidden until the clock advances.
    if (clock >= p.start) {
      drawUpToU(p, u);
    }
  }
}

// How much of a path is revealed now: its parameter u ∈ [0, 1], advancing
// linearly from its start time to its end time — 0 before it starts, 1 once
// done. A path with no positive duration (end ≤ start) appears complete the
// moment it starts.
function penU(p) {
  const duration = p.end - p.start;
  if (duration <= 0) return clock >= p.start ? 1 : 0;
  const u = (clock - p.start) / duration;
  return u < 0 ? 0 : u > 1 ? 1 : u;
}

function clamp(x, lo, hi) {
  return x < lo ? lo : x > hi ? hi : x;
}

// Draw the revealed fraction `u` of a path. At 0, only the start cap: a stroke
// of one point does not show a round cap, so fill a disc the thickness wide.
// Between 0 and 1, stroke the prefix, including the partial last segment.
// At 1, stroke the whole path with its round caps.
function drawUpToU(p, u) {
  const pts = p.pts;
  const count = pts.length / 2;
  if (count < 2) return;
  if (u === 0) {
    ctx.beginPath();
    ctx.fillStyle = p.color;
    ctx.arc(pts[0], pts[1], p.thickness / 2, 0, Math.PI * 2);
    ctx.fill();
    return;
  }
  ctx.beginPath();
  ctx.moveTo(pts[0], pts[1]);
  if (u >= 1) {
    for (let i = 1; i < count; i++) ctx.lineTo(pts[2 * i], pts[2 * i + 1]);
  } else {
    const segs = count - 1;
    const f = u * segs;
    const k = Math.min(segs, Math.floor(f));
    for (let i = 1; i <= k; i++) ctx.lineTo(pts[2 * i], pts[2 * i + 1]);
    const frac = f - k;
    if (k < segs && frac > 0) {
      const ax = pts[2 * k];
      const ay = pts[2 * k + 1];
      const bx = pts[2 * k + 2];
      const by = pts[2 * k + 3];
      ctx.lineTo(ax + (bx - ax) * frac, ay + (by - ay) * frac);
    }
  }
  ctx.lineWidth = p.thickness;
  ctx.strokeStyle = p.color;
  ctx.stroke();
}

// ── The sheet (WebGL2) ────────────────────────────────────────────────────────
//
// One instanced quad per revealed segment. A zero-length segment is the start
// cap at u = 0: a disc in the sheet. A longer segment is a capsule in the
// sheet, so a two-point path has round caps and no join, and a longer path
// gets a round join where neighboring capsules overlap. Overlap is composited,
// not added, so stacked caps stay the lamp color.

const VERT = `#version 300 es
precision highp float;

uniform mat4 uViewProj;
uniform vec2 uViewport;

in vec2 aCorner;
in vec2 aP0;
in vec2 aP1;
in float aHalf;
in vec3 aColor;

flat out vec2 fA;
flat out vec2 fB;
flat out float fHalf;
flat out vec3 fColor;
flat out vec2 fN;

void main() {
  float end = aCorner.x;
  float side = aCorner.y;
  vec2 seg = aP1 - aP0;
  float segLen = length(seg);
  vec2 dir = segLen > 1e-6 ? seg / segLen : vec2(1.0, 0.0);
  vec2 N = vec2(-dir.y, dir.x);
  float along = end < 0.5 ? -1.0 : 1.0;
  vec2 center = end < 0.5 ? aP0 : aP1;
  vec2 corner = center + N * (side * aHalf) + dir * (along * aHalf);

  fA = aP0;
  fB = aP1;
  fHalf = aHalf;
  fColor = aColor;
  fN = N;

  vec4 clipCorner = uViewProj * vec4(corner, 0.0, 1.0);
  vec4 clipCenter = uViewProj * vec4(center, 0.0, 1.0);
  vec4 clipAcross = uViewProj * vec4(center + N * aHalf, 0.0, 1.0);
  vec4 clipAlong = uViewProj * vec4(center + dir * (along * aHalf), 0.0, 1.0);
  if (clipCenter.w <= 0.0 || clipAcross.w <= 0.0 || clipAlong.w <= 0.0) {
    gl_Position = clipCorner;
    return;
  }

  vec2 ndcC = clipCenter.xy / clipCenter.w;
  vec2 toPx = 0.5 * uViewport;
  vec2 pxAcross = (clipAcross.xy / clipAcross.w - ndcC) * toPx;
  vec2 pxAlong = (clipAlong.xy / clipAlong.w - ndcC) * toPx;
  float halfPx = length(pxAcross);
  float alongPx = length(pxAlong);
  vec2 acrossDir = halfPx > 1e-3 ? pxAcross / halfPx : vec2(0.0);
  vec2 alongDir = alongPx > 1e-3 ? pxAlong / alongPx : vec2(0.0);
  if (halfPx <= 1e-3) {
    vec2 sdir = alongPx > 1e-3 ? alongDir : vec2(1.0, 0.0);
    acrossDir = vec2(-sdir.y, sdir.x);
  }
  if (alongPx <= 1e-3) {
    alongDir = vec2(-acrossDir.y, acrossDir.x);
    if (along < 0.0) alongDir = -alongDir;
  }

  // Geometric edge, plus the fringe. Under one pixel, the quad still covers
  // half a pixel from the centerline so the footprint can be rasterized.
  float coverAcross = max(halfPx, 0.5) + ${FRINGE_PX.toFixed(1)};
  float coverAlong = max(alongPx, 0.5) + ${FRINGE_PX.toFixed(1)};
  vec2 extraPx = acrossDir * (side * max(coverAcross - halfPx, 0.0))
    + alongDir * max(coverAlong - alongPx, 0.0);
  clipCorner.xy += (extraPx * 2.0 / uViewport) * clipCorner.w;
  gl_Position = clipCorner;
}
`;

const FRAG = `#version 300 es
precision highp float;

uniform mat4 uViewProj;
uniform vec3 uCamPos;
uniform vec3 uCamRight;
uniform vec3 uCamUp;
uniform vec3 uCamBack;
uniform float uTanHalfFovY;
uniform vec2 uViewport;

flat in vec2 fA;
flat in vec2 fB;
flat in float fHalf;
flat in vec3 fColor;
flat in vec2 fN;

out vec4 fragColor;

void main() {
  vec2 ndc = gl_FragCoord.xy / uViewport * 2.0 - 1.0;
  float aspect = uViewport.x / max(uViewport.y, 1.0);
  vec3 ray = uCamRight * (ndc.x * uTanHalfFovY * aspect)
    + uCamUp * (ndc.y * uTanHalfFovY)
    - uCamBack;
  vec3 dir = ray / length(ray);

  // Hit the sheet. Derivatives are taken before any discard so a 2x2 quad
  // stays consistent. A ray parallel to the sheet has no hit.
  float denom = dir.z;
  float safeDenom = abs(denom) < 1e-5 ? (denom < 0.0 ? -1e-5 : 1e-5) : denom;
  float tHit = -uCamPos.z / safeDenom;
  vec2 hit = uCamPos.xy + dir.xy * tHit;

  vec2 ab = fB - fA;
  float abLen2 = dot(ab, ab);
  float param = abLen2 > 1e-10 ? clamp(dot(hit - fA, ab) / abLen2, 0.0, 1.0) : 0.0;
  vec2 closest = fA + ab * param;
  vec2 radial = hit - closest;
  float dist = length(radial);

  vec2 dHx = vec2(dFdx(hit.x), dFdx(hit.y));
  vec2 dHy = vec2(dFdy(hit.x), dFdy(hit.y));
  vec2 grad = dist > 1e-3 ? radial / dist : fN;
  float worldPerPx = max(length(vec2(dot(grad, dHx), dot(grad, dHy))), 1e-4);

  float distPx;
  float halfPx;
  // A ray along the sheet does not meet z = 0. Measure that fragment in
  // screen pixels against the projected ribbon, which is the thin-line case.
  if (abs(denom) < 1e-4 || tHit <= 0.0) {
    vec4 ca = uViewProj * vec4(fA, 0.0, 1.0);
    vec4 cb = uViewProj * vec4(fB, 0.0, 1.0);
    vec4 cn = uViewProj * vec4(fA + fN * fHalf, 0.0, 1.0);
    if (ca.w <= 0.0 || cb.w <= 0.0 || cn.w <= 0.0) {
      discard;
      return;
    }
    vec2 aPx = (ca.xy / ca.w * 0.5 + 0.5) * uViewport;
    vec2 bPx = (cb.xy / cb.w * 0.5 + 0.5) * uViewport;
    vec2 nPx = (cn.xy / cn.w * 0.5 + 0.5) * uViewport;
    vec2 ba = bPx - aPx;
    float baLen2 = dot(ba, ba);
    float t = baLen2 > 1e-6 ? clamp(dot(gl_FragCoord.xy - aPx, ba) / baLen2, 0.0, 1.0) : 0.0;
    distPx = length(gl_FragCoord.xy - (aPx + ba * t));
    halfPx = length(nPx - aPx);
  } else {
    distPx = dist / worldPerPx;
    halfPx = fHalf / worldPerPx;
  }
  // One-pixel floor: keep a one-pixel footprint and drop coverage by the
  // fraction of a pixel the ribbon actually occupies.
  float alpha = 1.0;
  if (halfPx * 2.0 < 1.0) {
    alpha = clamp(halfPx * 2.0, 0.0, 1.0);
    halfPx = 0.5;
  }

  float limit = halfPx - ${AA_PX.toFixed(1)};
  float border = distPx - limit;
  if (border > halfPx + ${AA_PX.toFixed(1)}) discard;
  float cov = border <= 0.0 ? 1.0 : exp(-(border * border));
  fragColor = vec4(fColor, cov * alpha);
}
`;

// Two triangles. x is 0 at the start cap and 1 at the end cap; y is the side.
const CORNER_VERTS = new Float32Array([
  0, -1, 1, -1, 0, 1,
  0, 1, 1, -1, 1, 1,
]);

let glReady = false;
let program = null;
let vao = null;
let cornerBuffer = null;
let instanceBuffer = null;
let instanceData = new Float32Array(256 * 8);
let instanceCount = 0;
const uniforms = {};

let camPos = new Float64Array([OPEN, OPEN, OPEN]);
let camTarget = new Float64Array([0, 0, 0]);
let panOffset = new Float64Array(3);
let sphericalDelta = { theta: 0, phi: 0 };
let dollyScale = 1;
let reduceMotion = false;
let motionMedia = null;

const boundInputs = new WeakSet();
const pointers = new Map();
let gesture = "none";
let activePointer = -1;
let pointerX = 0;
let pointerY = 0;
let dollyDistance = 0;

function onContextLost(event) {
  event.preventDefault();
  glReady = false;
}

function onContextRestored() {
  // The clock and the camera stay. Only the GPU objects are gone.
  createGlResources();
}

function createGlResources() {
  glReady = false;
  const vs = compile(gl.VERTEX_SHADER, VERT);
  const fs = compile(gl.FRAGMENT_SHADER, FRAG);
  if (!vs || !fs) return;
  const next = gl.createProgram();
  gl.attachShader(next, vs);
  gl.attachShader(next, fs);
  gl.linkProgram(next);
  if (!gl.getProgramParameter(next, gl.LINK_STATUS)) {
    console.error(gl.getProgramInfoLog(next));
    return;
  }
  program = next;
  vao = gl.createVertexArray();
  cornerBuffer = gl.createBuffer();
  instanceBuffer = gl.createBuffer();
  gl.bindVertexArray(vao);
  gl.bindBuffer(gl.ARRAY_BUFFER, cornerBuffer);
  gl.bufferData(gl.ARRAY_BUFFER, CORNER_VERTS, gl.STATIC_DRAW);
  const cornerLoc = gl.getAttribLocation(program, "aCorner");
  gl.enableVertexAttribArray(cornerLoc);
  gl.vertexAttribPointer(cornerLoc, 2, gl.FLOAT, false, 8, 0);
  gl.vertexAttribDivisor(cornerLoc, 0);
  gl.bindBuffer(gl.ARRAY_BUFFER, instanceBuffer);
  const stride = 8 * 4;
  pointAttrib("aP0", 2, 0, stride);
  pointAttrib("aP1", 2, 8, stride);
  pointAttrib("aHalf", 1, 16, stride);
  pointAttrib("aColor", 3, 20, stride);
  gl.bindVertexArray(null);
  for (const name of [
    "uViewProj", "uViewport", "uCamPos", "uCamRight", "uCamUp", "uCamBack", "uTanHalfFovY",
  ]) {
    uniforms[name] = gl.getUniformLocation(program, name);
  }
  glReady = true;
}

function compile(type, source) {
  const shader = gl.createShader(type);
  gl.shaderSource(shader, source);
  gl.compileShader(shader);
  if (!gl.getShaderParameter(shader, gl.COMPILE_STATUS)) {
    console.error(gl.getShaderInfoLog(shader));
    return null;
  }
  return shader;
}

function pointAttrib(name, size, offset, stride) {
  const loc = gl.getAttribLocation(program, name);
  gl.enableVertexAttribArray(loc);
  gl.vertexAttribPointer(loc, size, gl.FLOAT, false, stride, offset);
  gl.vertexAttribDivisor(loc, 1);
}

function renderSheet() {
  updateCamera();
  const w = canvas.width;
  const h = canvas.height;
  if (!glReady || gl.isContextLost() || w <= 0 || h <= 0) return;
  gl.viewport(0, 0, w, h);
  gl.disable(gl.DEPTH_TEST);
  gl.disable(gl.CULL_FACE);
  gl.enable(gl.BLEND);
  gl.blendFunc(gl.SRC_ALPHA, gl.ONE_MINUS_SRC_ALPHA);
  gl.clearColor(CLEAR[0], CLEAR[1], CLEAR[2], CLEAR[3]);
  gl.clear(gl.COLOR_BUFFER_BIT);
  buildSegments();
  if (instanceCount === 0) return;
  const aspect = w / h;
  const proj = perspective((FOV_Y_DEG * Math.PI) / 180, aspect, NEAR, FAR);
  const view = viewMatrix(camPos, camTarget);
  const viewProj = multiply(proj, view);
  const { right, up, back } = basis(camPos, camTarget);
  gl.useProgram(program);
  gl.uniformMatrix4fv(uniforms.uViewProj, false, viewProj);
  gl.uniform2f(uniforms.uViewport, w, h);
  gl.uniform3f(uniforms.uCamPos, camPos[0], camPos[1], camPos[2]);
  gl.uniform3f(uniforms.uCamRight, right[0], right[1], right[2]);
  gl.uniform3f(uniforms.uCamUp, up[0], up[1], up[2]);
  gl.uniform3f(uniforms.uCamBack, back[0], back[1], back[2]);
  gl.uniform1f(uniforms.uTanHalfFovY, Math.tan((FOV_Y_DEG * Math.PI) / 180 / 2));
  gl.bindVertexArray(vao);
  gl.bindBuffer(gl.ARRAY_BUFFER, instanceBuffer);
  gl.bufferData(
    gl.ARRAY_BUFFER,
    instanceData.subarray(0, instanceCount * 8),
    gl.DYNAMIC_DRAW,
  );
  gl.drawArraysInstanced(gl.TRIANGLES, 0, 6, instanceCount);
  gl.bindVertexArray(null);
}

function buildSegments() {
  instanceCount = 0;
  for (const p of drawing.paths) {
    if (clock < p.start) continue;
    appendPath(p, penU(p));
  }
}

// The same prefix as drawUpToU. At u = 0, one point: the start cap. Between
// 0 and 1, the prefix including the partial last segment. At 1, every point.
function appendPath(p, u) {
  const pts = p.pts;
  const count = pts.length / 2;
  if (count < 2 || !(p.thickness > 0)) return;
  const half = p.thickness / 2;
  const color = parseColor(p.color);
  if (u <= 0) {
    pushSegment(pts[0], pts[1], pts[0], pts[1], half, color);
    return;
  }
  const xs = [pts[0]];
  const ys = [pts[1]];
  if (u >= 1) {
    for (let i = 1; i < count; i++) {
      xs.push(pts[2 * i]);
      ys.push(pts[2 * i + 1]);
    }
  } else {
    const segs = count - 1;
    const f = u * segs;
    const k = Math.min(segs, Math.floor(f));
    for (let i = 1; i <= k; i++) {
      xs.push(pts[2 * i]);
      ys.push(pts[2 * i + 1]);
    }
    const frac = f - k;
    if (k < segs && frac > 0) {
      const ax = pts[2 * k];
      const ay = pts[2 * k + 1];
      const bx = pts[2 * k + 2];
      const by = pts[2 * k + 3];
      xs.push(ax + (bx - ax) * frac);
      ys.push(ay + (by - ay) * frac);
    }
  }
  if (xs.length < 2) {
    pushSegment(xs[0], ys[0], xs[0], ys[0], half, color);
    return;
  }
  for (let i = 1; i < xs.length; i++) {
    pushSegment(xs[i - 1], ys[i - 1], xs[i], ys[i], half, color);
  }
}

function pushSegment(x0, y0, x1, y1, half, color) {
  if (instanceCount * 8 + 8 > instanceData.length) {
    const next = new Float32Array(instanceData.length * 2);
    next.set(instanceData);
    instanceData = next;
  }
  const o = instanceCount * 8;
  // Program y grows downward. World +Y is up.
  instanceData[o] = x0;
  instanceData[o + 1] = -y0;
  instanceData[o + 2] = x1;
  instanceData[o + 3] = -y1;
  instanceData[o + 4] = half;
  instanceData[o + 5] = color[0];
  instanceData[o + 6] = color[1];
  instanceData[o + 7] = color[2];
  instanceCount += 1;
}

function parseColor(hex) {
  const fallback = [1, 131 / 255, 0];
  if (typeof hex !== "string") return fallback;
  const h = hex.charAt(0) === "#" ? hex.slice(1) : hex;
  if (h.length !== 6) return fallback;
  const n = Number.parseInt(h, 16);
  if (!Number.isFinite(n)) return fallback;
  return [((n >>> 16) & 255) / 255, ((n >>> 8) & 255) / 255, (n & 255) / 255];
}

// ── Camera ────────────────────────────────────────────────────────────────────
//
// OrbitControls' map, without the package. Left button or one finger orbits.
// The wheel dollies. Two fingers dolly and pan. Right button, middle button,
// and left button with ctrl, meta, or shift pan in screen space, so the sheet
// follows the pointer. Arrow keys pan 7 pixels, and only while the canvas
// itself has focus. Home and double-click restore the opening pose and do not
// move the clock. Damping is 0.05. It is off under prefers-reduced-motion, and
// then the view stops with the pointer. autoRotate stays off: once the deltas
// have decayed, the pose is left alone.

function restorePose() {
  camPos[0] = OPEN;
  camPos[1] = OPEN;
  camPos[2] = OPEN;
  camTarget[0] = 0;
  camTarget[1] = 0;
  camTarget[2] = 0;
  sphericalDelta.theta = 0;
  sphericalDelta.phi = 0;
  panOffset[0] = 0;
  panOffset[1] = 0;
  panOffset[2] = 0;
  dollyScale = 1;
}

function cameraIdle() {
  return (
    dollyScale === 1 &&
    Math.abs(sphericalDelta.theta) < 1e-8 &&
    Math.abs(sphericalDelta.phi) < 1e-8 &&
    Math.abs(panOffset[0]) < 1e-8 &&
    Math.abs(panOffset[1]) < 1e-8 &&
    Math.abs(panOffset[2]) < 1e-8
  );
}

function updateCamera() {
  if (cameraIdle()) return;
  const offset = sub3(camPos, camTarget);
  const spherical = sphericalFrom(offset);
  const damp = reduceMotion ? 1 : DAMPING;
  spherical.theta += sphericalDelta.theta * damp;
  spherical.phi += sphericalDelta.phi * damp;
  spherical.phi = clamp(spherical.phi, POLE_EPS, Math.PI - POLE_EPS);
  camTarget = add3(camTarget, mul3(panOffset, damp));
  spherical.radius = clamp(spherical.radius * dollyScale, MIN_DIST, MAX_DIST);
  camPos = add3(camTarget, sphericalTo(spherical));
  const keep = reduceMotion ? 0 : 1 - DAMPING;
  sphericalDelta.theta *= keep;
  sphericalDelta.phi *= keep;
  panOffset = mul3(panOffset, keep);
  dollyScale = 1;
}

function addRotate(dx, dy) {
  const height = canvas.clientHeight || 1;
  sphericalDelta.theta -= (2 * Math.PI * dx * ROTATE_SPEED) / height;
  sphericalDelta.phi -= (2 * Math.PI * dy * ROTATE_SPEED) / height;
}

function panPixels(dx, dy) {
  const height = canvas.clientHeight || 1;
  const offset = sub3(camPos, camTarget);
  let distance = len3(offset);
  distance *= Math.tan((FOV_Y_DEG * Math.PI) / 180 / 2);
  const { right, up } = basis(camPos, camTarget);
  const sx = ((2 * dx * distance) / height) * PAN_SPEED;
  const sy = ((2 * dy * distance) / height) * PAN_SPEED;
  // OrbitControls panLeft / panUp. Positive pointer y moves the target along
  // camera up, so the sheet moves down with the pointer.
  panOffset = add3(panOffset, add3(mul3(right, -sx), mul3(up, sy)));
}

function bindCameraInput(el) {
  if (boundInputs.has(el)) return;
  boundInputs.add(el);
  ensureMotionMedia();
  el.addEventListener("pointerdown", onPointerDown);
  el.addEventListener("pointermove", onPointerMove);
  el.addEventListener("pointerup", onPointerUp);
  el.addEventListener("pointercancel", onPointerUp);
  el.addEventListener("lostpointercapture", onLostCapture);
  el.addEventListener("wheel", onWheel, { passive: false });
  el.addEventListener("contextmenu", onContextMenu);
  el.addEventListener("keydown", onKeyDown);
  el.addEventListener("dblclick", onDoubleClick);
}

function ensureMotionMedia() {
  if (motionMedia || typeof matchMedia !== "function") return;
  motionMedia = matchMedia("(prefers-reduced-motion: reduce)");
  reduceMotion = motionMedia.matches;
  motionMedia.addEventListener("change", () => {
    reduceMotion = motionMedia.matches;
    if (reduceMotion) {
      sphericalDelta.theta = 0;
      sphericalDelta.phi = 0;
      panOffset[0] = 0;
      panOffset[1] = 0;
      panOffset[2] = 0;
    }
  });
}

function onPointerDown(event) {
  if (mode !== "webgl") return;
  pointers.set(event.pointerId, { x: event.clientX, y: event.clientY });
  try {
    canvas.setPointerCapture(event.pointerId);
  } catch (_error) {
    // A pointer the browser did not activate cannot be captured. The gesture
    // still tracks the events that reach the canvas.
  }
  canvas.focus({ preventScroll: true });
  if (event.pointerType === "touch") {
    if (pointers.size === 1) beginRotate(event.clientX, event.clientY, event.pointerId);
    else if (pointers.size >= 2) beginDollyPan();
    return;
  }
  if (event.button === 1) event.preventDefault();
  const modified = event.ctrlKey || event.metaKey || event.shiftKey;
  if (event.button === 0) {
    if (modified) beginPan(event.clientX, event.clientY, event.pointerId);
    else beginRotate(event.clientX, event.clientY, event.pointerId);
  } else if (event.button === 2 && modified) {
    beginRotate(event.clientX, event.clientY, event.pointerId);
  } else if (event.button === 1 || event.button === 2) {
    beginPan(event.clientX, event.clientY, event.pointerId);
  }
}

function beginRotate(x, y, id) {
  gesture = "rotate";
  pointerX = x;
  pointerY = y;
  activePointer = id;
}

function beginPan(x, y, id) {
  gesture = "pan";
  pointerX = x;
  pointerY = y;
  activePointer = id;
}

function beginDollyPan() {
  const pair = twoPointers();
  if (!pair) return;
  gesture = "dollypan";
  dollyDistance = Math.hypot(pair[0].x - pair[1].x, pair[0].y - pair[1].y);
  pointerX = (pair[0].x + pair[1].x) / 2;
  pointerY = (pair[0].y + pair[1].y) / 2;
  activePointer = -1;
}

function onPointerMove(event) {
  if (!pointers.has(event.pointerId)) return;
  pointers.set(event.pointerId, { x: event.clientX, y: event.clientY });
  if (gesture === "dollypan") {
    const pair = twoPointers();
    if (!pair) return;
    const dist = Math.hypot(pair[0].x - pair[1].x, pair[0].y - pair[1].y);
    const midX = (pair[0].x + pair[1].x) / 2;
    const midY = (pair[0].y + pair[1].y) / 2;
    if (dollyDistance > 0 && dist > 0) {
      // Fingers apart shrinks the radius. Same ratio OrbitControls applies.
      dollyScale *= Math.pow(dollyDistance / dist, ZOOM_SPEED);
      dollyDistance = dist;
    }
    panPixels(midX - pointerX, midY - pointerY);
    pointerX = midX;
    pointerY = midY;
    updateCamera();
    return;
  }
  if (event.pointerId !== activePointer) return;
  const dx = event.clientX - pointerX;
  const dy = event.clientY - pointerY;
  pointerX = event.clientX;
  pointerY = event.clientY;
  if (gesture === "rotate") addRotate(dx, dy);
  else if (gesture === "pan") panPixels(dx, dy);
  updateCamera();
}

function onPointerUp(event) {
  pointers.delete(event.pointerId);
  try {
    if (canvas && canvas.hasPointerCapture(event.pointerId)) {
      canvas.releasePointerCapture(event.pointerId);
    }
  } catch (_error) {
    // Capture was already released.
  }
  if (pointers.size === 0) {
    gesture = "none";
    activePointer = -1;
    return;
  }
  if (event.pointerType === "touch" && pointers.size === 1) {
    const only = pointers.entries().next().value;
    beginRotate(only[1].x, only[1].y, only[0]);
  }
}

function onLostCapture(event) {
  if (!pointers.has(event.pointerId)) return;
  onPointerUp(event);
}

function onWheel(event) {
  if (mode !== "webgl" || gesture !== "none") return;
  event.preventDefault();
  let dy = event.deltaY;
  if (event.deltaMode === 1) dy *= 16;
  else if (event.deltaMode === 2) dy *= 100;
  if (event.ctrlKey) dy *= 10;
  const zoom = Math.pow(0.95, ZOOM_SPEED * Math.abs(dy * 0.01));
  if (dy < 0) dollyScale *= zoom;
  else if (dy > 0) dollyScale /= zoom;
  updateCamera();
}

function onContextMenu(event) {
  if (mode !== "webgl") return;
  event.preventDefault();
}

function onKeyDown(event) {
  if (mode !== "webgl") return;
  if (event.code === "Home") {
    event.preventDefault();
    restorePose();
    return;
  }
  let dx = 0;
  let dy = 0;
  if (event.code === "ArrowUp") dy = KEY_PAN_SPEED;
  else if (event.code === "ArrowDown") dy = -KEY_PAN_SPEED;
  else if (event.code === "ArrowLeft") dx = KEY_PAN_SPEED;
  else if (event.code === "ArrowRight") dx = -KEY_PAN_SPEED;
  else return;
  event.preventDefault();
  panPixels(dx, dy);
  updateCamera();
}

function onDoubleClick(event) {
  if (mode !== "webgl") return;
  event.preventDefault();
  restorePose();
}

function twoPointers() {
  if (pointers.size < 2) return null;
  const items = [];
  for (const value of pointers.values()) {
    items.push(value);
    if (items.length === 2) break;
  }
  return items;
}

function basis(eye, target) {
  const back = norm3(sub3(eye, target));
  let right = cross3([0, 1, 0], back);
  if (len3(right) < 1e-8) right = [1, 0, 0];
  else right = norm3(right);
  const up = cross3(back, right);
  return { right, up, back };
}

function viewMatrix(eye, target) {
  const { right, up, back } = basis(eye, target);
  return new Float32Array([
    right[0], up[0], back[0], 0,
    right[1], up[1], back[1], 0,
    right[2], up[2], back[2], 0,
    -dot3(right, eye), -dot3(up, eye), -dot3(back, eye), 1,
  ]);
}

function perspective(fovY, aspect, near, far) {
  const f = 1 / Math.tan(fovY / 2);
  const nf = 1 / (near - far);
  return new Float32Array([
    f / aspect, 0, 0, 0,
    0, f, 0, 0,
    0, 0, (far + near) * nf, -1,
    0, 0, 2 * far * near * nf, 0,
  ]);
}

function multiply(a, b) {
  const out = new Float32Array(16);
  for (let col = 0; col < 4; col++) {
    for (let row = 0; row < 4; row++) {
      out[col * 4 + row] =
        a[row] * b[col * 4] +
        a[4 + row] * b[col * 4 + 1] +
        a[8 + row] * b[col * 4 + 2] +
        a[12 + row] * b[col * 4 + 3];
    }
  }
  return out;
}

function sphericalFrom(v) {
  const radius = len3(v);
  return {
    radius,
    theta: Math.atan2(v[0], v[2]),
    phi: Math.acos(clamp(v[1] / radius, -1, 1)),
  };
}

function sphericalTo(s) {
  const sinPhi = Math.sin(s.phi);
  return [
    s.radius * sinPhi * Math.sin(s.theta),
    s.radius * Math.cos(s.phi),
    s.radius * sinPhi * Math.cos(s.theta),
  ];
}

function add3(a, b) {
  return [a[0] + b[0], a[1] + b[1], a[2] + b[2]];
}

function sub3(a, b) {
  return [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
}

function mul3(a, s) {
  return [a[0] * s, a[1] * s, a[2] * s];
}

function dot3(a, b) {
  return a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
}

function cross3(a, b) {
  return [
    a[1] * b[2] - a[2] * b[1],
    a[2] * b[0] - a[0] * b[2],
    a[0] * b[1] - a[1] * b[0],
  ];
}

function len3(a) {
  return Math.hypot(a[0], a[1], a[2]);
}

function norm3(a) {
  const n = len3(a) || 1;
  return [a[0] / n, a[1] / n, a[2] / n];
}
