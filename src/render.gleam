//// Convert each shape into what canvas.mjs draws.
////
//// A line becomes a RenderPath, the polyline the sheet already strokes.
//// A sphere, box, or triangle becomes a RenderSolid: the wireframe of that
//// shape. Colour, thickness, and the start and end times travel with both,
//// so the renderer's clock needs no shape knowledge. Thickness is the width
//// of the stroke, for a line and for a wireframe.

import gleam/int
import gleam/list
import gleam/string
import shape.{
  type Path, type Point, type Shape, type Vec3, Box, Line, Paint, Sphere, Triangle,
}

/// One path as canvas.mjs draws a line: the polyline, stroke colour and width,
/// and the start and end times (in tenths of a second) of the reveal.
pub type RenderPath {
  RenderPath(
    points: List(Point),
    thickness: Float,
    color: String,
    start: Float,
    end: Float,
    glow: Float,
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
    glow: Float,
  )
  SolidBox(
    center: Vec3,
    size: Vec3,
    color: String,
    start: Float,
    end: Float,
    thickness: Float,
    glow: Float,
  )
  SolidTriangle(
    a: Vec3,
    b: Vec3,
    c: Vec3,
    color: String,
    start: Float,
    end: Float,
    thickness: Float,
    glow: Float,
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
///
/// setDrawing takes the lines alone, as a List(RenderPath), which is what the
/// graders read when they watch it. The wireframes go to setSolids first, and
/// setDrawing draws them with the lines. A setDrawing with no setSolids before
/// it draws lines only.
pub fn set_drawing(scene: Scene) -> Nil {
  set_solids(scene.solids)
  set_lines(scene.paths)
}

@external(javascript, "./canvas.mjs", "setSolids")
fn set_solids(solids: List(RenderSolid)) -> Nil

@external(javascript, "./canvas.mjs", "setDrawing")
fn set_lines(paths: List(RenderPath)) -> Nil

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
  let #(ink, glow) = ink_of(path.shape, color)
  case geometry(path.shape) {
    Line(a, b) ->
      Ok(RenderPath([a, b], path.thickness, ink, path.start, path.end, glow))
    Sphere(_, _, _) -> Error(Nil)
    Box(_, _) -> Error(Nil)
    Triangle(_, _, _) -> Error(Nil)
    Paint(_, _, _, _, _) -> Error(Nil)
  }
}

fn solid_of(path: Path, color: String) -> Result(RenderSolid, Nil) {
  let #(ink, glow) = ink_of(path.shape, color)
  case geometry(path.shape) {
    Line(_, _) -> Error(Nil)
    Sphere(center, radius, detail) ->
      Ok(SolidSphere(
        center,
        radius,
        detail,
        ink,
        path.start,
        path.end,
        path.thickness,
        glow,
      ))
    Box(center, size) ->
      Ok(SolidBox(
        center,
        size,
        ink,
        path.start,
        path.end,
        path.thickness,
        glow,
      ))
    Triangle(a, b, c) ->
      Ok(SolidTriangle(
        a,
        b,
        c,
        ink,
        path.start,
        path.end,
        path.thickness,
        glow,
      ))
    Paint(_, _, _, _, _) -> Error(Nil)
  }
}

// The outer Paint is the one that shows. An unpainted shape keeps the lamp.
fn ink_of(shape: Shape, fallback: String) -> #(String, Float) {
  case shape {
    Paint(_, red, green, blue, glow) -> #(
      rgb_hex(red, green, blue),
      glow_amount(glow),
    )
    _ -> #(fallback, 1.0)
  }
}

fn geometry(shape: Shape) -> Shape {
  case shape {
    Paint(inner, _, _, _, _) -> geometry(inner)
    other -> other
  }
}

// 100 is the ordinary halo. 0 leaves the stroke out of it. 400 is the hottest.
fn glow_amount(amount: Int) -> Float {
  int.to_float(int.clamp(amount, 0, 400)) /. 100.0
}

fn rgb_hex(red: Int, green: Int, blue: Int) -> String {
  "#" <> byte_hex(red) <> byte_hex(green) <> byte_hex(blue)
}

fn byte_hex(n: Int) -> String {
  let hex = int.to_base16(int.clamp(n, 0, 255))
  case string.length(hex) {
    1 -> "0" <> hex
    _ -> hex
  }
}
