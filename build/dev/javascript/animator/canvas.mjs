// The canvas animation loop. The renderer is kept out of Lustre's virtual DOM:
// Gleam computes the full curve of every path once (whenever the code or
// `shape_slider` changes) and pushes it here via `setDrawing`. A single
// requestAnimationFrame loop owns the clock and, each frame, reveals a growing
// prefix of the precomputed points straight to the 2D context. So per frame
// there is no geometry work and no vdom diffing — just canvas strokes — which
// is what lets many paths animate at high frames per second.
//
// Values cross the Gleam/JS boundary directly — no JSON: a Gleam record arrives
// as an object with named fields, and a Gleam list is iterable.


let canvas = null;
let ctx = null;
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
// arrives. Returns whether it is there.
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
    ctx = canvas.getContext("2d");
  }
  return true;
}

function render() {
  if (!findCanvas()) return;
  ensureSize();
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

