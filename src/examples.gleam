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
    "fn sp(x: Int, z: Int, t: Int, bottom: Int, height: Int) -> Point3 {
  Point3(x, bottom - t * height / 1000, z)
}

fn draw(shape_slider: Int) -> List(Path) {
  let rise = shape_slider * 2
  let height = 220 + rise
  let bottom = 132
  let top = bottom - height
  list.flatten([
    stones(),
    entrance(),
    finials(),
    shaft(bottom, height),
    crown(top),
  ])
}

fn stones() -> List(Path) {
  [
    // Rocks
    Path(Triangle(Point3(138, 252, 2), Point3(198, 246, 17), Point3(178, 252, 46)), 0, 8, 2),
    Path(Triangle(Point3(138, 252, 2), Point3(178, 252, 46), Point3(153, 248, 35)), 0, 8, 2),
    Path(Triangle(Point3(138, 252, 2), Point3(198, 246, 17), Point3(174, 206, 20)), 0, 8, 2),
    Path(Triangle(Point3(198, 246, 17), Point3(178, 252, 46), Point3(174, 206, 20)), 0, 8, 2),
    Path(Triangle(Point3(178, 252, 46), Point3(153, 248, 35), Point3(174, 206, 20)), 0, 8, 2),
    Path(Triangle(Point3(153, 248, 35), Point3(138, 252, 2), Point3(174, 206, 20)), 0, 8, 2),
    Path(Triangle(Point3(102, 250, 106), Point3(146, 244, 118), Point3(131, 250, 142)), 0, 8, 2),
    Path(Triangle(Point3(102, 250, 106), Point3(131, 250, 142), Point3(113, 246, 133)), 0, 8, 2),
    Path(Triangle(Point3(102, 250, 106), Point3(146, 244, 118), Point3(120, 220, 129)), 0, 8, 2),
    Path(Triangle(Point3(146, 244, 118), Point3(131, 250, 142), Point3(120, 220, 129)), 0, 8, 2),
    Path(Triangle(Point3(131, 250, 142), Point3(113, 246, 133), Point3(120, 220, 129)), 0, 8, 2),
    Path(Triangle(Point3(113, 246, 133), Point3(102, 250, 106), Point3(120, 220, 129)), 0, 8, 2),
    Path(Triangle(Point3(96, 251, 142), Point3(128, 245, 152), Point3(117, 251, 170)), 0, 8, 2),
    Path(Triangle(Point3(96, 251, 142), Point3(117, 251, 170), Point3(104, 247, 163)), 0, 8, 2),
    Path(Triangle(Point3(96, 251, 142), Point3(128, 245, 152), Point3(115, 229, 154)), 0, 8, 2),
    Path(Triangle(Point3(128, 245, 152), Point3(117, 251, 170), Point3(115, 229, 154)), 0, 8, 2),
    Path(Triangle(Point3(117, 251, 170), Point3(104, 247, 163), Point3(115, 229, 154)), 0, 8, 2),
    Path(Triangle(Point3(104, 247, 163), Point3(96, 251, 142), Point3(115, 229, 154)), 0, 8, 2),
    Path(Triangle(Point3(-178, 251, 68), Point3(-122, 245, 80), Point3(-141, 251, 104)), 0, 8, 2),
    Path(Triangle(Point3(-178, 251, 68), Point3(-141, 251, 104), Point3(-164, 247, 95)), 0, 8, 2),
    Path(Triangle(Point3(-178, 251, 68), Point3(-122, 245, 80), Point3(-145, 211, 89)), 0, 8, 2),
    Path(Triangle(Point3(-122, 245, 80), Point3(-141, 251, 104), Point3(-145, 211, 89)), 0, 8, 2),
    Path(Triangle(Point3(-141, 251, 104), Point3(-164, 247, 95), Point3(-145, 211, 89)), 0, 8, 2),
    Path(Triangle(Point3(-164, 247, 95), Point3(-178, 251, 68), Point3(-145, 211, 89)), 0, 8, 2),
    Path(Triangle(Point3(-198, 249, -44), Point3(-158, 243, -28), Point3(-172, 249, 4)), 0, 8, 2),
    Path(Triangle(Point3(-198, 249, -44), Point3(-172, 249, 4), Point3(-188, 245, -8)), 0, 8, 2),
    Path(Triangle(Point3(-198, 249, -44), Point3(-158, 243, -28), Point3(-184, 221, -18)), 0, 8, 2),
    Path(Triangle(Point3(-158, 243, -28), Point3(-172, 249, 4), Point3(-184, 221, -18)), 0, 8, 2),
    Path(Triangle(Point3(-172, 249, 4), Point3(-188, 245, -8), Point3(-184, 221, -18)), 0, 8, 2),
    Path(Triangle(Point3(-188, 245, -8), Point3(-198, 249, -44), Point3(-184, 221, -18)), 0, 8, 2),
    Path(Triangle(Point3(-126, 250, -152), Point3(-74, 244, -141), Point3(-92, 250, -120)), 0, 8, 2),
    Path(Triangle(Point3(-126, 250, -152), Point3(-92, 250, -120), Point3(-113, 246, -128)), 0, 8, 2),
    Path(Triangle(Point3(-126, 250, -152), Point3(-74, 244, -141), Point3(-96, 214, -141)), 0, 8, 2),
    Path(Triangle(Point3(-74, 244, -141), Point3(-92, 250, -120), Point3(-96, 214, -141)), 0, 8, 2),
    Path(Triangle(Point3(-92, 250, -120), Point3(-113, 246, -128), Point3(-96, 214, -141)), 0, 8, 2),
    Path(Triangle(Point3(-113, 246, -128), Point3(-126, 250, -152), Point3(-96, 214, -141)), 0, 8, 2),
    Path(Triangle(Point3(10, 252, -182), Point3(46, 246, -168), Point3(34, 252, -142)), 0, 8, 2),
    Path(Triangle(Point3(10, 252, -182), Point3(34, 252, -142), Point3(19, 248, -152)), 0, 8, 2),
    Path(Triangle(Point3(10, 252, -182), Point3(46, 246, -168), Point3(25, 228, -158)), 0, 8, 2),
    Path(Triangle(Point3(46, 246, -168), Point3(34, 252, -142), Point3(25, 228, -158)), 0, 8, 2),
    Path(Triangle(Point3(34, 252, -142), Point3(19, 248, -152), Point3(25, 228, -158)), 0, 8, 2),
    Path(Triangle(Point3(19, 248, -152), Point3(10, 252, -182), Point3(25, 228, -158)), 0, 8, 2),
    Path(Triangle(Point3(124, 248, -118), Point3(188, 242, -106), Point3(166, 248, -82)), 0, 8, 2),
    Path(Triangle(Point3(124, 248, -118), Point3(166, 248, -82), Point3(140, 244, -91)), 0, 8, 2),
    Path(Triangle(Point3(124, 248, -118), Point3(188, 242, -106), Point3(163, 204, -98)), 0, 8, 2),
    Path(Triangle(Point3(188, 242, -106), Point3(166, 248, -82), Point3(163, 204, -98)), 0, 8, 2),
    Path(Triangle(Point3(166, 248, -82), Point3(140, 244, -91), Point3(163, 204, -98)), 0, 8, 2),
    Path(Triangle(Point3(140, 244, -91), Point3(124, 248, -118), Point3(163, 204, -98)), 0, 8, 2),
    Path(Triangle(Point3(178, 253, -24), Point3(206, 247, -16), Point3(196, 253, 0)), 0, 8, 2),
    Path(Triangle(Point3(178, 253, -24), Point3(196, 253, 0), Point3(185, 249, -6)), 0, 8, 2),
    Path(Triangle(Point3(178, 253, -24), Point3(206, 247, -16), Point3(190, 233, -9)), 0, 8, 2),
    Path(Triangle(Point3(206, 247, -16), Point3(196, 253, 0), Point3(190, 233, -9)), 0, 8, 2),
    Path(Triangle(Point3(196, 253, 0), Point3(185, 249, -6), Point3(190, 233, -9)), 0, 8, 2),
    Path(Triangle(Point3(185, 249, -6), Point3(178, 253, -24), Point3(190, 233, -9)), 0, 8, 2),
    // Foundation
    Path(Box(Point3(0, 239, 0), Point3(300, 22, 210)), 0, 8, 3),
    // Pedestal
    Path(Box(Point3(0, 208, 0), Point3(220, 40, 160)), 3, 10, 3),
    // Base
    Path(Box(Point3(0, 167, 0), Point3(170, 42, 130)), 5, 12, 3),
    // Cap
    Path(Box(Point3(0, 139, 0), Point3(140, 14, 108)), 7, 14, 3),
    // OilHouse
    Path(Box(Point3(-146, 206, -42), Point3(76, 44, 56)), 6, 13, 2),
    // OilHouseWindow
    Path(Box(Point3(-148, 208, -8), Point3(16, 16, 12)), 9, 14, 2),
    // OilHouseRoof
    Path(Triangle(Point3(-184, 184, -70), Point3(-108, 184, -70), Point3(-108, 162, -42)), 8, 14, 2),
    Path(Triangle(Point3(-184, 184, -70), Point3(-108, 162, -42), Point3(-184, 162, -42)), 8, 14, 2),
    Path(Triangle(Point3(-184, 184, -14), Point3(-108, 184, -14), Point3(-108, 162, -42)), 8, 14, 2),
    Path(Triangle(Point3(-184, 184, -14), Point3(-108, 162, -42), Point3(-184, 162, -42)), 8, 14, 2),
    Path(Triangle(Point3(-184, 184, -70), Point3(-184, 184, -14), Point3(-184, 162, -42)), 8, 14, 2),
    Path(Triangle(Point3(-108, 184, -70), Point3(-108, 184, -14), Point3(-108, 162, -42)), 8, 14, 2),
  ]
}

