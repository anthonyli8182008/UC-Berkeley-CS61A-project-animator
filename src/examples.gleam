//// The drawings that a browser with no saved library starts with: each one's
//// name and source. fan is first, so that is the drawing a new library opens.
//// The first four are lines on the sheet. sphere, box, and beacon are wireframes.

pub const all = [
  #(
    "fan",
    "fn draw(shape_slider: Int) -> List(Path) {
  fan(30, Point(-200, -200))
}

fn fan(n: Int, start: Point) -> List(Path) {
  case n > 0 {
    True -> {
      let finish = case n == 30 {
        True -> 0
        False -> 30
      }
      [Path(Line(start, Point(n * 10, 200)), 0, finish, 3), ..fan(n - 1, start)]
    }
    False -> []
  }
}
",
  ),
  #(
    "square_spiral",
    "fn draw(shape_slider: Int) -> List(Path) {
  let turns = 20 + shape_slider / 4
  spiral(Point(0, 0), Point(1, 0), 0, turns)
}

fn spiral(p: Point, d: Point, i: Int, n: Int) -> List(Path) {
  case i == n {
    True -> []
    False -> {
      let len = { i / 2 + 1 } * 24
      let q = Point(p.x + d.x * len, p.y + d.y * len)
      [
        Path(Line(p, q), i * 3, i * 3 + 3, 3),
        ..spiral(q, Point(0 - d.y, d.x), i + 1, n)
      ]
    }
  }
}
",
  ),
  #(
    "string_art",
    "fn draw(shape_slider: Int) -> List(Path) {
  let n = 8 + shape_slider / 10
  list.flatten([
    quadrant(1, 1, n, 0),
    quadrant(-1, 1, n, n + 1),
    quadrant(-1, -1, n, { n + 1 } * 2),
    quadrant(1, -1, n, { n + 1 } * 3),
  ])
}

fn quadrant(sx: Int, sy: Int, n: Int, base: Int) -> List(Path) {
  strings(0, sx, sy, n, base)
}

fn strings(i: Int, sx: Int, sy: Int, n: Int, base: Int) -> List(Path) {
  case i > n {
    True -> []
    False -> {
      let a = Point(sx * 420 * i / n, 0)
      let b = Point(0, sy * 420 * { n - i } / n)
      let t = { base + i } * 2
      [Path(Line(a, b), t, t + 8, 2), ..strings(i + 1, sx, sy, n, base)]
    }
  }
}
",
  ),
  #(
    "tree",
    "fn draw(shape_slider: Int) -> List(Path) {
  let depth = 4 + shape_slider / 20
  branch(Point(0, 420), Point(0, -220), 0, depth)
}

fn branch(p: Point, d: Point, level: Int, depth: Int) -> List(Path) {
  case level == depth {
    True -> []
    False -> {
      let q = Point(p.x + d.x, p.y + d.y)
      let left = Point({ d.x - d.y } / 2, { d.y + d.x } / 2)
      let right = Point({ d.x + d.y } / 2, { d.y - d.x } / 2)
      [
        Path(Line(p, q), level * 4, level * 4 + 4, depth - level),
        ..list.append(
          branch(q, left, level + 1, depth),
          branch(q, right, level + 1, depth),
        )
      ]
    }
  }
}
",
  ),
  #(
    "sphere",
    "fn draw(shape_slider: Int) -> List(Path) {
  let detail = 16 + shape_slider / 3
  [Path(Sphere(Point3(0, 0, 0), 150, detail), 0, 40, 2)]
}
",
  ),
  #(
    "box",
    "fn draw(shape_slider: Int) -> List(Path) {
  let side = 90 + shape_slider * 2
  let depth = 50 + shape_slider
  [Path(Box(Point3(0, 0, 0), Point3(side, side, depth)), 0, 24, 3)]
}
",
  ),
  #(
    "beacon",
    "fn draw(shape_slider: Int) -> List(Path) {
  let rise = shape_slider * 2
  list.flatten([
    plinth(),
    corners(),
    shaft(rise),
    lamp(rise),
    roof(rise),
  ])
}

fn plinth() -> List(Path) {
  [
    Path(Box(Point3(0, 180, 0), Point3(240, 36, 180)), 0, 8, 3),
    Path(Box(Point3(0, 140, 40), Point3(28, 56, 16)), 8, 16, 3),
  ]
}

fn corners() -> List(Path) {
  [
    Path(Sphere(Point3(100, 148, 72), 14), 4, 12, 3),
    Path(Sphere(Point3(-100, 148, 72), 14), 4, 12, 3),
    Path(Sphere(Point3(100, 148, -72), 14), 6, 14, 3),
    Path(Sphere(Point3(-100, 148, -72), 14), 6, 14, 3),
  ]
}

fn shaft(rise: Int) -> List(Path) {
  let height = 260 + rise
  let bottom = 166
  let top = bottom - height
  let center_y = bottom - height / 2
  let band = top + 28
  [
    Path(Box(Point3(0, center_y, 0), Point3(64, height, 64)), 6, 18, 3),
    Path(Box(Point3(0, band, 0), Point3(120, 16, 120)), 14, 22, 3),
    Path(Box(Point3(0, band, 68), Point3(48, 12, 20)), 16, 24, 3),
  ]
}

fn lamp(rise: Int) -> List(Path) {
  let top = 166 - { 260 + rise }
  [Path(Sphere(Point3(0, top - 40, 0), 40), 18, 28, 3)]
}

fn roof(rise: Int) -> List(Path) {
  let top = 166 - { 260 + rise }
  let base_y = top - 70
  let apex_y = base_y - 56
  let apex = Point3(0, apex_y, 0)
  [
    Path(Triangle(apex, Point3(48, base_y, 48), Point3(-48, base_y, 48)), 24, 34, 3),
    Path(Triangle(apex, Point3(-48, base_y, 48), Point3(-48, base_y, -48)), 24, 34, 3),
    Path(Triangle(apex, Point3(-48, base_y, -48), Point3(48, base_y, -48)), 24, 34, 3),
    Path(Triangle(apex, Point3(48, base_y, -48), Point3(48, base_y, 48)), 24, 34, 3),
  ]
}
",
  ),
]
