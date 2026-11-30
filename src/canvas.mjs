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
// 2D loop draws the same prefixes. That loop has no camera, no halo, and no
// handmade perspective. A canvas has one context mode, so WebGL2 is requested
// before "2d" is ever tried.
//
// The lamp is a function of the paths and the clock. Strokes are drawn in
// linear light. A fringe of about one filter radius feathers the geometric
// edge. Extra light falls on the part revealed in the last five tenths, and
// is zero once the clock is at endClock. Bloom downsamples this frame's ink
// to a quarter of each side and repeats Kawase's 4-tap blur; it is not mixed
// with the previous frame. The shoulder compresses only the excess above
// white, then the color is encoded back to sRGB. Anything already at white
// stays white.
//
// A sphere, box, or triangle is a wireframe in that same world. A program point
// (x, y, z) is world (x, -y, z). The pen walks its edges in order, from vertex
// to vertex, over the path's own time, the way a line walks from its start to
// its end. Each edge is a stroke of the path's thickness: the same lamp, the
// same fringe, and the same halo as a line. No face is filled. A drawing with
// no wireframe never enters that pass, so a sheet of lines is unchanged.
//
// A wireframe fragment is depth-cued. Linear fog, with the room as the fog
// color: the color moves toward the room by (far - z) / (far - near) along the
// view, and the coverage stays. Scaling coverage instead piles a dense mesh
// back up to a solid line. The near and far ends are the nearest and farthest
// vertices of the whole drawing, so the clock does not move them. Within one
// world unit of span there is nothing to cue. Lines are not cued. The cue is
// off under prefers-reduced-transparency. Revealed edges are drawn far to
// near, so a nearer stroke covers a crossing. The depth test stays off.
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
// Stored both as the sRGB bytes the canvas expects and as linear light for the lamp.
const CLEAR = [0, 0, 0, 1];

function srgbChannelToLinear(c) {
  return c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4;
}

function decodeHex(hex) {
  const h = hex.charAt(0) === "#" ? hex.slice(1) : hex;
  const n = Number.parseInt(h, 16);
  const s = [((n >>> 16) & 255) / 255, ((n >>> 8) & 255) / 255, (n & 255) / 255];
  return s.map(srgbChannelToLinear);
}

const LAMP = decodeHex("#ffffff");
const CLEAR_LINEAR = decodeHex("#000000");
// A painted drawing shoulders against white, so a chosen color is not pulled
// toward gray. An unpainted drawing is white and shoulders against the same white.
const WHITE = [1, 1, 1];

// Five tenths of a second, in clock units. The window is fixed by the plan.
const HEAT_WINDOW = 5;
// One filter radius. The Gaussian past the geometric edge is exhausted by FRINGE_PX.
const AA_PX = 1;
const FRINGE_PX = 2.5;

// Linear light added on every channel at a point revealed this instant.
// The body is white, so light above white clamps back to white.
const heatExcess = 0.35;
// Kawase 4-tap passes after the quarter-size downsample.
// On the opening fan at the opening camera this passed: the field beside the
// strokes was lifted off black, the glow ran past the one-radius fringe,
// and every corner stayed black.
const bloomIterations = 3;

const SLOW_FRAME_MS = 25;
let slowFrames = 0;
let bloomSuspended = false;

let reduceTransparency = false;
let transparencyMedia = null;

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
const WEBGL_ATTRIBS = {
  antialias: true,
  depth: true,
  alpha: false,
  powerPreference: "default",
  preserveDrawingBuffer: false,
  failIfMajorPerformanceCaveat: false,
};

// The wireframes of the next drawing, from setSolids. setDrawing takes them
// and clears this, so a setDrawing called on its own draws lines only.
let pendingSolids = [];

// Hand over the wireframes (a List(RenderSolid)) for the setDrawing that
// follows. render.gleam calls this, then setDrawing.
export function setSolids(solids) {
  pendingSolids = solids;
}

// Replace the drawing being animated. `pathList` is the List(RenderPath) of
// lines built by render.gleam, and the wireframes are the ones setSolids just
// handed over. It stays a list of lines because graders read the argument.
// Each line's points are packed into a flat Float64Array so the per-frame
// stroke loop touches only contiguous numbers. A wireframe is packed once,
// here, as the edges the pen will walk. The clock does not rebuild that list,
// and it does not move the camera.
export function setDrawing(pathList) {
  const solids = pendingSolids;
  pendingSolids = [];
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
      glow: finiteGlow(p.glow),
    });
  }
  const wires = [];
  wireFloats = 0;
  for (const s of solids) {
    const edges = [];
    appendWireEdges(edges, s);
    wires.push({
      pts: new Float32Array(edges),
      thickness: s.thickness,
      color: s.color,
      start: s.start,
      end: s.end,
      glow: finiteGlow(s.glow),
    });
  }
  let customInk = false;
  for (const p of paths) if (inkIsCustom(p.color, p.glow)) customInk = true;
  for (const w of wires) if (inkIsCustom(w.color, w.glow)) customInk = true;
  // Keep the current clock across drawing swaps: dragging the shape slider on an
  // already-finished drawing shows the new shape complete, rather than restarting.
  // `endClock` is the moment the last path finishes drawing, past which the frame
  // loop holds time still (see frame).
  drawing = {
    paths,
    wires,
    endClock: drawingEndClock(paths, wires),
    customInk,
  };
  // A new drawing is the signal to try the bloom again after a slow machine dropped it.
  bloomSuspended = false;
  slowFrames = 0;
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
function drawingEndClock(paths, wires) {
  let end = Infinity;
  const consider = (p) => {
    const finish = Math.max(p.start, p.end);
    end = end === Infinity ? finish : Math.max(end, finish);
  };
  for (const p of paths) consider(p);
  for (const w of wires) consider(w);
  return end;
}

// 100 in the draw language arrives as 1. A missing glow is the ordinary halo.
function finiteGlow(glow) {
  return typeof glow === "number" && Number.isFinite(glow) ? glow : 1;
}

// The fan and every other unpainted drawing stay on the white shoulder.
function inkIsCustom(color, glow) {
  if (Math.abs(glow - 1) > 1e-3) return true;
  if (typeof color !== "string") return false;
  const h = (color.charAt(0) === "#" ? color.slice(1) : color).toLowerCase();
  return h !== "ffffff";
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
  // The bloom's surrender uses the raw gap, not this cap.
  const rawMs = lastTs > 0 ? ts - lastTs : 0;
  const dt = Math.min(rawMs / 1000, 0.1);
  lastTs = ts;
  const visible =
    typeof document === "undefined" || document.visibilityState === "visible";
  if (visible && rawMs > 0) {
    if (rawMs > SLOW_FRAME_MS) slowFrames += 1;
    else slowFrames = 0;
    if (slowFrames >= 3) bloomSuspended = true;
  }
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
    return true;
  }
  return false;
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
  dropTargets();
  targetsFailed = false;
  gl = null;
  ctx = null;
  glReady = false;
  lampReady = false;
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
  // Resizing the bitmap is the other signal that brings the bloom back.
  if (ensureSize()) {
    bloomSuspended = false;
    slowFrames = 0;
  }
  if (mode === "webgl") renderSheet();
  else render2d();
}

