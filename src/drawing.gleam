//// Drawing a program: call its draw function on the shape slider's value and
//// convert the list it returns into the Paths the animator renders.
////
//// The user's integers become the Float fields the geometry needs.

import errors.{type EvalError, BadDrawing, PathLimit}
import evaluator.{type GlobalFrame, type Value, VData, VInt, VList}
import gleam/int
import gleam/list
import gleam/result
import limits
import shape.{
  type Path, type Point, type Shape, type Vec3, Box, Line, Paint, Path, Point,
  Sphere, Triangle, Vec3,
}

/// Call the program's draw function on shape_slider, returning its list of
/// paths or the evaluation error, so the app can show failures.
pub fn try_draw(
  shape_slider: Int,
  global: GlobalFrame,
) -> Result(List(Path), EvalError) {
  case evaluator.run("draw", [VInt(shape_slider)], global) {
    Ok(VList(items)) ->
      // The step allowance bounds what evaluation can build, but the
      // renderer redraws every path each frame, so a finished drawing is
      // also capped.
      case list.length(items) > limits.path_limit {
        True -> Error(PathLimit)
        False -> list.try_map(items, to_path)
      }
    Ok(_) -> Error(BadDrawing("return value of draw is not a list"))
    Error(err) -> Error(err)
  }
}

fn to_path(v: Value) -> Result(Path, EvalError) {
  case v {
    VData("Path", [shape, VInt(start), VInt(end), VInt(thickness)]) -> {
      use s <- result.try(to_shape(shape))
      Ok(Path(
        s,
        int.to_float(start),
        int.to_float(end),
        int.to_float(thickness),
      ))
    }
    _ -> Error(BadDrawing("some element is not a well-formed path"))
  }
}

fn to_shape(v: Value) -> Result(Shape, EvalError) {
  case v {
    VData("Line", [start, end]) -> {
      use a <- result.try(to_point(start))
      use b <- result.try(to_point(end))
      Ok(Line(a, b))
    }
    VData("Sphere", [center, VInt(radius), detail]) -> {
      use c <- result.try(to_vec(center))
      use d <- result.try(to_detail(detail))
      Ok(Sphere(c, int.to_float(radius), d))
    }
    // A sphere built with no detail keeps the older two-argument shape.
    VData("Sphere", [center, VInt(radius)]) -> {
      use c <- result.try(to_vec(center))
      Ok(Sphere(c, int.to_float(radius), 0))
    }
    VData("Sphere", _) ->
      Error(BadDrawing(
        "a Sphere needs a Point3 center, an integer radius, and an integer detail",
      ))
    VData("Box", [center, size]) -> {
      use c <- result.try(to_vec(center))
      use s <- result.try(to_vec(size))
      Ok(Box(c, s))
    }
    VData("Box", _) ->
      Error(BadDrawing("a Box needs a Point3 center and a Point3 size"))
    VData("Triangle", [a, b, c]) -> {
      use pa <- result.try(to_vec(a))
      use pb <- result.try(to_vec(b))
      use pc <- result.try(to_vec(c))
      Ok(Triangle(pa, pb, pc))
    }
    VData("Triangle", _) ->
      Error(BadDrawing("a Triangle needs three Point3 corners"))
    VData(
      "Paint",
      [shape, VInt(red), VInt(green), VInt(blue), VInt(glow)],
    ) -> {
      use inner <- result.try(to_shape(shape))
      Ok(Paint(inner, red, green, blue, glow))
    }
    VData("Paint", _) ->
      Error(BadDrawing(
        "Paint needs a shape, red, green, and blue from 0 to 255, and a glow",
      ))
    _ -> Error(BadDrawing("a Path's shape must be a recognized shape"))
  }
}

fn to_detail(v: Value) -> Result(Int, EvalError) {
  case v {
    VInt(n) -> Ok(n)
    _ -> Error(BadDrawing("a Sphere's detail must be an integer"))
  }
}

fn to_vec(v: Value) -> Result(Vec3, EvalError) {
  case v {
    VData("Point3", [VInt(x), VInt(y), VInt(z)]) ->
      Ok(Vec3(int.to_float(x), int.to_float(y), int.to_float(z)))
    _ -> Error(BadDrawing("expected a Point3"))
  }
}

fn to_point(v: Value) -> Result(Point, EvalError) {
  case v {
    VData("Point", [VInt(x), VInt(y)]) ->
      Ok(Point(int.to_float(x), int.to_float(y)))
    _ -> Error(BadDrawing("expected a Point"))
  }
}