fn entrance() -> List(Path) {
  [
    // Step1
    Path(Box(Point3(0, 192, 91), Point3(52, 12, 36)), 6, 12, 2),
    // Step2
    Path(Box(Point3(0, 207, 124), Point3(72, 18, 40)), 7, 13, 2),
    // Step3
    Path(Box(Point3(0, 226, 160), Point3(92, 20, 42)), 8, 14, 2),
    // Door
    Path(Box(Point3(0, 177, 69), Point3(26, 18, 8)), 9, 16, 2),
    // JambLeft
    Path(Box(Point3(-22, 177, 70), Point3(6, 18, 10)), 9, 16, 2),
    // JambRight
    Path(Box(Point3(22, 177, 70), Point3(6, 18, 10)), 9, 16, 2),
    // Arch
    Path(Triangle(Point3(-16, 168, 74), Point3(-14, 160, 74), Point3(-18, 158, 74)), 11, 17, 2),
    Path(Triangle(Point3(-16, 168, 74), Point3(-18, 158, 74), Point3(-21, 168, 74)), 11, 17, 2),
    Path(Triangle(Point3(-21, 168, 67), Point3(-18, 158, 67), Point3(-18, 158, 74)), 11, 17, 2),
    Path(Triangle(Point3(-21, 168, 67), Point3(-18, 158, 74), Point3(-21, 168, 74)), 11, 17, 2),
    Path(Triangle(Point3(-14, 160, 74), Point3(-8, 154, 74), Point3(-11, 150, 74)), 11, 17, 2),
    Path(Triangle(Point3(-14, 160, 74), Point3(-11, 150, 74), Point3(-18, 158, 74)), 11, 17, 2),
    Path(Triangle(Point3(-18, 158, 67), Point3(-11, 150, 67), Point3(-11, 150, 74)), 11, 17, 2),
    Path(Triangle(Point3(-18, 158, 67), Point3(-11, 150, 74), Point3(-18, 158, 74)), 11, 17, 2),
    Path(Triangle(Point3(-8, 154, 74), Point3(0, 152, 74), Point3(0, 147, 74)), 11, 17, 2),
    Path(Triangle(Point3(-8, 154, 74), Point3(0, 147, 74), Point3(-11, 150, 74)), 11, 17, 2),
    Path(Triangle(Point3(-11, 150, 67), Point3(0, 147, 67), Point3(0, 147, 74)), 11, 17, 2),
    Path(Triangle(Point3(-11, 150, 67), Point3(0, 147, 74), Point3(-11, 150, 74)), 11, 17, 2),
    Path(Triangle(Point3(0, 152, 74), Point3(8, 154, 74), Point3(10, 150, 74)), 11, 17, 2),
    Path(Triangle(Point3(0, 152, 74), Point3(10, 150, 74), Point3(0, 147, 74)), 11, 17, 2),
    Path(Triangle(Point3(0, 147, 67), Point3(10, 150, 67), Point3(10, 150, 74)), 11, 17, 2),
    Path(Triangle(Point3(0, 147, 67), Point3(10, 150, 74), Point3(0, 147, 74)), 11, 17, 2),
    Path(Triangle(Point3(8, 154, 74), Point3(14, 160, 74), Point3(18, 158, 74)), 11, 17, 2),
    Path(Triangle(Point3(8, 154, 74), Point3(18, 158, 74), Point3(10, 150, 74)), 11, 17, 2),
    Path(Triangle(Point3(10, 150, 67), Point3(18, 158, 67), Point3(18, 158, 74)), 11, 17, 2),
    Path(Triangle(Point3(10, 150, 67), Point3(18, 158, 74), Point3(10, 150, 74)), 11, 17, 2),
    Path(Triangle(Point3(14, 160, 74), Point3(16, 168, 74), Point3(21, 168, 74)), 11, 17, 2),
    Path(Triangle(Point3(14, 160, 74), Point3(21, 168, 74), Point3(18, 158, 74)), 11, 17, 2),
    Path(Triangle(Point3(18, 158, 67), Point3(21, 168, 67), Point3(21, 168, 74)), 11, 17, 2),
    Path(Triangle(Point3(18, 158, 67), Point3(21, 168, 74), Point3(18, 158, 74)), 11, 17, 2),
  ]
}

fn finials() -> List(Path) {
  [
    // FinialPedestal0
    Path(Box(Point3(62, 126, 46), Point3(14, 12, 14)), 8, 15, 2),
    // Finial0
    Path(Sphere(Point3(62, 110, 46), 10, 8), 10, 17, 2),
    // FinialPedestal1
    Path(Box(Point3(62, 126, -46), Point3(14, 12, 14)), 8, 15, 2),
    // Finial1
    Path(Sphere(Point3(62, 110, -46), 10, 8), 10, 17, 2),
    // FinialPedestal2
    Path(Box(Point3(-62, 126, 46), Point3(14, 12, 14)), 8, 15, 2),
    // Finial2
    Path(Sphere(Point3(-62, 110, 46), 10, 8), 10, 17, 2),
    // FinialPedestal3
    Path(Box(Point3(-62, 126, -46), Point3(14, 12, 14)), 8, 15, 2),
    // Finial3
    Path(Sphere(Point3(-62, 110, -46), 10, 8), 10, 17, 2),
  ]
}

