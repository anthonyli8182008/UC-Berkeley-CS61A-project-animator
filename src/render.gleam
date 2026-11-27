//// Convert each shape into what canvas.mjs draws.
////
//// A line becomes a RenderPath, the polyline the sheet already strokes.
//// A sphere, box, or triangle becomes a RenderSolid: the wireframe of that
//// shape. Colour, thickness, and the start and end times travel with both,
//// so the renderer's clock needs no shape knowledge. Thickness is the width
//// of the stroke, for a line and for a wireframe.

import gleam/list
import shape.{type Path, type Point, type Vec3, Box, Line, Sphere, Triangle}

/// One path as canvas.mjs draws a line: the polyline, stroke colour and width,
/// and the start and end times (in tenths of a second) of the reveal.
pub type RenderPath {
  RenderPath(
    points: List(Point),
    thickness: Float,
    color: String,
    start: Float,
    end: Float,
  )
}

/// One wireframe. Coordinates are still program space: y grows downward, and
/// positive z comes toward the opening camera. canvas.mjs walks the edges in
/// order and strokes each one.
pub type RenderSolid {
  SolidSphere(
    center: Vec3,
    radius: Float,
    detail: Int,
    color: String,
    start: Float,
    end: Float,
    thickness: Float,
  )
  SolidBox(
    center: Vec3,
    size: Vec3,
    color: String,
    start: Float,
    end: Float,
    thickness: Float,
  )
  SolidTriangle(
    a: Vec3,
    b: Vec3,
    c: Vec3,
    color: String,
    start: Float,
    end: Float,
    thickness: Float,
  )
}

/// The lines and the wireframes of one drawing. A line-only drawing has an
/// empty wireframe list, and the sheet is drawn exactly as before.
pub type Scene {
  Scene(paths: List(RenderPath), solids: List(RenderSolid))
}

// ── The canvas (canvas.mjs) ───────────────────────────────────────────────────

/// Replace the drawing being animated in the page's
/// `<canvas id="animation-canvas">` element. If that element doesn't appear within
/// about 10 seconds, this logs an error to the browser console. This keeps the
/// current time, so a drawing that replaces a finished one appears complete. To
/// animate it from the start, also call reset_clock.
@external(javascript, "./canvas.mjs", "setDrawing")
pub fn set_drawing(scene: Scene) -> Nil

/// Set the animation's speed, as a multiple of its normal speed: 1.0 is normal and
/// is where it starts, 0.0 pauses, and a negative rate plays it backward.
/// Time stops at the start of the drawing and when its last path finishes, so
/// playing a finished drawing again takes a call to reset_clock.
@external(javascript, "./canvas.mjs", "setSpeed")
pub fn set_speed(rate: Float) -> Nil

/// Jump the animation back to clock 0. An instant path is complete, and any
/// other path with clock >= start shows its start cap.
@external(javascript, "./canvas.mjs", "resetClock")
pub fn reset_clock() -> Nil

/// Split a drawing into the lines the sheet strokes and the wireframes the
/// same view strokes with them. Both keep the path's start, end, and thickness.
pub fn scene(paths: List(Path), color: String) -> Scene {
  Scene(
    paths: list.filter_map(paths, line_of(_, color)),
    solids: list.filter_map(paths, solid_of(_, color)),
  )
}

fn line_of(path: Path, color: String) -> Result(RenderPath, Nil) {
  case path.shape {
    Line(a, b) ->
      Ok(RenderPath([a, b], path.thickness, color, path.start, path.end))
    Sphere(_, _, _) -> Error(Nil)
    Box(_, _) -> Error(Nil)
    Triangle(_, _, _) -> Error(Nil)
  }
}

fn solid_of(path: Path, color: String) -> Result(RenderSolid, Nil) {
  case path.shape {
    Line(_, _) -> Error(Nil)
    Sphere(center, radius, detail) ->
      Ok(SolidSphere(
        center,
        radius,
        detail,
        color,
        path.start,
        path.end,
        path.thickness,
      ))
    Box(center, size) ->
      Ok(SolidBox(center, size, color, path.start, path.end, path.thickness))
    Triangle(a, b, c) ->
      Ok(SolidTriangle(a, b, c, color, path.start, path.end, path.thickness))
  }
}
