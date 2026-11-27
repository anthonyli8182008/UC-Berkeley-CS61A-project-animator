//// The drawing types produced by the evaluator and rendered by the animator.
////
//// The canvas maps a 1000-wide box centred on the origin onto its full size.
//// x, y, and thickness are in those units. Point3 uses the same units for z.
//// y grows downward. z = 0 is the sheet lines are drawn on, and positive z
//// comes toward the camera in its opening view.

/// A point in world coordinates.
pub type Point {
  Point(x: Float, y: Float)
}

/// A position in the same box as Point, plus depth. Not a field of Point.
pub type Vec3 {
  Vec3(x: Float, y: Float, z: Float)
}

pub type Shape {
  Line(start: Point, end: Point)
  // detail is the number of meridians. 0 asks the renderer to choose from the radius.
  Sphere(center: Vec3, radius: Float, detail: Int)
  Box(center: Vec3, size: Vec3)
  Triangle(a: Vec3, b: Vec3, c: Vec3)
  // The wrapped shape, in a chosen color. red, green, and blue are 0 to 255.
  // glow is a percent of the ordinary halo: 100 matches an unpainted path.
  Paint(shape: Shape, red: Int, green: Int, blue: Int, glow: Int)
}

pub type Path {
  // start and end are the times (in tenths of a second) between which the path is
  // drawn: the reveal runs linearly from nothing at start to the complete shape at
  // end. A path with end <= start appears complete the moment it starts.
  Path(shape: Shape, start: Float, end: Float, thickness: Float)
}