fn shaft(bottom: Int, height: Int) -> List(Path) {
  [
    // ShaftBay0
    Path(Triangle(sp(46, 19, 0, bottom, height), sp(19, 46, 0, bottom, height), sp(18, 44, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(46, 19, 0, bottom, height), sp(18, 44, 125, bottom, height), sp(44, 18, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(19, 46, 0, bottom, height), sp(-19, 46, 0, bottom, height), sp(-18, 44, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(19, 46, 0, bottom, height), sp(-18, 44, 125, bottom, height), sp(18, 44, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(-19, 46, 0, bottom, height), sp(-46, 19, 0, bottom, height), sp(-44, 18, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(-19, 46, 0, bottom, height), sp(-44, 18, 125, bottom, height), sp(-18, 44, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(-46, 19, 0, bottom, height), sp(-46, -19, 0, bottom, height), sp(-44, -18, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(-46, 19, 0, bottom, height), sp(-44, -18, 125, bottom, height), sp(-44, 18, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(-46, -19, 0, bottom, height), sp(-19, -46, 0, bottom, height), sp(-18, -44, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(-46, -19, 0, bottom, height), sp(-18, -44, 125, bottom, height), sp(-44, -18, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(-19, -46, 0, bottom, height), sp(19, -46, 0, bottom, height), sp(18, -44, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(-19, -46, 0, bottom, height), sp(18, -44, 125, bottom, height), sp(-18, -44, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(19, -46, 0, bottom, height), sp(46, -19, 0, bottom, height), sp(44, -18, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(19, -46, 0, bottom, height), sp(44, -18, 125, bottom, height), sp(18, -44, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(46, -19, 0, bottom, height), sp(46, 19, 0, bottom, height), sp(44, 18, 125, bottom, height)), 12, 19, 2),
    Path(Triangle(sp(46, -19, 0, bottom, height), sp(44, 18, 125, bottom, height), sp(44, -18, 125, bottom, height)), 12, 19, 2),
    // ShaftBay1
    Path(Triangle(sp(44, 18, 125, bottom, height), sp(18, 44, 125, bottom, height), sp(17, 42, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(44, 18, 125, bottom, height), sp(17, 42, 250, bottom, height), sp(42, 17, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(18, 44, 125, bottom, height), sp(-18, 44, 125, bottom, height), sp(-17, 42, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(18, 44, 125, bottom, height), sp(-17, 42, 250, bottom, height), sp(17, 42, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(-18, 44, 125, bottom, height), sp(-44, 18, 125, bottom, height), sp(-42, 17, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(-18, 44, 125, bottom, height), sp(-42, 17, 250, bottom, height), sp(-17, 42, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(-44, 18, 125, bottom, height), sp(-44, -18, 125, bottom, height), sp(-42, -17, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(-44, 18, 125, bottom, height), sp(-42, -17, 250, bottom, height), sp(-42, 17, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(-44, -18, 125, bottom, height), sp(-18, -44, 125, bottom, height), sp(-17, -42, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(-44, -18, 125, bottom, height), sp(-17, -42, 250, bottom, height), sp(-42, -17, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(-18, -44, 125, bottom, height), sp(18, -44, 125, bottom, height), sp(17, -42, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(-18, -44, 125, bottom, height), sp(17, -42, 250, bottom, height), sp(-17, -42, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(18, -44, 125, bottom, height), sp(44, -18, 125, bottom, height), sp(42, -17, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(18, -44, 125, bottom, height), sp(42, -17, 250, bottom, height), sp(17, -42, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(44, -18, 125, bottom, height), sp(44, 18, 125, bottom, height), sp(42, 17, 250, bottom, height)), 13, 20, 2),
    Path(Triangle(sp(44, -18, 125, bottom, height), sp(42, 17, 250, bottom, height), sp(42, -17, 250, bottom, height)), 13, 20, 2),
    // ShaftBay2
    Path(Triangle(sp(42, 17, 250, bottom, height), sp(17, 42, 250, bottom, height), sp(17, 40, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(42, 17, 250, bottom, height), sp(17, 40, 375, bottom, height), sp(40, 17, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(17, 42, 250, bottom, height), sp(-17, 42, 250, bottom, height), sp(-17, 40, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(17, 42, 250, bottom, height), sp(-17, 40, 375, bottom, height), sp(17, 40, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(-17, 42, 250, bottom, height), sp(-42, 17, 250, bottom, height), sp(-40, 17, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(-17, 42, 250, bottom, height), sp(-40, 17, 375, bottom, height), sp(-17, 40, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(-42, 17, 250, bottom, height), sp(-42, -17, 250, bottom, height), sp(-40, -17, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(-42, 17, 250, bottom, height), sp(-40, -17, 375, bottom, height), sp(-40, 17, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(-42, -17, 250, bottom, height), sp(-17, -42, 250, bottom, height), sp(-17, -40, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(-42, -17, 250, bottom, height), sp(-17, -40, 375, bottom, height), sp(-40, -17, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(-17, -42, 250, bottom, height), sp(17, -42, 250, bottom, height), sp(17, -40, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(-17, -42, 250, bottom, height), sp(17, -40, 375, bottom, height), sp(-17, -40, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(17, -42, 250, bottom, height), sp(42, -17, 250, bottom, height), sp(40, -17, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(17, -42, 250, bottom, height), sp(40, -17, 375, bottom, height), sp(17, -40, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(42, -17, 250, bottom, height), sp(42, 17, 250, bottom, height), sp(40, 17, 375, bottom, height)), 14, 21, 2),
    Path(Triangle(sp(42, -17, 250, bottom, height), sp(40, 17, 375, bottom, height), sp(40, -17, 375, bottom, height)), 14, 21, 2),
    // ShaftBay3
    Path(Triangle(sp(40, 17, 375, bottom, height), sp(17, 40, 375, bottom, height), sp(18, 43, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(40, 17, 375, bottom, height), sp(18, 43, 500, bottom, height), sp(43, 18, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(17, 40, 375, bottom, height), sp(-17, 40, 375, bottom, height), sp(-18, 43, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(17, 40, 375, bottom, height), sp(-18, 43, 500, bottom, height), sp(18, 43, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(-17, 40, 375, bottom, height), sp(-40, 17, 375, bottom, height), sp(-43, 18, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(-17, 40, 375, bottom, height), sp(-43, 18, 500, bottom, height), sp(-18, 43, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(-40, 17, 375, bottom, height), sp(-40, -17, 375, bottom, height), sp(-43, -18, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(-40, 17, 375, bottom, height), sp(-43, -18, 500, bottom, height), sp(-43, 18, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(-40, -17, 375, bottom, height), sp(-17, -40, 375, bottom, height), sp(-18, -43, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(-40, -17, 375, bottom, height), sp(-18, -43, 500, bottom, height), sp(-43, -18, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(-17, -40, 375, bottom, height), sp(17, -40, 375, bottom, height), sp(18, -43, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(-17, -40, 375, bottom, height), sp(18, -43, 500, bottom, height), sp(-18, -43, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(17, -40, 375, bottom, height), sp(40, -17, 375, bottom, height), sp(43, -18, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(17, -40, 375, bottom, height), sp(43, -18, 500, bottom, height), sp(18, -43, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(40, -17, 375, bottom, height), sp(40, 17, 375, bottom, height), sp(43, 18, 500, bottom, height)), 15, 22, 2),
    Path(Triangle(sp(40, -17, 375, bottom, height), sp(43, 18, 500, bottom, height), sp(43, -18, 500, bottom, height)), 15, 22, 2),
    // ShaftBay4
    Path(Triangle(sp(43, 18, 500, bottom, height), sp(18, 43, 500, bottom, height), sp(16, 38, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(43, 18, 500, bottom, height), sp(16, 38, 625, bottom, height), sp(38, 16, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(18, 43, 500, bottom, height), sp(-18, 43, 500, bottom, height), sp(-16, 38, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(18, 43, 500, bottom, height), sp(-16, 38, 625, bottom, height), sp(16, 38, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(-18, 43, 500, bottom, height), sp(-43, 18, 500, bottom, height), sp(-38, 16, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(-18, 43, 500, bottom, height), sp(-38, 16, 625, bottom, height), sp(-16, 38, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(-43, 18, 500, bottom, height), sp(-43, -18, 500, bottom, height), sp(-38, -16, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(-43, 18, 500, bottom, height), sp(-38, -16, 625, bottom, height), sp(-38, 16, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(-43, -18, 500, bottom, height), sp(-18, -43, 500, bottom, height), sp(-16, -38, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(-43, -18, 500, bottom, height), sp(-16, -38, 625, bottom, height), sp(-38, -16, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(-18, -43, 500, bottom, height), sp(18, -43, 500, bottom, height), sp(16, -38, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(-18, -43, 500, bottom, height), sp(16, -38, 625, bottom, height), sp(-16, -38, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(18, -43, 500, bottom, height), sp(43, -18, 500, bottom, height), sp(38, -16, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(18, -43, 500, bottom, height), sp(38, -16, 625, bottom, height), sp(16, -38, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(43, -18, 500, bottom, height), sp(43, 18, 500, bottom, height), sp(38, 16, 625, bottom, height)), 16, 23, 2),
    Path(Triangle(sp(43, -18, 500, bottom, height), sp(38, 16, 625, bottom, height), sp(38, -16, 625, bottom, height)), 16, 23, 2),
    // ShaftBay5
    Path(Triangle(sp(38, 16, 625, bottom, height), sp(16, 38, 625, bottom, height), sp(14, 34, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(38, 16, 625, bottom, height), sp(14, 34, 750, bottom, height), sp(34, 14, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(16, 38, 625, bottom, height), sp(-16, 38, 625, bottom, height), sp(-14, 34, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(16, 38, 625, bottom, height), sp(-14, 34, 750, bottom, height), sp(14, 34, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(-16, 38, 625, bottom, height), sp(-38, 16, 625, bottom, height), sp(-34, 14, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(-16, 38, 625, bottom, height), sp(-34, 14, 750, bottom, height), sp(-14, 34, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(-38, 16, 625, bottom, height), sp(-38, -16, 625, bottom, height), sp(-34, -14, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(-38, 16, 625, bottom, height), sp(-34, -14, 750, bottom, height), sp(-34, 14, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(-38, -16, 625, bottom, height), sp(-16, -38, 625, bottom, height), sp(-14, -34, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(-38, -16, 625, bottom, height), sp(-14, -34, 750, bottom, height), sp(-34, -14, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(-16, -38, 625, bottom, height), sp(16, -38, 625, bottom, height), sp(14, -34, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(-16, -38, 625, bottom, height), sp(14, -34, 750, bottom, height), sp(-14, -34, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(16, -38, 625, bottom, height), sp(38, -16, 625, bottom, height), sp(34, -14, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(16, -38, 625, bottom, height), sp(34, -14, 750, bottom, height), sp(14, -34, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(38, -16, 625, bottom, height), sp(38, 16, 625, bottom, height), sp(34, 14, 750, bottom, height)), 17, 24, 2),
    Path(Triangle(sp(38, -16, 625, bottom, height), sp(34, 14, 750, bottom, height), sp(34, -14, 750, bottom, height)), 17, 24, 2),
    // ShaftBay6
    Path(Triangle(sp(34, 14, 750, bottom, height), sp(14, 34, 750, bottom, height), sp(13, 32, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(34, 14, 750, bottom, height), sp(13, 32, 875, bottom, height), sp(32, 13, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(14, 34, 750, bottom, height), sp(-14, 34, 750, bottom, height), sp(-13, 32, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(14, 34, 750, bottom, height), sp(-13, 32, 875, bottom, height), sp(13, 32, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(-14, 34, 750, bottom, height), sp(-34, 14, 750, bottom, height), sp(-32, 13, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(-14, 34, 750, bottom, height), sp(-32, 13, 875, bottom, height), sp(-13, 32, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(-34, 14, 750, bottom, height), sp(-34, -14, 750, bottom, height), sp(-32, -13, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(-34, 14, 750, bottom, height), sp(-32, -13, 875, bottom, height), sp(-32, 13, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(-34, -14, 750, bottom, height), sp(-14, -34, 750, bottom, height), sp(-13, -32, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(-34, -14, 750, bottom, height), sp(-13, -32, 875, bottom, height), sp(-32, -13, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(-14, -34, 750, bottom, height), sp(14, -34, 750, bottom, height), sp(13, -32, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(-14, -34, 750, bottom, height), sp(13, -32, 875, bottom, height), sp(-13, -32, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(14, -34, 750, bottom, height), sp(34, -14, 750, bottom, height), sp(32, -13, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(14, -34, 750, bottom, height), sp(32, -13, 875, bottom, height), sp(13, -32, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(34, -14, 750, bottom, height), sp(34, 14, 750, bottom, height), sp(32, 13, 875, bottom, height)), 18, 25, 2),
    Path(Triangle(sp(34, -14, 750, bottom, height), sp(32, 13, 875, bottom, height), sp(32, -13, 875, bottom, height)), 18, 25, 2),
    // ShaftBay7
    Path(Triangle(sp(32, 13, 875, bottom, height), sp(13, 32, 875, bottom, height), sp(12, 30, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(32, 13, 875, bottom, height), sp(12, 30, 1000, bottom, height), sp(30, 12, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(13, 32, 875, bottom, height), sp(-13, 32, 875, bottom, height), sp(-12, 30, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(13, 32, 875, bottom, height), sp(-12, 30, 1000, bottom, height), sp(12, 30, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(-13, 32, 875, bottom, height), sp(-32, 13, 875, bottom, height), sp(-30, 12, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(-13, 32, 875, bottom, height), sp(-30, 12, 1000, bottom, height), sp(-12, 30, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(-32, 13, 875, bottom, height), sp(-32, -13, 875, bottom, height), sp(-30, -12, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(-32, 13, 875, bottom, height), sp(-30, -12, 1000, bottom, height), sp(-30, 12, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(-32, -13, 875, bottom, height), sp(-13, -32, 875, bottom, height), sp(-12, -30, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(-32, -13, 875, bottom, height), sp(-12, -30, 1000, bottom, height), sp(-30, -12, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(-13, -32, 875, bottom, height), sp(13, -32, 875, bottom, height), sp(12, -30, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(-13, -32, 875, bottom, height), sp(12, -30, 1000, bottom, height), sp(-12, -30, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(13, -32, 875, bottom, height), sp(32, -13, 875, bottom, height), sp(30, -12, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(13, -32, 875, bottom, height), sp(30, -12, 1000, bottom, height), sp(12, -30, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(32, -13, 875, bottom, height), sp(32, 13, 875, bottom, height), sp(30, 12, 1000, bottom, height)), 19, 26, 2),
    Path(Triangle(sp(32, -13, 875, bottom, height), sp(30, 12, 1000, bottom, height), sp(30, -12, 1000, bottom, height)), 19, 26, 2),
    // Windows
    Path(Triangle(sp(9, 45, 270, bottom, height), sp(-9, 45, 270, bottom, height), sp(-9, 43, 355, bottom, height)), 16, 24, 2),
    Path(Triangle(sp(9, 45, 270, bottom, height), sp(-9, 43, 355, bottom, height), sp(9, 43, 355, bottom, height)), 16, 24, 2),
    Path(Triangle(sp(38, 26, 520, bottom, height), sp(26, 38, 520, bottom, height), sp(24, 35, 605, bottom, height)), 16, 24, 2),
    Path(Triangle(sp(38, 26, 520, bottom, height), sp(24, 35, 605, bottom, height), sp(35, 24, 605, bottom, height)), 16, 24, 2),
    Path(Triangle(sp(37, -7, 770, bottom, height), sp(37, 7, 770, bottom, height), sp(35, 7, 855, bottom, height)), 16, 24, 2),
    Path(Triangle(sp(37, -7, 770, bottom, height), sp(35, 7, 855, bottom, height), sp(35, -7, 855, bottom, height)), 16, 24, 2),
    // Ladder
    Path(Triangle(sp(-14, -50, 0, bottom, height), sp(-11, -50, 0, bottom, height), sp(-10, -48, 125, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-14, -50, 0, bottom, height), sp(-10, -48, 125, bottom, height), sp(-14, -48, 125, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(11, -50, 0, bottom, height), sp(14, -50, 0, bottom, height), sp(14, -48, 125, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(11, -50, 0, bottom, height), sp(14, -48, 125, bottom, height), sp(10, -48, 125, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -49, 50, bottom, height), sp(10, -49, 50, bottom, height), sp(10, -49, 72, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -49, 50, bottom, height), sp(10, -49, 72, bottom, height), sp(-10, -49, 72, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-14, -48, 125, bottom, height), sp(-10, -48, 125, bottom, height), sp(-10, -46, 250, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-14, -48, 125, bottom, height), sp(-10, -46, 250, bottom, height), sp(-13, -46, 250, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(10, -48, 125, bottom, height), sp(14, -48, 125, bottom, height), sp(13, -46, 250, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(10, -48, 125, bottom, height), sp(13, -46, 250, bottom, height), sp(10, -46, 250, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -47, 175, bottom, height), sp(10, -47, 175, bottom, height), sp(10, -47, 198, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -47, 175, bottom, height), sp(10, -47, 198, bottom, height), sp(-10, -47, 198, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-13, -46, 250, bottom, height), sp(-10, -46, 250, bottom, height), sp(-10, -44, 375, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-13, -46, 250, bottom, height), sp(-10, -44, 375, bottom, height), sp(-13, -44, 375, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(10, -46, 250, bottom, height), sp(13, -46, 250, bottom, height), sp(13, -44, 375, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(10, -46, 250, bottom, height), sp(13, -44, 375, bottom, height), sp(10, -44, 375, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -45, 300, bottom, height), sp(10, -45, 300, bottom, height), sp(10, -45, 322, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -45, 300, bottom, height), sp(10, -45, 322, bottom, height), sp(-10, -45, 322, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-13, -44, 375, bottom, height), sp(-10, -44, 375, bottom, height), sp(-10, -47, 500, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-13, -44, 375, bottom, height), sp(-10, -47, 500, bottom, height), sp(-14, -47, 500, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(10, -44, 375, bottom, height), sp(13, -44, 375, bottom, height), sp(14, -47, 500, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(10, -44, 375, bottom, height), sp(14, -47, 500, bottom, height), sp(10, -47, 500, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -45, 425, bottom, height), sp(10, -45, 425, bottom, height), sp(10, -46, 448, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -45, 425, bottom, height), sp(10, -46, 448, bottom, height), sp(-10, -46, 448, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-14, -47, 500, bottom, height), sp(-10, -47, 500, bottom, height), sp(-9, -42, 625, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-14, -47, 500, bottom, height), sp(-9, -42, 625, bottom, height), sp(-12, -42, 625, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(10, -47, 500, bottom, height), sp(14, -47, 500, bottom, height), sp(12, -42, 625, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(10, -47, 500, bottom, height), sp(12, -42, 625, bottom, height), sp(9, -42, 625, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -45, 550, bottom, height), sp(10, -45, 550, bottom, height), sp(9, -44, 572, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -45, 550, bottom, height), sp(9, -44, 572, bottom, height), sp(-9, -44, 572, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-12, -42, 625, bottom, height), sp(-9, -42, 625, bottom, height), sp(-8, -38, 750, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-12, -42, 625, bottom, height), sp(-8, -38, 750, bottom, height), sp(-11, -38, 750, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(9, -42, 625, bottom, height), sp(12, -42, 625, bottom, height), sp(11, -38, 750, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(9, -42, 625, bottom, height), sp(11, -38, 750, bottom, height), sp(8, -38, 750, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-9, -40, 675, bottom, height), sp(9, -40, 675, bottom, height), sp(8, -40, 698, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-9, -40, 675, bottom, height), sp(8, -40, 698, bottom, height), sp(-8, -40, 698, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-11, -38, 750, bottom, height), sp(-8, -38, 750, bottom, height), sp(-7, -36, 875, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-11, -38, 750, bottom, height), sp(-7, -36, 875, bottom, height), sp(-10, -36, 875, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(8, -38, 750, bottom, height), sp(11, -38, 750, bottom, height), sp(10, -36, 875, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(8, -38, 750, bottom, height), sp(10, -36, 875, bottom, height), sp(7, -36, 875, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-8, -37, 800, bottom, height), sp(8, -37, 800, bottom, height), sp(8, -37, 822, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-8, -37, 800, bottom, height), sp(8, -37, 822, bottom, height), sp(-8, -37, 822, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -36, 875, bottom, height), sp(-7, -36, 875, bottom, height), sp(-7, -34, 1000, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-10, -36, 875, bottom, height), sp(-7, -34, 1000, bottom, height), sp(-9, -34, 1000, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(7, -36, 875, bottom, height), sp(10, -36, 875, bottom, height), sp(9, -34, 1000, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(7, -36, 875, bottom, height), sp(9, -34, 1000, bottom, height), sp(7, -34, 1000, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-7, -35, 925, bottom, height), sp(7, -35, 925, bottom, height), sp(7, -35, 948, bottom, height)), 15, 25, 2),
    Path(Triangle(sp(-7, -35, 925, bottom, height), sp(7, -35, 948, bottom, height), sp(-7, -35, 948, bottom, height)), 15, 25, 2),
  ]
}

fn crown(top: Int) -> List(Path) {
  [
    // Soffit
    Path(Triangle(Point3(30, top, 12), Point3(12, top, 30), Point3(29, top - 16, 70)), 20, 28, 2),
    Path(Triangle(Point3(30, top, 12), Point3(29, top - 16, 70), Point3(70, top - 16, 29)), 20, 28, 2),
    Path(Triangle(Point3(12, top, 30), Point3(-12, top, 30), Point3(-29, top - 16, 70)), 20, 28, 2),
    Path(Triangle(Point3(12, top, 30), Point3(-29, top - 16, 70), Point3(29, top - 16, 70)), 20, 28, 2),
    Path(Triangle(Point3(-12, top, 30), Point3(-30, top, 12), Point3(-70, top - 16, 29)), 20, 28, 2),
    Path(Triangle(Point3(-12, top, 30), Point3(-70, top - 16, 29), Point3(-29, top - 16, 70)), 20, 28, 2),
    Path(Triangle(Point3(-30, top, 12), Point3(-30, top, -12), Point3(-70, top - 16, -29)), 20, 28, 2),
    Path(Triangle(Point3(-30, top, 12), Point3(-70, top - 16, -29), Point3(-70, top - 16, 29)), 20, 28, 2),
    Path(Triangle(Point3(-30, top, -12), Point3(-12, top, -30), Point3(-29, top - 16, -70)), 20, 28, 2),
    Path(Triangle(Point3(-30, top, -12), Point3(-29, top - 16, -70), Point3(-70, top - 16, -29)), 20, 28, 2),
    Path(Triangle(Point3(-12, top, -30), Point3(12, top, -30), Point3(29, top - 16, -70)), 20, 28, 2),
    Path(Triangle(Point3(-12, top, -30), Point3(29, top - 16, -70), Point3(-29, top - 16, -70)), 20, 28, 2),
    Path(Triangle(Point3(12, top, -30), Point3(30, top, -12), Point3(70, top - 16, -29)), 20, 28, 2),
    Path(Triangle(Point3(12, top, -30), Point3(70, top - 16, -29), Point3(29, top - 16, -70)), 20, 28, 2),
    Path(Triangle(Point3(30, top, -12), Point3(30, top, 12), Point3(70, top - 16, 29)), 20, 28, 2),
    Path(Triangle(Point3(30, top, -12), Point3(70, top - 16, 29), Point3(70, top - 16, -29)), 20, 28, 2),
    // Deck
    Path(Triangle(Point3(24, top - 16, 10), Point3(10, top - 16, 24), Point3(29, top - 16, 70)), 20, 28, 2),
    Path(Triangle(Point3(24, top - 16, 10), Point3(29, top - 16, 70), Point3(70, top - 16, 29)), 20, 28, 2),
    Path(Triangle(Point3(10, top - 16, 24), Point3(-10, top - 16, 24), Point3(-29, top - 16, 70)), 20, 28, 2),
    Path(Triangle(Point3(10, top - 16, 24), Point3(-29, top - 16, 70), Point3(29, top - 16, 70)), 20, 28, 2),
    Path(Triangle(Point3(-10, top - 16, 24), Point3(-24, top - 16, 10), Point3(-70, top - 16, 29)), 20, 28, 2),
    Path(Triangle(Point3(-10, top - 16, 24), Point3(-70, top - 16, 29), Point3(-29, top - 16, 70)), 20, 28, 2),
    Path(Triangle(Point3(-24, top - 16, 10), Point3(-24, top - 16, -10), Point3(-70, top - 16, -29)), 20, 28, 2),
    Path(Triangle(Point3(-24, top - 16, 10), Point3(-70, top - 16, -29), Point3(-70, top - 16, 29)), 20, 28, 2),
    Path(Triangle(Point3(-24, top - 16, -10), Point3(-10, top - 16, -24), Point3(-29, top - 16, -70)), 20, 28, 2),
    Path(Triangle(Point3(-24, top - 16, -10), Point3(-29, top - 16, -70), Point3(-70, top - 16, -29)), 20, 28, 2),
    Path(Triangle(Point3(-10, top - 16, -24), Point3(10, top - 16, -24), Point3(29, top - 16, -70)), 20, 28, 2),
    Path(Triangle(Point3(-10, top - 16, -24), Point3(29, top - 16, -70), Point3(-29, top - 16, -70)), 20, 28, 2),
    Path(Triangle(Point3(10, top - 16, -24), Point3(24, top - 16, -10), Point3(70, top - 16, -29)), 20, 28, 2),
    Path(Triangle(Point3(10, top - 16, -24), Point3(70, top - 16, -29), Point3(29, top - 16, -70)), 20, 28, 2),
    Path(Triangle(Point3(24, top - 16, -10), Point3(24, top - 16, 10), Point3(70, top - 16, 29)), 20, 28, 2),
    Path(Triangle(Point3(24, top - 16, -10), Point3(70, top - 16, 29), Point3(70, top - 16, -29)), 20, 28, 2),
    // Fascia
    Path(Triangle(Point3(70, top - 16, 29), Point3(29, top - 16, 70), Point3(29, top - 6, 70)), 21, 28, 2),
    Path(Triangle(Point3(70, top - 16, 29), Point3(29, top - 6, 70), Point3(70, top - 6, 29)), 21, 28, 2),
    Path(Triangle(Point3(29, top - 16, 70), Point3(-29, top - 16, 70), Point3(-29, top - 6, 70)), 21, 28, 2),
    Path(Triangle(Point3(29, top - 16, 70), Point3(-29, top - 6, 70), Point3(29, top - 6, 70)), 21, 28, 2),
    Path(Triangle(Point3(-29, top - 16, 70), Point3(-70, top - 16, 29), Point3(-70, top - 6, 29)), 21, 28, 2),
    Path(Triangle(Point3(-29, top - 16, 70), Point3(-70, top - 6, 29), Point3(-29, top - 6, 70)), 21, 28, 2),
    Path(Triangle(Point3(-70, top - 16, 29), Point3(-70, top - 16, -29), Point3(-70, top - 6, -29)), 21, 28, 2),
    Path(Triangle(Point3(-70, top - 16, 29), Point3(-70, top - 6, -29), Point3(-70, top - 6, 29)), 21, 28, 2),
    Path(Triangle(Point3(-70, top - 16, -29), Point3(-29, top - 16, -70), Point3(-29, top - 6, -70)), 21, 28, 2),
    Path(Triangle(Point3(-70, top - 16, -29), Point3(-29, top - 6, -70), Point3(-70, top - 6, -29)), 21, 28, 2),
    Path(Triangle(Point3(-29, top - 16, -70), Point3(29, top - 16, -70), Point3(29, top - 6, -70)), 21, 28, 2),
    Path(Triangle(Point3(-29, top - 16, -70), Point3(29, top - 6, -70), Point3(-29, top - 6, -70)), 21, 28, 2),
    Path(Triangle(Point3(29, top - 16, -70), Point3(70, top - 16, -29), Point3(70, top - 6, -29)), 21, 28, 2),
    Path(Triangle(Point3(29, top - 16, -70), Point3(70, top - 6, -29), Point3(29, top - 6, -70)), 21, 28, 2),
    Path(Triangle(Point3(70, top - 16, -29), Point3(70, top - 16, 29), Point3(70, top - 6, 29)), 21, 28, 2),
    Path(Triangle(Point3(70, top - 16, -29), Point3(70, top - 6, 29), Point3(70, top - 6, -29)), 21, 28, 2),
    // RailMid
    Path(Triangle(Point3(61, top - 32, 25), Point3(25, top - 32, 61), Point3(28, top - 32, 68)), 22, 30, 2),
    Path(Triangle(Point3(61, top - 32, 25), Point3(28, top - 32, 68), Point3(68, top - 32, 28)), 22, 30, 2),
    Path(Triangle(Point3(25, top - 32, 61), Point3(-25, top - 32, 61), Point3(-28, top - 32, 68)), 22, 30, 2),
    Path(Triangle(Point3(25, top - 32, 61), Point3(-28, top - 32, 68), Point3(28, top - 32, 68)), 22, 30, 2),
    Path(Triangle(Point3(-25, top - 32, 61), Point3(-61, top - 32, 25), Point3(-68, top - 32, 28)), 22, 30, 2),
    Path(Triangle(Point3(-25, top - 32, 61), Point3(-68, top - 32, 28), Point3(-28, top - 32, 68)), 22, 30, 2),
    Path(Triangle(Point3(-61, top - 32, 25), Point3(-61, top - 32, -25), Point3(-68, top - 32, -28)), 22, 30, 2),
    Path(Triangle(Point3(-61, top - 32, 25), Point3(-68, top - 32, -28), Point3(-68, top - 32, 28)), 22, 30, 2),
    Path(Triangle(Point3(-61, top - 32, -25), Point3(-25, top - 32, -61), Point3(-28, top - 32, -68)), 22, 30, 2),
    Path(Triangle(Point3(-61, top - 32, -25), Point3(-28, top - 32, -68), Point3(-68, top - 32, -28)), 22, 30, 2),
    Path(Triangle(Point3(-25, top - 32, -61), Point3(25, top - 32, -61), Point3(28, top - 32, -68)), 22, 30, 2),
    Path(Triangle(Point3(-25, top - 32, -61), Point3(28, top - 32, -68), Point3(-28, top - 32, -68)), 22, 30, 2),
    Path(Triangle(Point3(25, top - 32, -61), Point3(61, top - 32, -25), Point3(68, top - 32, -28)), 22, 30, 2),
    Path(Triangle(Point3(25, top - 32, -61), Point3(68, top - 32, -28), Point3(28, top - 32, -68)), 22, 30, 2),
    Path(Triangle(Point3(61, top - 32, -25), Point3(61, top - 32, 25), Point3(68, top - 32, 28)), 22, 30, 2),
    Path(Triangle(Point3(61, top - 32, -25), Point3(68, top - 32, 28), Point3(68, top - 32, -28)), 22, 30, 2),
    // RailTop
    Path(Triangle(Point3(61, top - 44, 25), Point3(25, top - 44, 61), Point3(28, top - 44, 68)), 23, 31, 2),
    Path(Triangle(Point3(61, top - 44, 25), Point3(28, top - 44, 68), Point3(68, top - 44, 28)), 23, 31, 2),
    Path(Triangle(Point3(25, top - 44, 61), Point3(-25, top - 44, 61), Point3(-28, top - 44, 68)), 23, 31, 2),
    Path(Triangle(Point3(25, top - 44, 61), Point3(-28, top - 44, 68), Point3(28, top - 44, 68)), 23, 31, 2),
    Path(Triangle(Point3(-25, top - 44, 61), Point3(-61, top - 44, 25), Point3(-68, top - 44, 28)), 23, 31, 2),
    Path(Triangle(Point3(-25, top - 44, 61), Point3(-68, top - 44, 28), Point3(-28, top - 44, 68)), 23, 31, 2),
    Path(Triangle(Point3(-61, top - 44, 25), Point3(-61, top - 44, -25), Point3(-68, top - 44, -28)), 23, 31, 2),
    Path(Triangle(Point3(-61, top - 44, 25), Point3(-68, top - 44, -28), Point3(-68, top - 44, 28)), 23, 31, 2),
    Path(Triangle(Point3(-61, top - 44, -25), Point3(-25, top - 44, -61), Point3(-28, top - 44, -68)), 23, 31, 2),
    Path(Triangle(Point3(-61, top - 44, -25), Point3(-28, top - 44, -68), Point3(-68, top - 44, -28)), 23, 31, 2),
    Path(Triangle(Point3(-25, top - 44, -61), Point3(25, top - 44, -61), Point3(28, top - 44, -68)), 23, 31, 2),
    Path(Triangle(Point3(-25, top - 44, -61), Point3(28, top - 44, -68), Point3(-28, top - 44, -68)), 23, 31, 2),
    Path(Triangle(Point3(25, top - 44, -61), Point3(61, top - 44, -25), Point3(68, top - 44, -28)), 23, 31, 2),
    Path(Triangle(Point3(25, top - 44, -61), Point3(68, top - 44, -28), Point3(28, top - 44, -68)), 23, 31, 2),
    Path(Triangle(Point3(61, top - 44, -25), Point3(61, top - 44, 25), Point3(68, top - 44, 28)), 23, 31, 2),
    Path(Triangle(Point3(61, top - 44, -25), Point3(68, top - 44, 28), Point3(68, top - 44, -28)), 23, 31, 2),
    // Post0
    Path(Box(Point3(65, top - 31, 27), Point3(4, 30, 4)), 22, 30, 2),
    // Post1
    Path(Box(Point3(27, top - 31, 65), Point3(4, 30, 4)), 22, 30, 2),
    // Post2
    Path(Box(Point3(-27, top - 31, 65), Point3(4, 30, 4)), 22, 30, 2),
    // Post3
    Path(Box(Point3(-65, top - 31, 27), Point3(4, 30, 4)), 22, 30, 2),
    // Post4
    Path(Box(Point3(-65, top - 31, -27), Point3(4, 30, 4)), 22, 30, 2),
    // Post5
    Path(Box(Point3(-27, top - 31, -65), Point3(4, 30, 4)), 22, 30, 2),
    // Post6
    Path(Box(Point3(27, top - 31, -65), Point3(4, 30, 4)), 22, 30, 2),
    // Post7
    Path(Box(Point3(65, top - 31, -27), Point3(4, 30, 4)), 22, 30, 2),
    // WatchRoom
    Path(Triangle(Point3(24, top - 16, 10), Point3(10, top - 16, 24), Point3(9, top - 52, 22)), 24, 31, 2),
    Path(Triangle(Point3(24, top - 16, 10), Point3(9, top - 52, 22), Point3(22, top - 52, 9)), 24, 31, 2),
    Path(Triangle(Point3(10, top - 16, 24), Point3(-10, top - 16, 24), Point3(-9, top - 52, 22)), 24, 31, 2),
    Path(Triangle(Point3(10, top - 16, 24), Point3(-9, top - 52, 22), Point3(9, top - 52, 22)), 24, 31, 2),
    Path(Triangle(Point3(-10, top - 16, 24), Point3(-24, top - 16, 10), Point3(-22, top - 52, 9)), 24, 31, 2),
    Path(Triangle(Point3(-10, top - 16, 24), Point3(-22, top - 52, 9), Point3(-9, top - 52, 22)), 24, 31, 2),
    Path(Triangle(Point3(-24, top - 16, 10), Point3(-24, top - 16, -10), Point3(-22, top - 52, -9)), 24, 31, 2),
    Path(Triangle(Point3(-24, top - 16, 10), Point3(-22, top - 52, -9), Point3(-22, top - 52, 9)), 24, 31, 2),
    Path(Triangle(Point3(-24, top - 16, -10), Point3(-10, top - 16, -24), Point3(-9, top - 52, -22)), 24, 31, 2),
    Path(Triangle(Point3(-24, top - 16, -10), Point3(-9, top - 52, -22), Point3(-22, top - 52, -9)), 24, 31, 2),
    Path(Triangle(Point3(-10, top - 16, -24), Point3(10, top - 16, -24), Point3(9, top - 52, -22)), 24, 31, 2),
    Path(Triangle(Point3(-10, top - 16, -24), Point3(9, top - 52, -22), Point3(-9, top - 52, -22)), 24, 31, 2),
    Path(Triangle(Point3(10, top - 16, -24), Point3(24, top - 16, -10), Point3(22, top - 52, -9)), 24, 31, 2),
    Path(Triangle(Point3(10, top - 16, -24), Point3(22, top - 52, -9), Point3(9, top - 52, -22)), 24, 31, 2),
    Path(Triangle(Point3(24, top - 16, -10), Point3(24, top - 16, 10), Point3(22, top - 52, 9)), 24, 31, 2),
    Path(Triangle(Point3(24, top - 16, -10), Point3(22, top - 52, 9), Point3(22, top - 52, -9)), 24, 31, 2),
    // WatchWindow
    Path(Box(Point3(0, top - 34, 28), Point3(10, 16, 6)), 25, 32, 2),
    // LanternLower
    Path(Triangle(Point3(22, top - 52, 9), Point3(9, top - 52, 22), Point3(8, top - 82, 20)), 26, 33, 2),
    Path(Triangle(Point3(22, top - 52, 9), Point3(8, top - 82, 20), Point3(20, top - 82, 8)), 26, 33, 2),
    Path(Triangle(Point3(9, top - 52, 22), Point3(-9, top - 52, 22), Point3(-8, top - 82, 20)), 26, 33, 2),
    Path(Triangle(Point3(9, top - 52, 22), Point3(-8, top - 82, 20), Point3(8, top - 82, 20)), 26, 33, 2),
    Path(Triangle(Point3(-9, top - 52, 22), Point3(-22, top - 52, 9), Point3(-20, top - 82, 8)), 26, 33, 2),
    Path(Triangle(Point3(-9, top - 52, 22), Point3(-20, top - 82, 8), Point3(-8, top - 82, 20)), 26, 33, 2),
    Path(Triangle(Point3(-22, top - 52, 9), Point3(-22, top - 52, -9), Point3(-20, top - 82, -8)), 26, 33, 2),
    Path(Triangle(Point3(-22, top - 52, 9), Point3(-20, top - 82, -8), Point3(-20, top - 82, 8)), 26, 33, 2),
    Path(Triangle(Point3(-22, top - 52, -9), Point3(-9, top - 52, -22), Point3(-8, top - 82, -20)), 26, 33, 2),
    Path(Triangle(Point3(-22, top - 52, -9), Point3(-8, top - 82, -20), Point3(-20, top - 82, -8)), 26, 33, 2),
    Path(Triangle(Point3(-9, top - 52, -22), Point3(9, top - 52, -22), Point3(8, top - 82, -20)), 26, 33, 2),
    Path(Triangle(Point3(-9, top - 52, -22), Point3(8, top - 82, -20), Point3(-8, top - 82, -20)), 26, 33, 2),
    Path(Triangle(Point3(9, top - 52, -22), Point3(22, top - 52, -9), Point3(20, top - 82, -8)), 26, 33, 2),
    Path(Triangle(Point3(9, top - 52, -22), Point3(20, top - 82, -8), Point3(8, top - 82, -20)), 26, 33, 2),
    Path(Triangle(Point3(22, top - 52, -9), Point3(22, top - 52, 9), Point3(20, top - 82, 8)), 26, 33, 2),
    Path(Triangle(Point3(22, top - 52, -9), Point3(20, top - 82, 8), Point3(20, top - 82, -8)), 26, 33, 2),
    // LanternUpper
    Path(Triangle(Point3(20, top - 82, 8), Point3(8, top - 82, 20), Point3(8, top - 112, 19)), 27, 34, 2),
    Path(Triangle(Point3(20, top - 82, 8), Point3(8, top - 112, 19), Point3(19, top - 112, 8)), 27, 34, 2),
    Path(Triangle(Point3(8, top - 82, 20), Point3(-8, top - 82, 20), Point3(-8, top - 112, 19)), 27, 34, 2),
    Path(Triangle(Point3(8, top - 82, 20), Point3(-8, top - 112, 19), Point3(8, top - 112, 19)), 27, 34, 2),
    Path(Triangle(Point3(-8, top - 82, 20), Point3(-20, top - 82, 8), Point3(-19, top - 112, 8)), 27, 34, 2),
    Path(Triangle(Point3(-8, top - 82, 20), Point3(-19, top - 112, 8), Point3(-8, top - 112, 19)), 27, 34, 2),
    Path(Triangle(Point3(-20, top - 82, 8), Point3(-20, top - 82, -8), Point3(-19, top - 112, -8)), 27, 34, 2),
    Path(Triangle(Point3(-20, top - 82, 8), Point3(-19, top - 112, -8), Point3(-19, top - 112, 8)), 27, 34, 2),
    Path(Triangle(Point3(-20, top - 82, -8), Point3(-8, top - 82, -20), Point3(-8, top - 112, -19)), 27, 34, 2),
    Path(Triangle(Point3(-20, top - 82, -8), Point3(-8, top - 112, -19), Point3(-19, top - 112, -8)), 27, 34, 2),
    Path(Triangle(Point3(-8, top - 82, -20), Point3(8, top - 82, -20), Point3(8, top - 112, -19)), 27, 34, 2),
    Path(Triangle(Point3(-8, top - 82, -20), Point3(8, top - 112, -19), Point3(-8, top - 112, -19)), 27, 34, 2),
    Path(Triangle(Point3(8, top - 82, -20), Point3(20, top - 82, -8), Point3(19, top - 112, -8)), 27, 34, 2),
    Path(Triangle(Point3(8, top - 82, -20), Point3(19, top - 112, -8), Point3(8, top - 112, -19)), 27, 34, 2),
    Path(Triangle(Point3(20, top - 82, -8), Point3(20, top - 82, 8), Point3(19, top - 112, 8)), 27, 34, 2),
    Path(Triangle(Point3(20, top - 82, -8), Point3(19, top - 112, 8), Point3(19, top - 112, -8)), 27, 34, 2),
    // LensRing
    Path(Triangle(Point3(12, top - 82, 5), Point3(5, top - 82, 12), Point3(6, top - 82, 15)), 28, 34, 2),
    Path(Triangle(Point3(12, top - 82, 5), Point3(6, top - 82, 15), Point3(15, top - 82, 6)), 28, 34, 2),
    Path(Triangle(Point3(5, top - 82, 12), Point3(-5, top - 82, 12), Point3(-6, top - 82, 15)), 28, 34, 2),
    Path(Triangle(Point3(5, top - 82, 12), Point3(-6, top - 82, 15), Point3(6, top - 82, 15)), 28, 34, 2),
    Path(Triangle(Point3(-5, top - 82, 12), Point3(-12, top - 82, 5), Point3(-15, top - 82, 6)), 28, 34, 2),
    Path(Triangle(Point3(-5, top - 82, 12), Point3(-15, top - 82, 6), Point3(-6, top - 82, 15)), 28, 34, 2),
    Path(Triangle(Point3(-12, top - 82, 5), Point3(-12, top - 82, -5), Point3(-15, top - 82, -6)), 28, 34, 2),
    Path(Triangle(Point3(-12, top - 82, 5), Point3(-15, top - 82, -6), Point3(-15, top - 82, 6)), 28, 34, 2),
    Path(Triangle(Point3(-12, top - 82, -5), Point3(-5, top - 82, -12), Point3(-6, top - 82, -15)), 28, 34, 2),
    Path(Triangle(Point3(-12, top - 82, -5), Point3(-6, top - 82, -15), Point3(-15, top - 82, -6)), 28, 34, 2),
    Path(Triangle(Point3(-5, top - 82, -12), Point3(5, top - 82, -12), Point3(6, top - 82, -15)), 28, 34, 2),
    Path(Triangle(Point3(-5, top - 82, -12), Point3(6, top - 82, -15), Point3(-6, top - 82, -15)), 28, 34, 2),
    Path(Triangle(Point3(5, top - 82, -12), Point3(12, top - 82, -5), Point3(15, top - 82, -6)), 28, 34, 2),
    Path(Triangle(Point3(5, top - 82, -12), Point3(15, top - 82, -6), Point3(6, top - 82, -15)), 28, 34, 2),
    Path(Triangle(Point3(12, top - 82, -5), Point3(12, top - 82, 5), Point3(15, top - 82, 6)), 28, 34, 2),
    Path(Triangle(Point3(12, top - 82, -5), Point3(15, top - 82, 6), Point3(15, top - 82, -6)), 28, 34, 2),
    // Lamp
    Path(Sphere(Point3(0, top - 82, 0), 11, 16), 28, 34, 2),
    // LampCore
    Path(Sphere(Point3(0, top - 82, 0), 4, 6), 29, 34, 2),
    // Dome
    Path(Triangle(Point3(19, top - 112, 8), Point3(8, top - 112, 19), Point3(11, top - 112, 28)), 29, 35, 2),
    Path(Triangle(Point3(19, top - 112, 8), Point3(11, top - 112, 28), Point3(28, top - 112, 11)), 29, 35, 2),
    Path(Triangle(Point3(8, top - 112, 19), Point3(-8, top - 112, 19), Point3(-11, top - 112, 28)), 29, 35, 2),
    Path(Triangle(Point3(8, top - 112, 19), Point3(-11, top - 112, 28), Point3(11, top - 112, 28)), 29, 35, 2),
    Path(Triangle(Point3(-8, top - 112, 19), Point3(-19, top - 112, 8), Point3(-28, top - 112, 11)), 29, 35, 2),
    Path(Triangle(Point3(-8, top - 112, 19), Point3(-28, top - 112, 11), Point3(-11, top - 112, 28)), 29, 35, 2),
    Path(Triangle(Point3(-19, top - 112, 8), Point3(-19, top - 112, -8), Point3(-28, top - 112, -11)), 29, 35, 2),
    Path(Triangle(Point3(-19, top - 112, 8), Point3(-28, top - 112, -11), Point3(-28, top - 112, 11)), 29, 35, 2),
    Path(Triangle(Point3(-19, top - 112, -8), Point3(-8, top - 112, -19), Point3(-11, top - 112, -28)), 29, 35, 2),
    Path(Triangle(Point3(-19, top - 112, -8), Point3(-11, top - 112, -28), Point3(-28, top - 112, -11)), 29, 35, 2),
    Path(Triangle(Point3(-8, top - 112, -19), Point3(8, top - 112, -19), Point3(11, top - 112, -28)), 29, 35, 2),
    Path(Triangle(Point3(-8, top - 112, -19), Point3(11, top - 112, -28), Point3(-11, top - 112, -28)), 29, 35, 2),
    Path(Triangle(Point3(8, top - 112, -19), Point3(19, top - 112, -8), Point3(28, top - 112, -11)), 29, 35, 2),
    Path(Triangle(Point3(8, top - 112, -19), Point3(28, top - 112, -11), Point3(11, top - 112, -28)), 29, 35, 2),
    Path(Triangle(Point3(19, top - 112, -8), Point3(19, top - 112, 8), Point3(28, top - 112, 11)), 29, 35, 2),
    Path(Triangle(Point3(19, top - 112, -8), Point3(28, top - 112, 11), Point3(28, top - 112, -11)), 29, 35, 2),
    Path(Triangle(Point3(28, top - 112, 11), Point3(11, top - 112, 28), Point3(12, top - 124, 30)), 29, 35, 2),
    Path(Triangle(Point3(28, top - 112, 11), Point3(12, top - 124, 30), Point3(30, top - 124, 12)), 29, 35, 2),
    Path(Triangle(Point3(11, top - 112, 28), Point3(-11, top - 112, 28), Point3(-12, top - 124, 30)), 29, 35, 2),
    Path(Triangle(Point3(11, top - 112, 28), Point3(-12, top - 124, 30), Point3(12, top - 124, 30)), 29, 35, 2),
    Path(Triangle(Point3(-11, top - 112, 28), Point3(-28, top - 112, 11), Point3(-30, top - 124, 12)), 29, 35, 2),
    Path(Triangle(Point3(-11, top - 112, 28), Point3(-30, top - 124, 12), Point3(-12, top - 124, 30)), 29, 35, 2),
    Path(Triangle(Point3(-28, top - 112, 11), Point3(-28, top - 112, -11), Point3(-30, top - 124, -12)), 29, 35, 2),
    Path(Triangle(Point3(-28, top - 112, 11), Point3(-30, top - 124, -12), Point3(-30, top - 124, 12)), 29, 35, 2),
    Path(Triangle(Point3(-28, top - 112, -11), Point3(-11, top - 112, -28), Point3(-12, top - 124, -30)), 29, 35, 2),
    Path(Triangle(Point3(-28, top - 112, -11), Point3(-12, top - 124, -30), Point3(-30, top - 124, -12)), 29, 35, 2),
    Path(Triangle(Point3(-11, top - 112, -28), Point3(11, top - 112, -28), Point3(12, top - 124, -30)), 29, 35, 2),
    Path(Triangle(Point3(-11, top - 112, -28), Point3(12, top - 124, -30), Point3(-12, top - 124, -30)), 29, 35, 2),
    Path(Triangle(Point3(11, top - 112, -28), Point3(28, top - 112, -11), Point3(30, top - 124, -12)), 29, 35, 2),
    Path(Triangle(Point3(11, top - 112, -28), Point3(30, top - 124, -12), Point3(12, top - 124, -30)), 29, 35, 2),
    Path(Triangle(Point3(28, top - 112, -11), Point3(28, top - 112, 11), Point3(30, top - 124, 12)), 29, 35, 2),
    Path(Triangle(Point3(28, top - 112, -11), Point3(30, top - 124, 12), Point3(30, top - 124, -12)), 29, 35, 2),
    Path(Triangle(Point3(30, top - 124, 12), Point3(12, top - 124, 30), Point3(5, top - 142, 11)), 29, 35, 2),
    Path(Triangle(Point3(30, top - 124, 12), Point3(5, top - 142, 11), Point3(11, top - 142, 5)), 29, 35, 2),
    Path(Triangle(Point3(12, top - 124, 30), Point3(-12, top - 124, 30), Point3(-5, top - 142, 11)), 29, 35, 2),
    Path(Triangle(Point3(12, top - 124, 30), Point3(-5, top - 142, 11), Point3(5, top - 142, 11)), 29, 35, 2),
    Path(Triangle(Point3(-12, top - 124, 30), Point3(-30, top - 124, 12), Point3(-11, top - 142, 5)), 29, 35, 2),
    Path(Triangle(Point3(-12, top - 124, 30), Point3(-11, top - 142, 5), Point3(-5, top - 142, 11)), 29, 35, 2),
    Path(Triangle(Point3(-30, top - 124, 12), Point3(-30, top - 124, -12), Point3(-11, top - 142, -5)), 29, 35, 2),
    Path(Triangle(Point3(-30, top - 124, 12), Point3(-11, top - 142, -5), Point3(-11, top - 142, 5)), 29, 35, 2),
    Path(Triangle(Point3(-30, top - 124, -12), Point3(-12, top - 124, -30), Point3(-5, top - 142, -11)), 29, 35, 2),
    Path(Triangle(Point3(-30, top - 124, -12), Point3(-5, top - 142, -11), Point3(-11, top - 142, -5)), 29, 35, 2),
    Path(Triangle(Point3(-12, top - 124, -30), Point3(12, top - 124, -30), Point3(5, top - 142, -11)), 29, 35, 2),
    Path(Triangle(Point3(-12, top - 124, -30), Point3(5, top - 142, -11), Point3(-5, top - 142, -11)), 29, 35, 2),
    Path(Triangle(Point3(12, top - 124, -30), Point3(30, top - 124, -12), Point3(11, top - 142, -5)), 29, 35, 2),
    Path(Triangle(Point3(12, top - 124, -30), Point3(11, top - 142, -5), Point3(5, top - 142, -11)), 29, 35, 2),
    Path(Triangle(Point3(30, top - 124, -12), Point3(30, top - 124, 12), Point3(11, top - 142, 5)), 29, 35, 2),
    Path(Triangle(Point3(30, top - 124, -12), Point3(11, top - 142, 5), Point3(11, top - 142, -5)), 29, 35, 2),
    Path(Triangle(Point3(11, top - 142, 5), Point3(5, top - 142, 11), Point3(2, top - 154, 4)), 29, 35, 2),
    Path(Triangle(Point3(11, top - 142, 5), Point3(2, top - 154, 4), Point3(4, top - 154, 2)), 29, 35, 2),
    Path(Triangle(Point3(5, top - 142, 11), Point3(-5, top - 142, 11), Point3(-2, top - 154, 4)), 29, 35, 2),
    Path(Triangle(Point3(5, top - 142, 11), Point3(-2, top - 154, 4), Point3(2, top - 154, 4)), 29, 35, 2),
    Path(Triangle(Point3(-5, top - 142, 11), Point3(-11, top - 142, 5), Point3(-4, top - 154, 2)), 29, 35, 2),
    Path(Triangle(Point3(-5, top - 142, 11), Point3(-4, top - 154, 2), Point3(-2, top - 154, 4)), 29, 35, 2),
    Path(Triangle(Point3(-11, top - 142, 5), Point3(-11, top - 142, -5), Point3(-4, top - 154, -2)), 29, 35, 2),
    Path(Triangle(Point3(-11, top - 142, 5), Point3(-4, top - 154, -2), Point3(-4, top - 154, 2)), 29, 35, 2),
    Path(Triangle(Point3(-11, top - 142, -5), Point3(-5, top - 142, -11), Point3(-2, top - 154, -4)), 29, 35, 2),
    Path(Triangle(Point3(-11, top - 142, -5), Point3(-2, top - 154, -4), Point3(-4, top - 154, -2)), 29, 35, 2),
    Path(Triangle(Point3(-5, top - 142, -11), Point3(5, top - 142, -11), Point3(2, top - 154, -4)), 29, 35, 2),
    Path(Triangle(Point3(-5, top - 142, -11), Point3(2, top - 154, -4), Point3(-2, top - 154, -4)), 29, 35, 2),
    Path(Triangle(Point3(5, top - 142, -11), Point3(11, top - 142, -5), Point3(4, top - 154, -2)), 29, 35, 2),
    Path(Triangle(Point3(5, top - 142, -11), Point3(4, top - 154, -2), Point3(2, top - 154, -4)), 29, 35, 2),
    Path(Triangle(Point3(11, top - 142, -5), Point3(11, top - 142, 5), Point3(4, top - 154, 2)), 29, 35, 2),
    Path(Triangle(Point3(11, top - 142, -5), Point3(4, top - 154, 2), Point3(4, top - 154, -2)), 29, 35, 2),
    Path(Triangle(Point3(4, top - 154, 2), Point3(2, top - 154, 4), Point3(0, top - 162, 0)), 29, 35, 2),
    Path(Triangle(Point3(2, top - 154, 4), Point3(-2, top - 154, 4), Point3(0, top - 162, 0)), 29, 35, 2),
    Path(Triangle(Point3(-2, top - 154, 4), Point3(-4, top - 154, 2), Point3(0, top - 162, 0)), 29, 35, 2),
    Path(Triangle(Point3(-4, top - 154, 2), Point3(-4, top - 154, -2), Point3(0, top - 162, 0)), 29, 35, 2),
    Path(Triangle(Point3(-4, top - 154, -2), Point3(-2, top - 154, -4), Point3(0, top - 162, 0)), 29, 35, 2),
    Path(Triangle(Point3(-2, top - 154, -4), Point3(2, top - 154, -4), Point3(0, top - 162, 0)), 29, 35, 2),
    Path(Triangle(Point3(2, top - 154, -4), Point3(4, top - 154, -2), Point3(0, top - 162, 0)), 29, 35, 2),
    Path(Triangle(Point3(4, top - 154, -2), Point3(4, top - 154, 2), Point3(0, top - 162, 0)), 29, 35, 2),
    // FinialBall
    Path(Sphere(Point3(0, top - 167, 0), 5, 8), 31, 35, 2),
    // FinialRod
    Path(Box(Point3(0, top - 179, 0), Point3(3, 14, 3)), 31, 35, 2),
    // FinialTip
    Path(Sphere(Point3(0, top - 189, 0), 3, 6), 32, 35, 2),
    // RayPosX
    Path(Box(Point3(96, top - 82, 0), Point3(140, 2, 2)), 32, 35, 2),
    // RayNegX
    Path(Box(Point3(-96, top - 82, 0), Point3(140, 2, 2)), 32, 35, 2),
    // RayPosZ
    Path(Box(Point3(0, top - 82, 96), Point3(2, 2, 140)), 32, 35, 2),
    // RayNegZ
    Path(Box(Point3(0, top - 82, -96), Point3(2, 2, 140)), 32, 35, 2),
    // RayDiagonals
    Path(Triangle(Point3(20, top - 82, 20), Point3(112, top - 82, 112), Point3(109, top - 82, 115)), 32, 35, 2),
    Path(Triangle(Point3(-20, top - 82, 20), Point3(-112, top - 82, 112), Point3(-115, top - 82, 109)), 32, 35, 2),
    Path(Triangle(Point3(-20, top - 82, -20), Point3(-112, top - 82, -112), Point3(-109, top - 82, -115)), 32, 35, 2),
    Path(Triangle(Point3(20, top - 82, -20), Point3(112, top - 82, -112), Point3(115, top - 82, -109)), 32, 35, 2),
  ]
}
",
  ),
]