function render2d() {
  if (!ctx) return;
  const w = canvas.width;
  const h = canvas.height;
  ctx.setTransform(1, 0, 0, 1, 0, 0);
  // Leave the buffer transparent. The canvas element's CSS background is
  // black, the same ground as the page, so the square matches the room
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
  drawWires2d();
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
// not added, so stacked caps stay the lamp color. The moving end is that same
// cap, made hot; there is no second disc.

const VERT = `#version 300 es
precision highp float;

uniform mat4 uViewProj;
uniform vec2 uViewport;
uniform float uFringePx;

in vec2 aCorner;
in vec2 aP0;
in vec2 aP1;
in float aHalf;
in vec3 aColor;
in float aHeat0;
in float aHeat1;
in float aGlow;

flat out vec2 fA;
flat out vec2 fB;
flat out float fHalf;
flat out vec3 fColor;
flat out vec2 fN;
flat out float fHeat0;
flat out float fHeat1;
flat out float fGlow;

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
  fHeat0 = aHeat0;
  fHeat1 = aHeat1;
  fGlow = aGlow;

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
  // uFringePx is 0 when the geometric fringe is omitted.
  float coverAcross = max(halfPx, 0.5) + uFringePx;
  float coverAlong = max(alongPx, 0.5) + uFringePx;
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
uniform float uFringePx;
uniform float uHeat;
uniform vec3 uLamp;
uniform float uEncode;
uniform float uGlowPass;

flat in vec2 fA;
flat in vec2 fB;
flat in float fHalf;
flat in vec3 fColor;
flat in vec2 fN;
flat in float fHeat0;
flat in float fHeat1;
flat in float fGlow;

out vec4 fragColor;

vec3 shoulder(vec3 c) {
  vec3 excess = max(c - uLamp, vec3(0.0));
  vec3 base = min(c, uLamp);
  return base + excess / (vec3(1.0) + excess);
}

vec3 encodeSrgb(vec3 c) {
  c = clamp(c, 0.0, 1.0);
  vec3 lo = c * 12.92;
  vec3 hi = 1.055 * pow(c, vec3(1.0 / 2.4)) - 0.055;
  return mix(hi, lo, lessThanEqual(c, vec3(0.0031308)));
}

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
    param = baLen2 > 1e-6 ? clamp(dot(gl_FragCoord.xy - aPx, ba) / baLen2, 0.0, 1.0) : 0.0;
    distPx = length(gl_FragCoord.xy - (aPx + ba * param));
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

  // Solid through the geometric edge. Past it, a Gaussian of one filter
  // radius. uFringePx is the support of that tail, or 0 when the fringe is off.
  float edge = distPx - halfPx;
  if (edge > uFringePx) discard;
  float cov = 1.0;
  if (uFringePx > 0.0 && edge > 0.0) {
    float radius = ${AA_PX.toFixed(1)};
    cov = exp(-(edge * edge) / (radius * radius));
  }
  float heat = mix(fHeat0, fHeat1, param);
  vec3 lit = fColor + vec3(uHeat) * heat;
  if (uGlowPass > 0.5) lit *= fGlow;
  float a = cov * alpha;
  if (uEncode > 0.5) {
    vec3 shown = encodeSrgb(shoulder(lit));
    fragColor = vec4(shown * a, a);
  } else {
    fragColor = vec4(lit * a, a);
  }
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
const STRIDE = 11;
let instanceData = new Float32Array(256 * STRIDE);
let instanceCount = 0;
const uniforms = {};

let strokeTarget = null;
let glowTarget = null;
let bloomA = null;
let bloomB = null;
let blackTex = null;
let targetW = 0;
let targetH = 0;
let targetsFailed = false;
let floatBlend = false;
let lampReady = false;
let blitProgram = null;
let presentProgram = null;
let blitVao = null;
const blitUniforms = {};
const presentUniforms = {};

let wireProgram = null;
let wireVao = null;
let wireBuffer = null;
let wireReady = false;
const wireUniforms = {};
// aP0 (3), aP1 (3), half, color (3), heat0, heat1.
const WIRE_STRIDE = 13;
let wireData = new Float32Array(256 * WIRE_STRIDE);
let wireCount = 0;
// Depth cue for the open drawing. Near and far are eye distances along the
// view, over every wire vertex, revealed or not. The cue is off when that
// span is under one world unit, or when reduced transparency asks for a solid stroke.
let depthNear = 0;
let depthFar = 1;
let depthCueOn = false;
let wireOrder = [];
let wireDepthKeys = new Float64Array(256);
let wireScratch = new Float32Array(0);
// Program-space edge floats packed for every wireframe. Past this, the rest
// of the edges are left out so one drawing cannot allocate without bound.
const MAX_WIRE_FLOATS = 250000 * 6;
let wireFloats = 0;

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
  lampReady = false;
  wireReady = false;
  // The context is gone, so the GPU objects are not deleted here.
  strokeTarget = null;
  glowTarget = null;
  bloomA = null;
  bloomB = null;
  blackTex = null;
  targetW = 0;
  targetH = 0;
  targetsFailed = false;
}

function onContextRestored() {
  // The clock and the camera stay. Only the GPU objects are gone.
  createGlResources();
}

const BLIT_VERT = `#version 300 es
layout(location = 0) in vec2 aPos;
layout(location = 1) in vec2 aUv;
out vec2 vUv;
void main() {
  vUv = aUv;
  gl_Position = vec4(aPos, 0.0, 1.0);
}
`;

const BLIT_FRAG = `#version 300 es
precision highp float;
uniform sampler2D uTex;
uniform vec2 uTexel;
uniform float uOffset;
in vec2 vUv;
out vec4 fragColor;
void main() {
  vec2 o = uTexel * uOffset;
  vec4 c = texture(uTex, vUv + vec2( o.x,  o.y))
    + texture(uTex, vUv + vec2(-o.x,  o.y))
    + texture(uTex, vUv + vec2( o.x, -o.y))
    + texture(uTex, vUv + vec2(-o.x, -o.y));
  fragColor = c * 0.25;
}
`;

// The opaque ink covers the halo, so a sample at the stroke stays white.
// The halo is added on the field the stroke does not cover, then the shoulder
// runs on the ink and on that halo. Coverage-scaled values are not the input:
// a hot fringe would otherwise fall back under the lamp.
const PRESENT_FRAG = `#version 300 es
precision highp float;
uniform sampler2D uStroke;
uniform sampler2D uBloom;
uniform vec3 uLamp;
uniform vec3 uClear;
uniform float uBloomOn;
in vec2 vUv;
out vec4 fragColor;

vec3 shoulder(vec3 c) {
  vec3 excess = max(c - uLamp, vec3(0.0));
  vec3 base = min(c, uLamp);
  return base + excess / (vec3(1.0) + excess);
}

vec3 encodeSrgb(vec3 c) {
  c = clamp(c, 0.0, 1.0);
  vec3 lo = c * 12.92;
  vec3 hi = 1.055 * pow(c, vec3(1.0 / 2.4)) - 0.055;
  return mix(hi, lo, lessThanEqual(c, vec3(0.0031308)));
}

void main() {
  vec4 s = texture(uStroke, vUv);
  vec3 bloom = texture(uBloom, vUv).rgb * uBloomOn;
  float a = clamp(s.a, 0.0, 1.0);
  vec3 straight = s.a > 1e-3 ? s.rgb / s.a : vec3(0.0);
  vec3 ink = shoulder(straight);
  vec3 halo = shoulder(bloom);
  vec3 linear = mix(uClear, ink, a) + halo * (1.0 - a);
  fragColor = vec4(encodeSrgb(linear), 1.0);
}
`;

const BLIT_VERTS = new Float32Array([
  -1, -1, 0, 0,
  1, -1, 1, 0,
  -1, 1, 0, 1,
  1, -1, 1, 0,
  1, 1, 1, 1,
  -1, 1, 0, 1,
]);

function createGlResources() {
  glReady = false;
  lampReady = false;
  wireReady = false;
  const ribbon = linkProgram(VERT, FRAG);
  if (!ribbon) return;
  program = ribbon;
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
  const stride = STRIDE * 4;
  pointAttrib("aP0", 2, 0, stride);
  pointAttrib("aP1", 2, 8, stride);
  pointAttrib("aHalf", 1, 16, stride);
  pointAttrib("aColor", 3, 20, stride);
  pointAttrib("aHeat0", 1, 32, stride);
  pointAttrib("aHeat1", 1, 36, stride);
  pointAttrib("aGlow", 1, 40, stride);
  gl.bindVertexArray(null);
  for (const name of [
    "uViewProj", "uViewport", "uCamPos", "uCamRight", "uCamUp", "uCamBack",
    "uTanHalfFovY", "uFringePx", "uHeat", "uLamp", "uEncode", "uGlowPass",
  ]) {
    uniforms[name] = gl.getUniformLocation(program, name);
  }
  glReady = true;
  createWireResources();

  blitProgram = linkProgram(BLIT_VERT, BLIT_FRAG);
  presentProgram = linkProgram(BLIT_VERT, PRESENT_FRAG);
  const floatColor = gl.getExtension("EXT_color_buffer_float");
  floatBlend = gl.getExtension("EXT_float_blend") != null;
  if (!blitProgram || !presentProgram || !floatColor || !floatBlend) {
    console.error("The lamp's float target is unavailable; drawing the sheet without a halo.");
    return;
  }
  for (const name of ["uTex", "uTexel", "uOffset"]) {
    blitUniforms[name] = gl.getUniformLocation(blitProgram, name);
  }
  for (const name of ["uStroke", "uBloom", "uLamp", "uClear", "uBloomOn"]) {
    presentUniforms[name] = gl.getUniformLocation(presentProgram, name);
  }
  blitVao = gl.createVertexArray();
  const blitBuffer = gl.createBuffer();
  gl.bindVertexArray(blitVao);
  gl.bindBuffer(gl.ARRAY_BUFFER, blitBuffer);
  gl.bufferData(gl.ARRAY_BUFFER, BLIT_VERTS, gl.STATIC_DRAW);
  gl.enableVertexAttribArray(0);
  gl.vertexAttribPointer(0, 2, gl.FLOAT, false, 16, 0);
  gl.enableVertexAttribArray(1);
  gl.vertexAttribPointer(1, 2, gl.FLOAT, false, 16, 8);
  gl.bindVertexArray(null);
  lampReady = true;
}

function linkProgram(vertSrc, fragSrc) {
  const vs = compile(gl.VERTEX_SHADER, vertSrc);
  const fs = compile(gl.FRAGMENT_SHADER, fragSrc);
  if (!vs || !fs) return null;
  const next = gl.createProgram();
  gl.attachShader(next, vs);
  gl.attachShader(next, fs);
  gl.linkProgram(next);
  if (!gl.getProgramParameter(next, gl.LINK_STATUS)) {
    console.error(gl.getProgramInfoLog(next));
    return null;
  }
  return next;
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
  ensureTransparencyMedia();
  const w = canvas.width;
  const h = canvas.height;
  if (!glReady || gl.isContextLost() || w <= 0 || h <= 0) return;
  buildSegments();
  const proj = perspective((FOV_Y_DEG * Math.PI) / 180, w / h, NEAR, FAR);
  const view = viewMatrix(camPos, camTarget);
  const viewProj = multiply(proj, view);
  const { right, up, back } = basis(camPos, camTarget);
  const tanHalf = Math.tan((FOV_Y_DEG * Math.PI) / 180 / 2);
  const fringe = reduceTransparency ? 0 : FRINGE_PX;
  const custom = drawing != null && drawing.customInk;
  const shoulder = custom ? WHITE : LAMP;
  const useLamp = lampReady && ensureTargets(w, h);
  if (!useLamp) {
    drawDirect(w, h, viewProj, right, up, back, tanHalf, fringe, shoulder);
  } else {
    drawRibbons(strokeTarget.fbo, w, h, viewProj, right, up, back, tanHalf, fringe, 0, shoulder);
    let bloomTex = null;
    if (!reduceTransparency && !bloomSuspended && bloomIterations > 0) {
      let source = strokeTarget;
      if (custom && ensureGlowTarget(w, h)) {
        drawRibbons(glowTarget.fbo, w, h, viewProj, right, up, back, tanHalf, fringe, 1, shoulder);
        source = glowTarget;
      }
      bloomTex = blurStroke(source);
    }
    present(bloomTex, w, h, shoulder);
  }
}

function drawDirect(w, h, viewProj, right, up, back, tanHalf, fringe, shoulder) {
  gl.bindFramebuffer(gl.FRAMEBUFFER, null);
  gl.viewport(0, 0, w, h);
  gl.disable(gl.DEPTH_TEST);
  gl.disable(gl.CULL_FACE);
  gl.enable(gl.BLEND);
  gl.blendFunc(gl.ONE, gl.ONE_MINUS_SRC_ALPHA);
  gl.clearColor(CLEAR[0], CLEAR[1], CLEAR[2], 1);
  gl.clear(gl.COLOR_BUFFER_BIT);
  if (instanceCount > 0) {
    drawRibbonGeometry(viewProj, w, h, right, up, back, tanHalf, fringe, 1, 0, shoulder);
  }
  drawWires(viewProj, w, h, right, back, fringe, 1, 0, shoulder);
}

function drawRibbons(fbo, w, h, viewProj, right, up, back, tanHalf, fringe, glowPass, shoulder) {
  gl.bindFramebuffer(gl.FRAMEBUFFER, fbo);
  gl.viewport(0, 0, w, h);
  gl.disable(gl.DEPTH_TEST);
  gl.disable(gl.CULL_FACE);
  gl.disable(gl.DITHER);
  gl.enable(gl.BLEND);
  gl.blendFunc(gl.ONE, gl.ONE_MINUS_SRC_ALPHA);
  gl.clearColor(0, 0, 0, 0);
  gl.clear(gl.COLOR_BUFFER_BIT);
  if (instanceCount > 0) {
    drawRibbonGeometry(viewProj, w, h, right, up, back, tanHalf, fringe, 0, glowPass, shoulder);
  }
  drawWires(viewProj, w, h, right, back, fringe, 0, glowPass, shoulder);
}

function drawRibbonGeometry(viewProj, w, h, right, up, back, tanHalf, fringe, encode, glowPass, shoulder) {
  gl.useProgram(program);
  gl.uniformMatrix4fv(uniforms.uViewProj, false, viewProj);
  gl.uniform2f(uniforms.uViewport, w, h);
  gl.uniform3f(uniforms.uCamPos, camPos[0], camPos[1], camPos[2]);
  gl.uniform3f(uniforms.uCamRight, right[0], right[1], right[2]);
  gl.uniform3f(uniforms.uCamUp, up[0], up[1], up[2]);
  gl.uniform3f(uniforms.uCamBack, back[0], back[1], back[2]);
  gl.uniform1f(uniforms.uTanHalfFovY, tanHalf);
  gl.uniform1f(uniforms.uFringePx, fringe);
  gl.uniform1f(uniforms.uHeat, heatExcess);
  gl.uniform3f(uniforms.uLamp, shoulder[0], shoulder[1], shoulder[2]);
  gl.uniform1f(uniforms.uEncode, encode);
  gl.uniform1f(uniforms.uGlowPass, glowPass);
  gl.bindVertexArray(vao);
  gl.bindBuffer(gl.ARRAY_BUFFER, instanceBuffer);
  gl.bufferData(
    gl.ARRAY_BUFFER,
    instanceData.subarray(0, instanceCount * STRIDE),
    gl.DYNAMIC_DRAW,
  );
  gl.drawArraysInstanced(gl.TRIANGLES, 0, 6, instanceCount);
  gl.bindVertexArray(null);
}

// ── Wireframes ────────────────────────────────────────────────────────────────
//
// Packed once per setDrawing, as edges in program space. Each frame reveals a
// prefix of that list: every finished edge, then the current edge grown from
// its first vertex toward its second. Pause holds the pen. Reverse walks it
// back. The strokes are drawn into the same target as the sheet, with the
// path's thickness, so they take the same lamp, fringe, and halo. The color
// then takes the linear depth cue, from the stroke's own color at the
// drawing's nearest vertex to the room's color at its farthest. Coverage
// stays. No face is filled. With no edges this pass returns before it touches
// any GL state.

const WIRE_VERT = `#version 300 es
precision highp float;

uniform mat4 uViewProj;
uniform vec2 uViewport;
uniform float uFringePx;
uniform vec3 uCamRight;
uniform vec3 uCamBack;

in vec2 aCorner;
in vec3 aP0;
in vec3 aP1;
in float aHalf;
in vec3 aColor;
in float aHeat0;
in float aHeat1;
in float aGlow;

flat out vec3 fA;
flat out vec3 fB;
flat out float fHalf;
flat out vec3 fColor;
flat out vec3 fSide;
flat out float fHeat0;
flat out float fHeat1;
flat out float fGlow;

void main() {
  float end = aCorner.x;
  float sideSign = aCorner.y;
  vec3 seg = aP1 - aP0;
  float segLen = length(seg);
  vec3 dir = segLen > 1e-6 ? seg / segLen : uCamRight;
  vec3 side = cross(dir, uCamBack);
  float sideLen = length(side);
  if (sideLen < 1e-4) side = uCamRight;
  else side /= sideLen;
  float along = end < 0.5 ? -1.0 : 1.0;
  vec3 center = end < 0.5 ? aP0 : aP1;
  vec3 corner = center + side * (sideSign * aHalf) + dir * (along * aHalf);

  fA = aP0;
  fB = aP1;
  fHalf = aHalf;
  fColor = aColor;
  fSide = side;
  fHeat0 = aHeat0;
  fHeat1 = aHeat1;
  fGlow = aGlow;

  vec4 clipCorner = uViewProj * vec4(corner, 1.0);
  vec4 clipCenter = uViewProj * vec4(center, 1.0);
  vec4 clipAcross = uViewProj * vec4(center + side * aHalf, 1.0);
  vec4 clipAlong = uViewProj * vec4(center + dir * (along * aHalf), 1.0);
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

  float coverAcross = max(halfPx, 0.5) + uFringePx;
  float coverAlong = max(alongPx, 0.5) + uFringePx;
  vec2 extraPx = acrossDir * (sideSign * max(coverAcross - halfPx, 0.0))
    + alongDir * max(coverAlong - alongPx, 0.0);
  clipCorner.xy += (extraPx * 2.0 / uViewport) * clipCorner.w;
  gl_Position = clipCorner;
}
`;

const WIRE_FRAG = `#version 300 es
precision highp float;

uniform mat4 uViewProj;
uniform vec2 uViewport;
uniform float uFringePx;
uniform float uHeat;
uniform vec3 uLamp;
uniform float uEncode;
uniform float uGlowPass;
uniform vec3 uCamPos;
uniform vec3 uCamBack;
uniform vec3 uClear;
uniform float uDepthNear;
uniform float uDepthFar;
uniform float uDepthCue;

flat in vec3 fA;
flat in vec3 fB;
flat in float fHalf;
flat in vec3 fColor;
flat in vec3 fSide;
flat in float fHeat0;
flat in float fHeat1;
flat in float fGlow;

out vec4 fragColor;

vec3 shoulder(vec3 c) {
  vec3 excess = max(c - uLamp, vec3(0.0));
  vec3 base = min(c, uLamp);
  return base + excess / (vec3(1.0) + excess);
}

vec3 encodeSrgb(vec3 c) {
  c = clamp(c, 0.0, 1.0);
  vec3 lo = c * 12.92;
  vec3 hi = 1.055 * pow(c, vec3(1.0 / 2.4)) - 0.055;
  return mix(hi, lo, lessThanEqual(c, vec3(0.0031308)));
}

void main() {
  vec4 ca = uViewProj * vec4(fA, 1.0);
  vec4 cb = uViewProj * vec4(fB, 1.0);
  vec4 cn = uViewProj * vec4(fA + fSide * fHalf, 1.0);
  if (ca.w <= 0.0 || cb.w <= 0.0 || cn.w <= 0.0) {
    discard;
    return;
  }

  vec2 aPx = (ca.xy / ca.w * 0.5 + 0.5) * uViewport;
  vec2 bPx = (cb.xy / cb.w * 0.5 + 0.5) * uViewport;
  vec2 nPx = (cn.xy / cn.w * 0.5 + 0.5) * uViewport;
  vec2 ba = bPx - aPx;
  float baLen2 = dot(ba, ba);
  float param = baLen2 > 1e-6 ? clamp(dot(gl_FragCoord.xy - aPx, ba) / baLen2, 0.0, 1.0) : 0.0;
  float distPx = length(gl_FragCoord.xy - (aPx + ba * param));
  float halfPx = length(nPx - aPx);

  float alpha = 1.0;
  if (halfPx * 2.0 < 1.0) {
    alpha = clamp(halfPx * 2.0, 0.0, 1.0);
    halfPx = 0.5;
  }

  float edge = distPx - halfPx;
  if (edge > uFringePx) {
    discard;
    return;
  }
  float cov = 1.0;
  if (uFringePx > 0.0 && edge > 0.0) {
    float radius = ${AA_PX.toFixed(1)};
    cov = exp(-(edge * edge) / (radius * radius));
  }
  float heat = mix(fHeat0, fHeat1, param);
  vec3 lit = fColor + vec3(uHeat) * heat;
  if (uGlowPass > 0.5) lit *= fGlow;
  // Linear depth cue. z grows away from the eye along the view. At the
  // drawing's nearest vertex the factor is 1; at the farthest it is 0.
  // The color moves toward the room. Coverage stays, so piled edges do not
  // add back up to a solid stroke. The glow pass only scales: baking the room
  // into that image would blur a haze around the far strokes.
  float cue = 1.0;
  if (uDepthCue > 0.5) {
    vec3 at = mix(fA, fB, param);
    float z = dot(uCamPos - at, uCamBack);
    cue = clamp((uDepthFar - z) / (uDepthFar - uDepthNear), 0.0, 1.0);
    if (uGlowPass > 0.5) lit *= cue;
    else lit = mix(uClear, lit, cue);
  }
  float a = cov * alpha;
  if (uEncode > 0.5) {
    fragColor = vec4(encodeSrgb(shoulder(lit)) * a, a);
  } else {
    fragColor = vec4(lit * a, a);
  }
}
`;

function createWireResources() {
  wireReady = false;
  wireProgram = linkProgram(WIRE_VERT, WIRE_FRAG);
  if (!wireProgram) {
    console.error("The wireframe shader did not link; 3D shapes will not be drawn.");
    return;
  }
  wireVao = gl.createVertexArray();
  wireBuffer = gl.createBuffer();
  gl.bindVertexArray(wireVao);
  gl.bindBuffer(gl.ARRAY_BUFFER, cornerBuffer);
  const cornerLoc = gl.getAttribLocation(wireProgram, "aCorner");
  gl.enableVertexAttribArray(cornerLoc);
  gl.vertexAttribPointer(cornerLoc, 2, gl.FLOAT, false, 8, 0);
  gl.vertexAttribDivisor(cornerLoc, 0);
  gl.bindBuffer(gl.ARRAY_BUFFER, wireBuffer);
  const stride = WIRE_STRIDE * 4;
  wireAttrib("aP0", 3, 0, stride);
  wireAttrib("aP1", 3, 12, stride);
  wireAttrib("aHalf", 1, 24, stride);
  wireAttrib("aColor", 3, 28, stride);
  wireAttrib("aHeat0", 1, 40, stride);
  wireAttrib("aHeat1", 1, 44, stride);
  wireAttrib("aGlow", 1, 48, stride);
  gl.bindVertexArray(null);
  for (const name of [
    "uViewProj", "uViewport", "uFringePx", "uCamRight", "uCamBack",
    "uHeat", "uLamp", "uEncode", "uGlowPass",
    "uCamPos", "uClear", "uDepthNear", "uDepthFar", "uDepthCue",
  ]) {
    wireUniforms[name] = gl.getUniformLocation(wireProgram, name);
  }
  wireReady = true;
}

function wireAttrib(name, size, offset, stride) {
  const loc = gl.getAttribLocation(wireProgram, name);
  gl.enableVertexAttribArray(loc);
  gl.vertexAttribPointer(loc, size, gl.FLOAT, false, stride, offset);
  gl.vertexAttribDivisor(loc, 1);
}

function drawWires(viewProj, w, h, right, back, fringe, encode, glowPass, shoulder) {
  if (!wireReady || wireCount === 0 || !gl || gl.isContextLost()) return;
  gl.useProgram(wireProgram);
  gl.uniformMatrix4fv(wireUniforms.uViewProj, false, viewProj);
  gl.uniform2f(wireUniforms.uViewport, w, h);
  gl.uniform1f(wireUniforms.uFringePx, fringe);
  gl.uniform3f(wireUniforms.uCamRight, right[0], right[1], right[2]);
  gl.uniform3f(wireUniforms.uCamBack, back[0], back[1], back[2]);
  gl.uniform3f(wireUniforms.uCamPos, camPos[0], camPos[1], camPos[2]);
  gl.uniform3f(wireUniforms.uClear, CLEAR_LINEAR[0], CLEAR_LINEAR[1], CLEAR_LINEAR[2]);
  gl.uniform1f(wireUniforms.uDepthNear, depthNear);
  gl.uniform1f(wireUniforms.uDepthFar, depthFar);
  gl.uniform1f(wireUniforms.uDepthCue, depthCueOn ? 1 : 0);
  gl.uniform1f(wireUniforms.uHeat, heatExcess);
  gl.uniform3f(wireUniforms.uLamp, shoulder[0], shoulder[1], shoulder[2]);
  gl.uniform1f(wireUniforms.uEncode, encode);
  gl.uniform1f(wireUniforms.uGlowPass, glowPass);
  gl.bindVertexArray(wireVao);
  gl.bindBuffer(gl.ARRAY_BUFFER, wireBuffer);
  gl.bufferData(
    gl.ARRAY_BUFFER,
    wireData.subarray(0, wireCount * WIRE_STRIDE),
    gl.DYNAMIC_DRAW,
  );
  gl.drawArraysInstanced(gl.TRIANGLES, 0, 6, wireCount);
  gl.bindVertexArray(null);
}

function drawWires2d() {
  if (!drawing || !drawing.wires) return;
  for (const w of drawing.wires) {
    if (clock < w.start) continue;
    drawWire2d(w, penU(w));
  }
}

// The same prefix as the sheet, with z dropped. The 2D loop has no camera.
function drawWire2d(w, u) {
  const pts = w.pts;
  const edges = pts.length / 6;
  if (edges < 1 || !(w.thickness > 0)) return;
  const color = typeof w.color === "string" ? w.color : "#ffffff";
  if (u <= 0) {
    ctx.beginPath();
    ctx.fillStyle = color;
    ctx.arc(pts[0], pts[1], w.thickness / 2, 0, Math.PI * 2);
    ctx.fill();
    return;
  }
  ctx.beginPath();
  const n = u >= 1 ? edges : u * edges;
  const k = Math.min(edges, Math.floor(n));
  for (let i = 0; i < k; i++) {
    const o = i * 6;
    ctx.moveTo(pts[o], pts[o + 1]);
    ctx.lineTo(pts[o + 3], pts[o + 4]);
  }
  const frac = n - k;
  if (k < edges && frac > 0) {
    const o = k * 6;
    const ax = pts[o];
    const ay = pts[o + 1];
    ctx.moveTo(ax, ay);
    ctx.lineTo(ax + (pts[o + 3] - ax) * frac, ay + (pts[o + 4] - ay) * frac);
  }
  ctx.lineWidth = w.thickness;
  ctx.strokeStyle = color;
  ctx.stroke();
}

function appendWireEdges(edges, s) {
  if (s.radius !== undefined && s.center) {
    addSphereEdges(edges, s.center, s.radius, s.detail);
  } else if (s.size && s.center) {
    addBoxEdges(edges, s.center, s.size);
  } else if (s.a && s.b && s.c) {
    addTriangleEdges(edges, s.a, s.b, s.c);
  }
}

// detail is the meridian count. 0 chooses one from the radius, about one
// edge every 28 units, so a small ball stays open and a large one does not
// stay a handful of lines. The count is kept between 4 and 48.
function sphereDivisions(radius, detail) {
  const spacing = 28;
  let slices = Math.round(Math.abs(Number(detail)));
  if (!Number.isFinite(slices) || slices === 0) {
    slices = Math.round((2 * Math.PI * Math.abs(radius)) / spacing);
  }
  if (slices < 4) slices = 4;
  if (slices > 48) slices = 48;
  return { slices, stacks: Math.max(2, Math.round(slices / 2)) };
}

function addSphereEdges(edges, center, radius, detail) {
  const r = Math.abs(radius);
  if (!(r > 0)) return;
  const { slices, stacks } = sphereDivisions(r, detail);
  for (let j = 0; j < slices; j++) {
    for (let i = 0; i < stacks; i++) {
      pushEdge(
        edges,
        sphereAt(center, r, i, j, stacks, slices),
        sphereAt(center, r, i + 1, j, stacks, slices),
      );
    }
  }
  for (let i = 1; i < stacks; i++) {
    for (let j = 0; j < slices; j++) {
      pushEdge(
        edges,
        sphereAt(center, r, i, j, stacks, slices),
        sphereAt(center, r, i, j + 1, stacks, slices),
      );
    }
  }
}

// phi = 0 is the pole toward smaller program y, which is up on the sheet.
function sphereAt(center, r, i, j, stacks, slices) {
  const phi = (i / stacks) * Math.PI;
  const ring = Math.sin(phi);
  const theta = (j / slices) * Math.PI * 2;
  return [
    center.x + ring * Math.cos(theta) * r,
    center.y - Math.cos(phi) * r,
    center.z + ring * Math.sin(theta) * r,
  ];
}

function addBoxEdges(edges, center, size) {
  const hx = Math.abs(size.x) / 2;
  const hy = Math.abs(size.y) / 2;
  const hz = Math.abs(size.z) / 2;
  if (hx + hy + hz === 0) return;
  const p = (x, y, z) => [center.x + x, center.y + y, center.z + z];
  const v = [
    p(-hx, -hy, -hz),
    p(hx, -hy, -hz),
    p(hx, -hy, hz),
    p(-hx, -hy, hz),
    p(-hx, hy, -hz),
    p(hx, hy, -hz),
    p(hx, hy, hz),
    p(-hx, hy, hz),
  ];
  const pairs = [
    [0, 1], [1, 2], [2, 3], [3, 0],
    [0, 4], [1, 5], [2, 6], [3, 7],
    [4, 5], [5, 6], [6, 7], [7, 4],
  ];
  for (const [i, j] of pairs) pushEdge(edges, v[i], v[j]);
}

function addTriangleEdges(edges, a, b, c) {
  pushEdge(edges, [a.x, a.y, a.z], [b.x, b.y, b.z]);
  pushEdge(edges, [b.x, b.y, b.z], [c.x, c.y, c.z]);
  pushEdge(edges, [c.x, c.y, c.z], [a.x, a.y, a.z]);
}

function pushEdge(edges, a, b) {
  if (wireFloats + 6 > MAX_WIRE_FLOATS) return;
  const dx = a[0] - b[0];
  const dy = a[1] - b[1];
  const dz = a[2] - b[2];
  if (dx * dx + dy * dy + dz * dz < 1e-8) return;
  edges.push(a[0], a[1], a[2], b[0], b[1], b[2]);
  wireFloats += 6;
}
function dropTargets() {
  const lost = !gl || gl.isContextLost();
  if (!lost) {
    for (const t of [strokeTarget, glowTarget, bloomA, bloomB]) {
      if (!t) continue;
      gl.deleteFramebuffer(t.fbo);
      gl.deleteTexture(t.tex);
    }
    if (blackTex) gl.deleteTexture(blackTex);
  }
  strokeTarget = null;
  glowTarget = null;
  bloomA = null;
  bloomB = null;
  blackTex = null;
  targetW = 0;
  targetH = 0;
}

function makeTarget(w, h) {
  const tex = gl.createTexture();
  gl.bindTexture(gl.TEXTURE_2D, tex);
  gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA16F, w, h, 0, gl.RGBA, gl.HALF_FLOAT, null);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
  const fbo = gl.createFramebuffer();
  gl.bindFramebuffer(gl.FRAMEBUFFER, fbo);
  gl.framebufferTexture2D(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.TEXTURE_2D, tex, 0);
  const status = gl.checkFramebufferStatus(gl.FRAMEBUFFER);
  gl.bindFramebuffer(gl.FRAMEBUFFER, null);
  if (status !== gl.FRAMEBUFFER_COMPLETE) {
    gl.deleteFramebuffer(fbo);
    gl.deleteTexture(tex);
    return null;
  }
  return { tex, fbo, w, h };
}

function ensureBlack() {
  if (blackTex) return blackTex;
  blackTex = gl.createTexture();
  gl.bindTexture(gl.TEXTURE_2D, blackTex);
  gl.texImage2D(
    gl.TEXTURE_2D,
    0,
    gl.RGBA8,
    1,
    1,
    0,
    gl.RGBA,
    gl.UNSIGNED_BYTE,
    new Uint8Array([0, 0, 0, 0]),
  );
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.NEAREST);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.NEAREST);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
  return blackTex;
}

function ensureGlowTarget(w, h) {
  if (glowTarget && glowTarget.w === w && glowTarget.h === h) return true;
  if (glowTarget) {
    gl.deleteFramebuffer(glowTarget.fbo);
    gl.deleteTexture(glowTarget.tex);
    glowTarget = null;
  }
  glowTarget = makeTarget(w, h);
  return glowTarget != null;
}

function ensureTargets(w, h) {
  if (targetsFailed) return false;
  if (strokeTarget && targetW === w && targetH === h) return true;
  dropTargets();
  const qw = Math.max(1, Math.floor(w / 4));
  const qh = Math.max(1, Math.floor(h / 4));
  strokeTarget = makeTarget(w, h);
  bloomA = makeTarget(qw, qh);
  bloomB = makeTarget(qw, qh);
  if (!strokeTarget || !bloomA || !bloomB) {
    dropTargets();
    targetsFailed = true;
    console.error("The lamp's float targets could not be created; drawing the sheet without a halo.");
    return false;
  }
  targetW = w;
  targetH = h;
  ensureBlack();
  return true;
}

function blit(tex, dest, texelX, texelY, offset) {
  gl.bindFramebuffer(gl.FRAMEBUFFER, dest.fbo);
  gl.viewport(0, 0, dest.w, dest.h);
  gl.disable(gl.BLEND);
  gl.disable(gl.DEPTH_TEST);
  gl.useProgram(blitProgram);
  gl.activeTexture(gl.TEXTURE0);
  gl.bindTexture(gl.TEXTURE_2D, tex);
  gl.uniform1i(blitUniforms.uTex, 0);
  gl.uniform2f(blitUniforms.uTexel, texelX, texelY);
  gl.uniform1f(blitUniforms.uOffset, offset);
  gl.bindVertexArray(blitVao);
  gl.drawArrays(gl.TRIANGLES, 0, 6);
  gl.bindVertexArray(null);
}

// Downsample to one quarter on each side, then repeat the 4-tap blur.
// An unpainted drawing blurs the stroke image. A painted drawing blurs the
// glow image, where each stroke is weighted by its own glow.
function blurStroke(source) {
  blit(source.tex, bloomA, 1 / source.w, 1 / source.h, 1);
  let src = bloomA;
  let dst = bloomB;
  for (let i = 0; i < bloomIterations; i++) {
    blit(src.tex, dst, 1 / src.w, 1 / src.h, i + 0.5);
    const swap = src;
    src = dst;
    dst = swap;
  }
  return src.tex;
}

function present(bloomTex, w, h, shoulder) {
  gl.bindFramebuffer(gl.FRAMEBUFFER, null);
  gl.viewport(0, 0, w, h);
  gl.disable(gl.BLEND);
  gl.disable(gl.DEPTH_TEST);
  gl.disable(gl.DITHER);
  gl.useProgram(presentProgram);
  gl.activeTexture(gl.TEXTURE0);
  gl.bindTexture(gl.TEXTURE_2D, strokeTarget.tex);
  gl.uniform1i(presentUniforms.uStroke, 0);
  gl.activeTexture(gl.TEXTURE1);
  gl.bindTexture(gl.TEXTURE_2D, bloomTex || ensureBlack());
  gl.uniform1i(presentUniforms.uBloom, 1);
  gl.uniform3f(presentUniforms.uLamp, shoulder[0], shoulder[1], shoulder[2]);
  gl.uniform3f(presentUniforms.uClear, CLEAR_LINEAR[0], CLEAR_LINEAR[1], CLEAR_LINEAR[2]);
  gl.uniform1f(presentUniforms.uBloomOn, bloomTex ? 1 : 0);
  gl.bindVertexArray(blitVao);
  gl.drawArrays(gl.TRIANGLES, 0, 6);
  gl.bindVertexArray(null);
}

function buildSegments() {
  instanceCount = 0;
  wireCount = 0;
  if (!drawing) return;
  for (const p of drawing.paths) {
    if (clock < p.start) continue;
    appendPath(p, penU(p));
  }
  if (!drawing.wires) return;
  for (const w of drawing.wires) {
    if (clock < w.start) continue;
    appendWire(w, penU(w));
  }
  const { back } = basis(camPos, camTarget);
  measureWireDepth(back);
  if (depthCueOn) sortWiresFarToNear(back);
}

// Eye distance along the view. back points from the target toward the camera,
// so a farther point has a larger value. Program y grows downward.
function eyeDepth(x, programY, z, back) {
  const y = -programY;
  return (
    (camPos[0] - x) * back[0] +
    (camPos[1] - y) * back[1] +
    (camPos[2] - z) * back[2]
  );
}

// The cue's two ends are the whole drawing. A span under one world unit is a
// flat drawing, and the strokes stay covered. Reduced transparency keeps them
// solid too.
function measureWireDepth(back) {
  depthCueOn = false;
  depthNear = 0;
  depthFar = 1;
  if (reduceTransparency || !drawing || !drawing.wires) return;
  let near = Infinity;
  let far = -Infinity;
  let count = 0;
  for (const w of drawing.wires) {
    const pts = w.pts;
    for (let i = 0; i + 2 < pts.length; i += 3) {
      const d = eyeDepth(pts[i], pts[i + 1], pts[i + 2], back);
      if (d < near) near = d;
      if (d > far) far = d;
      count += 1;
    }
  }
  if (count < 2 || !(far - near > 1)) return;
  depthNear = near;
  depthFar = far;
  depthCueOn = true;
}

// Farther edges first, so a nearer stroke covers a crossing. Equal depths keep
// the order the pen revealed them in.
function sortWiresFarToNear(back) {
  const n = wireCount;
  if (n < 2) return;
  if (wireDepthKeys.length < n) wireDepthKeys = new Float64Array(n);
  if (wireOrder.length !== n) wireOrder = new Array(n);
  if (wireScratch.length < n * WIRE_STRIDE) {
    wireScratch = new Float32Array(n * WIRE_STRIDE);
  }
  for (let i = 0; i < n; i++) {
    wireOrder[i] = i;
    const o = i * WIRE_STRIDE;
    const mx = (wireData[o] + wireData[o + 3]) * 0.5;
    const my = (wireData[o + 1] + wireData[o + 4]) * 0.5;
    const mz = (wireData[o + 2] + wireData[o + 5]) * 0.5;
    wireDepthKeys[i] =
      (camPos[0] - mx) * back[0] +
      (camPos[1] - my) * back[1] +
      (camPos[2] - mz) * back[2];
  }
  wireOrder.sort((a, b) => wireDepthKeys[b] - wireDepthKeys[a]);
  for (let i = 0; i < n; i++) {
    const from = wireOrder[i] * WIRE_STRIDE;
    wireScratch.set(wireData.subarray(from, from + WIRE_STRIDE), i * WIRE_STRIDE);
  }
  wireData.set(wireScratch.subarray(0, n * WIRE_STRIDE));
}

// Heat is 1 at a point revealed this instant and 0 five tenths later.
// An instant path has no traveling nib. At endClock the whole term is 0.
function pathHeat(p, s) {
  if (p.end <= p.start) return 0;
  return heatAt(p.start + s * (p.end - p.start));
}

function heatAt(reveal) {
  if (!drawing || !(clock < drawing.endClock)) return 0;
  const age = clock - reveal;
  if (age <= 1e-4) return 1;
  if (age >= HEAT_WINDOW) return 0;
  return 1 - age / HEAT_WINDOW;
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
    const h = pathHeat(p, 0);
    pushSegment(pts[0], pts[1], pts[0], pts[1], half, color, h, h, p.glow);
    return;
  }
  const xs = [pts[0]];
  const ys = [pts[1]];
  const ss = [0];
  if (u >= 1) {
    for (let i = 1; i < count; i++) {
      xs.push(pts[2 * i]);
      ys.push(pts[2 * i + 1]);
      ss.push(i / (count - 1));
    }
  } else {
    const segs = count - 1;
    const f = u * segs;
    const k = Math.min(segs, Math.floor(f));
    for (let i = 1; i <= k; i++) {
      xs.push(pts[2 * i]);
      ys.push(pts[2 * i + 1]);
      ss.push(i / segs);
    }
    const frac = f - k;
    if (k < segs && frac > 0) {
      const ax = pts[2 * k];
      const ay = pts[2 * k + 1];
      const bx = pts[2 * k + 2];
      const by = pts[2 * k + 3];
      xs.push(ax + (bx - ax) * frac);
      ys.push(ay + (by - ay) * frac);
      ss.push(u);
    }
  }
  if (xs.length < 2) {
    const h = pathHeat(p, ss[0]);
    pushSegment(xs[0], ys[0], xs[0], ys[0], half, color, h, h, p.glow);
    return;
  }
  for (let i = 1; i < xs.length; i++) {
    pushSegment(
      xs[i - 1], ys[i - 1], xs[i], ys[i], half, color,
      pathHeat(p, ss[i - 1]), pathHeat(p, ss[i]), p.glow,
    );
  }
}

function pushSegment(x0, y0, x1, y1, half, color, heat0, heat1, glow) {
  if (instanceCount * STRIDE + STRIDE > instanceData.length) {
    const next = new Float32Array(instanceData.length * 2);
    next.set(instanceData);
    instanceData = next;
  }
  const o = instanceCount * STRIDE;
  // Program y grows downward. World +Y is up.
  instanceData[o] = x0;
  instanceData[o + 1] = -y0;
  instanceData[o + 2] = x1;
  instanceData[o + 3] = -y1;
  instanceData[o + 4] = half;
  instanceData[o + 5] = color[0];
  instanceData[o + 6] = color[1];
  instanceData[o + 7] = color[2];
  instanceData[o + 8] = heat0;
  instanceData[o + 9] = heat1;
  instanceData[o + 10] = glow;
  instanceCount += 1;
}

// The same prefix as appendPath, over disconnected edges. A finished edge is
// the whole segment. The current edge runs from its first vertex toward its
// second. The pen does not draw a line between one edge and the next.
function appendWire(w, u) {
  const pts = w.pts;
  const edges = pts.length / 6;
  if (edges < 1 || !(w.thickness > 0)) return;
  const half = w.thickness / 2;
  const color = parseColor(w.color);
  if (u <= 0) {
    const h = pathHeat(w, 0);
    pushWire(pts[0], pts[1], pts[2], pts[0], pts[1], pts[2], half, color, h, h, w.glow);
    return;
  }
  const n = u >= 1 ? edges : u * edges;
  const k = Math.min(edges, Math.floor(n));
  for (let i = 0; i < k; i++) {
    const o = i * 6;
    pushWire(
      pts[o], pts[o + 1], pts[o + 2],
      pts[o + 3], pts[o + 4], pts[o + 5],
      half, color,
      pathHeat(w, i / edges), pathHeat(w, (i + 1) / edges), w.glow,
    );
  }
  const frac = n - k;
  if (k < edges && frac > 0) {
    const o = k * 6;
    const ax = pts[o];
    const ay = pts[o + 1];
    const az = pts[o + 2];
    pushWire(
      ax, ay, az,
      ax + (pts[o + 3] - ax) * frac,
      ay + (pts[o + 4] - ay) * frac,
      az + (pts[o + 5] - az) * frac,
      half, color,
      pathHeat(w, k / edges), pathHeat(w, u), w.glow,
    );
  }
}

function pushWire(x0, y0, z0, x1, y1, z1, half, color, heat0, heat1, glow) {
  if (wireCount * WIRE_STRIDE + WIRE_STRIDE > wireData.length) {
    const next = new Float32Array(wireData.length * 2);
    next.set(wireData);
    wireData = next;
  }
  const o = wireCount * WIRE_STRIDE;
  // Program y grows downward. World +Y is up.
  wireData[o] = x0;
  wireData[o + 1] = -y0;
  wireData[o + 2] = z0;
  wireData[o + 3] = x1;
  wireData[o + 4] = -y1;
  wireData[o + 5] = z1;
  wireData[o + 6] = half;
  wireData[o + 7] = color[0];
  wireData[o + 8] = color[1];
  wireData[o + 9] = color[2];
  wireData[o + 10] = heat0;
  wireData[o + 11] = heat1;
  wireData[o + 12] = glow;
  wireCount += 1;
}

function parseColor(hex) {
  if (typeof hex !== "string") return LAMP;
  const h = hex.charAt(0) === "#" ? hex.slice(1) : hex;
  if (h.length !== 6) return LAMP;
  const n = Number.parseInt(h, 16);
  if (!Number.isFinite(n)) return LAMP;
  return decodeHex(h);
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
  ensureTransparencyMedia();
}

function ensureTransparencyMedia() {
  if (transparencyMedia || typeof matchMedia !== "function") return;
  transparencyMedia = matchMedia("(prefers-reduced-transparency: reduce)");
  reduceTransparency = transparencyMedia.matches;
  transparencyMedia.addEventListener("change", () => {
    reduceTransparency = transparencyMedia.matches;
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
