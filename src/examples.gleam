//// The drawings that a browser with no saved library starts with: each one's
//// name and source. fan is first, so that is the drawing a new library opens.
//// The first four are lines on the sheet. sphere, box, beacon, and outpost are wireframes.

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
    Path(Paint(Triangle(Point3(138, 252, 2), Point3(198, 246, 17), Point3(178, 252, 46)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(138, 252, 2), Point3(178, 252, 46), Point3(153, 248, 35)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(138, 252, 2), Point3(198, 246, 17), Point3(174, 206, 20)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(198, 246, 17), Point3(178, 252, 46), Point3(174, 206, 20)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(178, 252, 46), Point3(153, 248, 35), Point3(174, 206, 20)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(153, 248, 35), Point3(138, 252, 2), Point3(174, 206, 20)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(102, 250, 106), Point3(146, 244, 118), Point3(131, 250, 142)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(102, 250, 106), Point3(131, 250, 142), Point3(113, 246, 133)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(102, 250, 106), Point3(146, 244, 118), Point3(120, 220, 129)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(146, 244, 118), Point3(131, 250, 142), Point3(120, 220, 129)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(131, 250, 142), Point3(113, 246, 133), Point3(120, 220, 129)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(113, 246, 133), Point3(102, 250, 106), Point3(120, 220, 129)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(96, 251, 142), Point3(128, 245, 152), Point3(117, 251, 170)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(96, 251, 142), Point3(117, 251, 170), Point3(104, 247, 163)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(96, 251, 142), Point3(128, 245, 152), Point3(115, 229, 154)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(128, 245, 152), Point3(117, 251, 170), Point3(115, 229, 154)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(117, 251, 170), Point3(104, 247, 163), Point3(115, 229, 154)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(104, 247, 163), Point3(96, 251, 142), Point3(115, 229, 154)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-178, 251, 68), Point3(-122, 245, 80), Point3(-141, 251, 104)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-178, 251, 68), Point3(-141, 251, 104), Point3(-164, 247, 95)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-178, 251, 68), Point3(-122, 245, 80), Point3(-145, 211, 89)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-122, 245, 80), Point3(-141, 251, 104), Point3(-145, 211, 89)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-141, 251, 104), Point3(-164, 247, 95), Point3(-145, 211, 89)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-164, 247, 95), Point3(-178, 251, 68), Point3(-145, 211, 89)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-198, 249, -44), Point3(-158, 243, -28), Point3(-172, 249, 4)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-198, 249, -44), Point3(-172, 249, 4), Point3(-188, 245, -8)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-198, 249, -44), Point3(-158, 243, -28), Point3(-184, 221, -18)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-158, 243, -28), Point3(-172, 249, 4), Point3(-184, 221, -18)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-172, 249, 4), Point3(-188, 245, -8), Point3(-184, 221, -18)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-188, 245, -8), Point3(-198, 249, -44), Point3(-184, 221, -18)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-126, 250, -152), Point3(-74, 244, -141), Point3(-92, 250, -120)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-126, 250, -152), Point3(-92, 250, -120), Point3(-113, 246, -128)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-126, 250, -152), Point3(-74, 244, -141), Point3(-96, 214, -141)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-74, 244, -141), Point3(-92, 250, -120), Point3(-96, 214, -141)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-92, 250, -120), Point3(-113, 246, -128), Point3(-96, 214, -141)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(-113, 246, -128), Point3(-126, 250, -152), Point3(-96, 214, -141)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(10, 252, -182), Point3(46, 246, -168), Point3(34, 252, -142)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(10, 252, -182), Point3(34, 252, -142), Point3(19, 248, -152)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(10, 252, -182), Point3(46, 246, -168), Point3(25, 228, -158)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(46, 246, -168), Point3(34, 252, -142), Point3(25, 228, -158)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(34, 252, -142), Point3(19, 248, -152), Point3(25, 228, -158)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(19, 248, -152), Point3(10, 252, -182), Point3(25, 228, -158)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(124, 248, -118), Point3(188, 242, -106), Point3(166, 248, -82)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(124, 248, -118), Point3(166, 248, -82), Point3(140, 244, -91)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(124, 248, -118), Point3(188, 242, -106), Point3(163, 204, -98)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(188, 242, -106), Point3(166, 248, -82), Point3(163, 204, -98)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(166, 248, -82), Point3(140, 244, -91), Point3(163, 204, -98)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(140, 244, -91), Point3(124, 248, -118), Point3(163, 204, -98)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(178, 253, -24), Point3(206, 247, -16), Point3(196, 253, 0)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(178, 253, -24), Point3(196, 253, 0), Point3(185, 249, -6)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(178, 253, -24), Point3(206, 247, -16), Point3(190, 233, -9)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(206, 247, -16), Point3(196, 253, 0), Point3(190, 233, -9)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(196, 253, 0), Point3(185, 249, -6), Point3(190, 233, -9)), 130, 48, 12, 22), 0, 8, 2),
    Path(Paint(Triangle(Point3(185, 249, -6), Point3(178, 253, -24), Point3(190, 233, -9)), 130, 48, 12, 22), 0, 8, 2),
    // Foundation
    Path(Paint(Box(Point3(0, 239, 0), Point3(300, 22, 210)), 176, 72, 18, 42), 0, 8, 3),
    // Pedestal
    Path(Paint(Box(Point3(0, 208, 0), Point3(220, 40, 160)), 190, 82, 22, 48), 3, 10, 3),
    // Base
    Path(Paint(Box(Point3(0, 167, 0), Point3(170, 42, 130)), 204, 96, 26, 52), 5, 12, 3),
    // Cap
    Path(Paint(Box(Point3(0, 139, 0), Point3(140, 14, 108)), 220, 112, 34, 58), 7, 14, 3),
    // OilHouse
    Path(Paint(Box(Point3(-146, 206, -42), Point3(76, 44, 56)), 160, 62, 18, 40), 6, 13, 2),
    // OilHouseWindow
    Path(Paint(Box(Point3(-148, 208, -8), Point3(16, 16, 12)), 255, 210, 140, 160), 9, 14, 2),
    // OilHouseRoof
    Path(Paint(Triangle(Point3(-184, 184, -70), Point3(-108, 184, -70), Point3(-108, 162, -42)), 130, 50, 14, 32), 8, 14, 2),
    Path(Paint(Triangle(Point3(-184, 184, -70), Point3(-108, 162, -42), Point3(-184, 162, -42)), 130, 50, 14, 32), 8, 14, 2),
    Path(Paint(Triangle(Point3(-184, 184, -14), Point3(-108, 184, -14), Point3(-108, 162, -42)), 130, 50, 14, 32), 8, 14, 2),
    Path(Paint(Triangle(Point3(-184, 184, -14), Point3(-108, 162, -42), Point3(-184, 162, -42)), 130, 50, 14, 32), 8, 14, 2),
    Path(Paint(Triangle(Point3(-184, 184, -70), Point3(-184, 184, -14), Point3(-184, 162, -42)), 130, 50, 14, 32), 8, 14, 2),
    Path(Paint(Triangle(Point3(-108, 184, -70), Point3(-108, 184, -14), Point3(-108, 162, -42)), 130, 50, 14, 32), 8, 14, 2),
  ]
}

fn entrance() -> List(Path) {
  [
    // Step1
    Path(Paint(Box(Point3(0, 192, 91), Point3(52, 12, 36)), 176, 78, 20, 40), 6, 12, 2),
    // Step2
    Path(Paint(Box(Point3(0, 207, 124), Point3(72, 18, 40)), 176, 78, 20, 40), 7, 13, 2),
    // Step3
    Path(Paint(Box(Point3(0, 226, 160), Point3(92, 20, 42)), 176, 78, 20, 40), 8, 14, 2),
    // Door
    Path(Paint(Box(Point3(0, 177, 69), Point3(26, 18, 8)), 64, 22, 6, 12), 9, 16, 2),
    // JambLeft
    Path(Paint(Box(Point3(-22, 177, 70), Point3(6, 18, 10)), 230, 140, 58, 70), 9, 16, 2),
    // JambRight
    Path(Paint(Box(Point3(22, 177, 70), Point3(6, 18, 10)), 230, 140, 58, 70), 9, 16, 2),
    // Arch
    Path(Paint(Triangle(Point3(-16, 168, 74), Point3(-14, 160, 74), Point3(-18, 158, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-16, 168, 74), Point3(-18, 158, 74), Point3(-21, 168, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-21, 168, 67), Point3(-18, 158, 67), Point3(-18, 158, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-21, 168, 67), Point3(-18, 158, 74), Point3(-21, 168, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-14, 160, 74), Point3(-8, 154, 74), Point3(-11, 150, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-14, 160, 74), Point3(-11, 150, 74), Point3(-18, 158, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-18, 158, 67), Point3(-11, 150, 67), Point3(-11, 150, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-18, 158, 67), Point3(-11, 150, 74), Point3(-18, 158, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-8, 154, 74), Point3(0, 152, 74), Point3(0, 147, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-8, 154, 74), Point3(0, 147, 74), Point3(-11, 150, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-11, 150, 67), Point3(0, 147, 67), Point3(0, 147, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(-11, 150, 67), Point3(0, 147, 74), Point3(-11, 150, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(0, 152, 74), Point3(8, 154, 74), Point3(10, 150, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(0, 152, 74), Point3(10, 150, 74), Point3(0, 147, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(0, 147, 67), Point3(10, 150, 67), Point3(10, 150, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(0, 147, 67), Point3(10, 150, 74), Point3(0, 147, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(8, 154, 74), Point3(14, 160, 74), Point3(18, 158, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(8, 154, 74), Point3(18, 158, 74), Point3(10, 150, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(10, 150, 67), Point3(18, 158, 67), Point3(18, 158, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(10, 150, 67), Point3(18, 158, 74), Point3(10, 150, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(14, 160, 74), Point3(16, 168, 74), Point3(21, 168, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(14, 160, 74), Point3(21, 168, 74), Point3(18, 158, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(18, 158, 67), Point3(21, 168, 67), Point3(21, 168, 74)), 236, 154, 64, 76), 11, 17, 2),
    Path(Paint(Triangle(Point3(18, 158, 67), Point3(21, 168, 74), Point3(18, 158, 74)), 236, 154, 64, 76), 11, 17, 2),
  ]
}

fn finials() -> List(Path) {
  [
    // FinialPedestal0
    Path(Paint(Box(Point3(62, 126, 46), Point3(14, 12, 14)), 196, 92, 26, 54), 8, 15, 2),
    // Finial0
    Path(Paint(Sphere(Point3(62, 110, 46), 10, 8), 255, 186, 72, 140), 10, 17, 2),
    // FinialPedestal1
    Path(Paint(Box(Point3(62, 126, -46), Point3(14, 12, 14)), 196, 92, 26, 54), 8, 15, 2),
    // Finial1
    Path(Paint(Sphere(Point3(62, 110, -46), 10, 8), 255, 186, 72, 140), 10, 17, 2),
    // FinialPedestal2
    Path(Paint(Box(Point3(-62, 126, 46), Point3(14, 12, 14)), 196, 92, 26, 54), 8, 15, 2),
    // Finial2
    Path(Paint(Sphere(Point3(-62, 110, 46), 10, 8), 255, 186, 72, 140), 10, 17, 2),
    // FinialPedestal3
    Path(Paint(Box(Point3(-62, 126, -46), Point3(14, 12, 14)), 196, 92, 26, 54), 8, 15, 2),
    // Finial3
    Path(Paint(Sphere(Point3(-62, 110, -46), 10, 8), 255, 186, 72, 140), 10, 17, 2),
  ]
}

fn shaft(bottom: Int, height: Int) -> List(Path) {
  [
    // ShaftBay0
    Path(Paint(Triangle(sp(46, 19, 0, bottom, height), sp(19, 46, 0, bottom, height), sp(18, 44, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(46, 19, 0, bottom, height), sp(18, 44, 125, bottom, height), sp(44, 18, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(19, 46, 0, bottom, height), sp(-19, 46, 0, bottom, height), sp(-18, 44, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(19, 46, 0, bottom, height), sp(-18, 44, 125, bottom, height), sp(18, 44, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(-19, 46, 0, bottom, height), sp(-46, 19, 0, bottom, height), sp(-44, 18, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(-19, 46, 0, bottom, height), sp(-44, 18, 125, bottom, height), sp(-18, 44, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(-46, 19, 0, bottom, height), sp(-46, -19, 0, bottom, height), sp(-44, -18, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(-46, 19, 0, bottom, height), sp(-44, -18, 125, bottom, height), sp(-44, 18, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(-46, -19, 0, bottom, height), sp(-19, -46, 0, bottom, height), sp(-18, -44, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(-46, -19, 0, bottom, height), sp(-18, -44, 125, bottom, height), sp(-44, -18, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(-19, -46, 0, bottom, height), sp(19, -46, 0, bottom, height), sp(18, -44, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(-19, -46, 0, bottom, height), sp(18, -44, 125, bottom, height), sp(-18, -44, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(19, -46, 0, bottom, height), sp(46, -19, 0, bottom, height), sp(44, -18, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(19, -46, 0, bottom, height), sp(44, -18, 125, bottom, height), sp(18, -44, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(46, -19, 0, bottom, height), sp(46, 19, 0, bottom, height), sp(44, 18, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    Path(Paint(Triangle(sp(46, -19, 0, bottom, height), sp(44, 18, 125, bottom, height), sp(44, -18, 125, bottom, height)), 255, 131, 0, 78), 12, 19, 2),
    // ShaftBay1
    Path(Paint(Triangle(sp(44, 18, 125, bottom, height), sp(18, 44, 125, bottom, height), sp(17, 42, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(44, 18, 125, bottom, height), sp(17, 42, 250, bottom, height), sp(42, 17, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(18, 44, 125, bottom, height), sp(-18, 44, 125, bottom, height), sp(-17, 42, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(18, 44, 125, bottom, height), sp(-17, 42, 250, bottom, height), sp(17, 42, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(-18, 44, 125, bottom, height), sp(-44, 18, 125, bottom, height), sp(-42, 17, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(-18, 44, 125, bottom, height), sp(-42, 17, 250, bottom, height), sp(-17, 42, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(-44, 18, 125, bottom, height), sp(-44, -18, 125, bottom, height), sp(-42, -17, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(-44, 18, 125, bottom, height), sp(-42, -17, 250, bottom, height), sp(-42, 17, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(-44, -18, 125, bottom, height), sp(-18, -44, 125, bottom, height), sp(-17, -42, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(-44, -18, 125, bottom, height), sp(-17, -42, 250, bottom, height), sp(-42, -17, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(-18, -44, 125, bottom, height), sp(18, -44, 125, bottom, height), sp(17, -42, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(-18, -44, 125, bottom, height), sp(17, -42, 250, bottom, height), sp(-17, -42, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(18, -44, 125, bottom, height), sp(44, -18, 125, bottom, height), sp(42, -17, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(18, -44, 125, bottom, height), sp(42, -17, 250, bottom, height), sp(17, -42, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(44, -18, 125, bottom, height), sp(44, 18, 125, bottom, height), sp(42, 17, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    Path(Paint(Triangle(sp(44, -18, 125, bottom, height), sp(42, 17, 250, bottom, height), sp(42, -17, 250, bottom, height)), 255, 131, 0, 78), 13, 20, 2),
    // ShaftBay2
    Path(Paint(Triangle(sp(42, 17, 250, bottom, height), sp(17, 42, 250, bottom, height), sp(17, 40, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(42, 17, 250, bottom, height), sp(17, 40, 375, bottom, height), sp(40, 17, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(17, 42, 250, bottom, height), sp(-17, 42, 250, bottom, height), sp(-17, 40, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(17, 42, 250, bottom, height), sp(-17, 40, 375, bottom, height), sp(17, 40, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(-17, 42, 250, bottom, height), sp(-42, 17, 250, bottom, height), sp(-40, 17, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(-17, 42, 250, bottom, height), sp(-40, 17, 375, bottom, height), sp(-17, 40, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(-42, 17, 250, bottom, height), sp(-42, -17, 250, bottom, height), sp(-40, -17, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(-42, 17, 250, bottom, height), sp(-40, -17, 375, bottom, height), sp(-40, 17, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(-42, -17, 250, bottom, height), sp(-17, -42, 250, bottom, height), sp(-17, -40, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(-42, -17, 250, bottom, height), sp(-17, -40, 375, bottom, height), sp(-40, -17, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(-17, -42, 250, bottom, height), sp(17, -42, 250, bottom, height), sp(17, -40, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(-17, -42, 250, bottom, height), sp(17, -40, 375, bottom, height), sp(-17, -40, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(17, -42, 250, bottom, height), sp(42, -17, 250, bottom, height), sp(40, -17, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(17, -42, 250, bottom, height), sp(40, -17, 375, bottom, height), sp(17, -40, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(42, -17, 250, bottom, height), sp(42, 17, 250, bottom, height), sp(40, 17, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    Path(Paint(Triangle(sp(42, -17, 250, bottom, height), sp(40, 17, 375, bottom, height), sp(40, -17, 375, bottom, height)), 255, 131, 0, 78), 14, 21, 2),
    // ShaftBay3
    Path(Paint(Triangle(sp(40, 17, 375, bottom, height), sp(17, 40, 375, bottom, height), sp(18, 43, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(40, 17, 375, bottom, height), sp(18, 43, 500, bottom, height), sp(43, 18, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(17, 40, 375, bottom, height), sp(-17, 40, 375, bottom, height), sp(-18, 43, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(17, 40, 375, bottom, height), sp(-18, 43, 500, bottom, height), sp(18, 43, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(-17, 40, 375, bottom, height), sp(-40, 17, 375, bottom, height), sp(-43, 18, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(-17, 40, 375, bottom, height), sp(-43, 18, 500, bottom, height), sp(-18, 43, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(-40, 17, 375, bottom, height), sp(-40, -17, 375, bottom, height), sp(-43, -18, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(-40, 17, 375, bottom, height), sp(-43, -18, 500, bottom, height), sp(-43, 18, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(-40, -17, 375, bottom, height), sp(-17, -40, 375, bottom, height), sp(-18, -43, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(-40, -17, 375, bottom, height), sp(-18, -43, 500, bottom, height), sp(-43, -18, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(-17, -40, 375, bottom, height), sp(17, -40, 375, bottom, height), sp(18, -43, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(-17, -40, 375, bottom, height), sp(18, -43, 500, bottom, height), sp(-18, -43, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(17, -40, 375, bottom, height), sp(40, -17, 375, bottom, height), sp(43, -18, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(17, -40, 375, bottom, height), sp(43, -18, 500, bottom, height), sp(18, -43, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(40, -17, 375, bottom, height), sp(40, 17, 375, bottom, height), sp(43, 18, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    Path(Paint(Triangle(sp(40, -17, 375, bottom, height), sp(43, 18, 500, bottom, height), sp(43, -18, 500, bottom, height)), 255, 131, 0, 78), 15, 22, 2),
    // ShaftBay4
    Path(Paint(Triangle(sp(43, 18, 500, bottom, height), sp(18, 43, 500, bottom, height), sp(16, 38, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(43, 18, 500, bottom, height), sp(16, 38, 625, bottom, height), sp(38, 16, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(18, 43, 500, bottom, height), sp(-18, 43, 500, bottom, height), sp(-16, 38, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(18, 43, 500, bottom, height), sp(-16, 38, 625, bottom, height), sp(16, 38, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(-18, 43, 500, bottom, height), sp(-43, 18, 500, bottom, height), sp(-38, 16, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(-18, 43, 500, bottom, height), sp(-38, 16, 625, bottom, height), sp(-16, 38, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(-43, 18, 500, bottom, height), sp(-43, -18, 500, bottom, height), sp(-38, -16, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(-43, 18, 500, bottom, height), sp(-38, -16, 625, bottom, height), sp(-38, 16, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(-43, -18, 500, bottom, height), sp(-18, -43, 500, bottom, height), sp(-16, -38, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(-43, -18, 500, bottom, height), sp(-16, -38, 625, bottom, height), sp(-38, -16, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(-18, -43, 500, bottom, height), sp(18, -43, 500, bottom, height), sp(16, -38, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(-18, -43, 500, bottom, height), sp(16, -38, 625, bottom, height), sp(-16, -38, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(18, -43, 500, bottom, height), sp(43, -18, 500, bottom, height), sp(38, -16, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(18, -43, 500, bottom, height), sp(38, -16, 625, bottom, height), sp(16, -38, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(43, -18, 500, bottom, height), sp(43, 18, 500, bottom, height), sp(38, 16, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    Path(Paint(Triangle(sp(43, -18, 500, bottom, height), sp(38, 16, 625, bottom, height), sp(38, -16, 625, bottom, height)), 255, 131, 0, 78), 16, 23, 2),
    // ShaftBay5
    Path(Paint(Triangle(sp(38, 16, 625, bottom, height), sp(16, 38, 625, bottom, height), sp(14, 34, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(38, 16, 625, bottom, height), sp(14, 34, 750, bottom, height), sp(34, 14, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(16, 38, 625, bottom, height), sp(-16, 38, 625, bottom, height), sp(-14, 34, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(16, 38, 625, bottom, height), sp(-14, 34, 750, bottom, height), sp(14, 34, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(-16, 38, 625, bottom, height), sp(-38, 16, 625, bottom, height), sp(-34, 14, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(-16, 38, 625, bottom, height), sp(-34, 14, 750, bottom, height), sp(-14, 34, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(-38, 16, 625, bottom, height), sp(-38, -16, 625, bottom, height), sp(-34, -14, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(-38, 16, 625, bottom, height), sp(-34, -14, 750, bottom, height), sp(-34, 14, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(-38, -16, 625, bottom, height), sp(-16, -38, 625, bottom, height), sp(-14, -34, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(-38, -16, 625, bottom, height), sp(-14, -34, 750, bottom, height), sp(-34, -14, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(-16, -38, 625, bottom, height), sp(16, -38, 625, bottom, height), sp(14, -34, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(-16, -38, 625, bottom, height), sp(14, -34, 750, bottom, height), sp(-14, -34, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(16, -38, 625, bottom, height), sp(38, -16, 625, bottom, height), sp(34, -14, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(16, -38, 625, bottom, height), sp(34, -14, 750, bottom, height), sp(14, -34, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(38, -16, 625, bottom, height), sp(38, 16, 625, bottom, height), sp(34, 14, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    Path(Paint(Triangle(sp(38, -16, 625, bottom, height), sp(34, 14, 750, bottom, height), sp(34, -14, 750, bottom, height)), 255, 131, 0, 78), 17, 24, 2),
    // ShaftBay6
    Path(Paint(Triangle(sp(34, 14, 750, bottom, height), sp(14, 34, 750, bottom, height), sp(13, 32, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(34, 14, 750, bottom, height), sp(13, 32, 875, bottom, height), sp(32, 13, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(14, 34, 750, bottom, height), sp(-14, 34, 750, bottom, height), sp(-13, 32, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(14, 34, 750, bottom, height), sp(-13, 32, 875, bottom, height), sp(13, 32, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(-14, 34, 750, bottom, height), sp(-34, 14, 750, bottom, height), sp(-32, 13, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(-14, 34, 750, bottom, height), sp(-32, 13, 875, bottom, height), sp(-13, 32, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(-34, 14, 750, bottom, height), sp(-34, -14, 750, bottom, height), sp(-32, -13, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(-34, 14, 750, bottom, height), sp(-32, -13, 875, bottom, height), sp(-32, 13, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(-34, -14, 750, bottom, height), sp(-14, -34, 750, bottom, height), sp(-13, -32, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(-34, -14, 750, bottom, height), sp(-13, -32, 875, bottom, height), sp(-32, -13, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(-14, -34, 750, bottom, height), sp(14, -34, 750, bottom, height), sp(13, -32, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(-14, -34, 750, bottom, height), sp(13, -32, 875, bottom, height), sp(-13, -32, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(14, -34, 750, bottom, height), sp(34, -14, 750, bottom, height), sp(32, -13, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(14, -34, 750, bottom, height), sp(32, -13, 875, bottom, height), sp(13, -32, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(34, -14, 750, bottom, height), sp(34, 14, 750, bottom, height), sp(32, 13, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    Path(Paint(Triangle(sp(34, -14, 750, bottom, height), sp(32, 13, 875, bottom, height), sp(32, -13, 875, bottom, height)), 255, 131, 0, 78), 18, 25, 2),
    // ShaftBay7
    Path(Paint(Triangle(sp(32, 13, 875, bottom, height), sp(13, 32, 875, bottom, height), sp(12, 30, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(32, 13, 875, bottom, height), sp(12, 30, 1000, bottom, height), sp(30, 12, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(13, 32, 875, bottom, height), sp(-13, 32, 875, bottom, height), sp(-12, 30, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(13, 32, 875, bottom, height), sp(-12, 30, 1000, bottom, height), sp(12, 30, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(-13, 32, 875, bottom, height), sp(-32, 13, 875, bottom, height), sp(-30, 12, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(-13, 32, 875, bottom, height), sp(-30, 12, 1000, bottom, height), sp(-12, 30, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(-32, 13, 875, bottom, height), sp(-32, -13, 875, bottom, height), sp(-30, -12, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(-32, 13, 875, bottom, height), sp(-30, -12, 1000, bottom, height), sp(-30, 12, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(-32, -13, 875, bottom, height), sp(-13, -32, 875, bottom, height), sp(-12, -30, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(-32, -13, 875, bottom, height), sp(-12, -30, 1000, bottom, height), sp(-30, -12, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(-13, -32, 875, bottom, height), sp(13, -32, 875, bottom, height), sp(12, -30, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(-13, -32, 875, bottom, height), sp(12, -30, 1000, bottom, height), sp(-12, -30, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(13, -32, 875, bottom, height), sp(32, -13, 875, bottom, height), sp(30, -12, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(13, -32, 875, bottom, height), sp(30, -12, 1000, bottom, height), sp(12, -30, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(32, -13, 875, bottom, height), sp(32, 13, 875, bottom, height), sp(30, 12, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    Path(Paint(Triangle(sp(32, -13, 875, bottom, height), sp(30, 12, 1000, bottom, height), sp(30, -12, 1000, bottom, height)), 255, 131, 0, 78), 19, 26, 2),
    // Windows
    Path(Paint(Triangle(sp(9, 45, 270, bottom, height), sp(-9, 45, 270, bottom, height), sp(-9, 43, 355, bottom, height)), 255, 214, 146, 180), 16, 24, 2),
    Path(Paint(Triangle(sp(9, 45, 270, bottom, height), sp(-9, 43, 355, bottom, height), sp(9, 43, 355, bottom, height)), 255, 214, 146, 180), 16, 24, 2),
    Path(Paint(Triangle(sp(38, 26, 520, bottom, height), sp(26, 38, 520, bottom, height), sp(24, 35, 605, bottom, height)), 255, 214, 146, 180), 16, 24, 2),
    Path(Paint(Triangle(sp(38, 26, 520, bottom, height), sp(24, 35, 605, bottom, height), sp(35, 24, 605, bottom, height)), 255, 214, 146, 180), 16, 24, 2),
    Path(Paint(Triangle(sp(37, -7, 770, bottom, height), sp(37, 7, 770, bottom, height), sp(35, 7, 855, bottom, height)), 255, 214, 146, 180), 16, 24, 2),
    Path(Paint(Triangle(sp(37, -7, 770, bottom, height), sp(35, 7, 855, bottom, height), sp(35, -7, 855, bottom, height)), 255, 214, 146, 180), 16, 24, 2),
    // Ladder
    Path(Paint(Triangle(sp(-14, -50, 0, bottom, height), sp(-11, -50, 0, bottom, height), sp(-10, -48, 125, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-14, -50, 0, bottom, height), sp(-10, -48, 125, bottom, height), sp(-14, -48, 125, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(11, -50, 0, bottom, height), sp(14, -50, 0, bottom, height), sp(14, -48, 125, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(11, -50, 0, bottom, height), sp(14, -48, 125, bottom, height), sp(10, -48, 125, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -49, 50, bottom, height), sp(10, -49, 50, bottom, height), sp(10, -49, 72, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -49, 50, bottom, height), sp(10, -49, 72, bottom, height), sp(-10, -49, 72, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-14, -48, 125, bottom, height), sp(-10, -48, 125, bottom, height), sp(-10, -46, 250, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-14, -48, 125, bottom, height), sp(-10, -46, 250, bottom, height), sp(-13, -46, 250, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(10, -48, 125, bottom, height), sp(14, -48, 125, bottom, height), sp(13, -46, 250, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(10, -48, 125, bottom, height), sp(13, -46, 250, bottom, height), sp(10, -46, 250, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -47, 175, bottom, height), sp(10, -47, 175, bottom, height), sp(10, -47, 198, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -47, 175, bottom, height), sp(10, -47, 198, bottom, height), sp(-10, -47, 198, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-13, -46, 250, bottom, height), sp(-10, -46, 250, bottom, height), sp(-10, -44, 375, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-13, -46, 250, bottom, height), sp(-10, -44, 375, bottom, height), sp(-13, -44, 375, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(10, -46, 250, bottom, height), sp(13, -46, 250, bottom, height), sp(13, -44, 375, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(10, -46, 250, bottom, height), sp(13, -44, 375, bottom, height), sp(10, -44, 375, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -45, 300, bottom, height), sp(10, -45, 300, bottom, height), sp(10, -45, 322, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -45, 300, bottom, height), sp(10, -45, 322, bottom, height), sp(-10, -45, 322, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-13, -44, 375, bottom, height), sp(-10, -44, 375, bottom, height), sp(-10, -47, 500, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-13, -44, 375, bottom, height), sp(-10, -47, 500, bottom, height), sp(-14, -47, 500, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(10, -44, 375, bottom, height), sp(13, -44, 375, bottom, height), sp(14, -47, 500, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(10, -44, 375, bottom, height), sp(14, -47, 500, bottom, height), sp(10, -47, 500, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -45, 425, bottom, height), sp(10, -45, 425, bottom, height), sp(10, -46, 448, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -45, 425, bottom, height), sp(10, -46, 448, bottom, height), sp(-10, -46, 448, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-14, -47, 500, bottom, height), sp(-10, -47, 500, bottom, height), sp(-9, -42, 625, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-14, -47, 500, bottom, height), sp(-9, -42, 625, bottom, height), sp(-12, -42, 625, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(10, -47, 500, bottom, height), sp(14, -47, 500, bottom, height), sp(12, -42, 625, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(10, -47, 500, bottom, height), sp(12, -42, 625, bottom, height), sp(9, -42, 625, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -45, 550, bottom, height), sp(10, -45, 550, bottom, height), sp(9, -44, 572, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -45, 550, bottom, height), sp(9, -44, 572, bottom, height), sp(-9, -44, 572, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-12, -42, 625, bottom, height), sp(-9, -42, 625, bottom, height), sp(-8, -38, 750, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-12, -42, 625, bottom, height), sp(-8, -38, 750, bottom, height), sp(-11, -38, 750, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(9, -42, 625, bottom, height), sp(12, -42, 625, bottom, height), sp(11, -38, 750, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(9, -42, 625, bottom, height), sp(11, -38, 750, bottom, height), sp(8, -38, 750, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-9, -40, 675, bottom, height), sp(9, -40, 675, bottom, height), sp(8, -40, 698, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-9, -40, 675, bottom, height), sp(8, -40, 698, bottom, height), sp(-8, -40, 698, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-11, -38, 750, bottom, height), sp(-8, -38, 750, bottom, height), sp(-7, -36, 875, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-11, -38, 750, bottom, height), sp(-7, -36, 875, bottom, height), sp(-10, -36, 875, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(8, -38, 750, bottom, height), sp(11, -38, 750, bottom, height), sp(10, -36, 875, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(8, -38, 750, bottom, height), sp(10, -36, 875, bottom, height), sp(7, -36, 875, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-8, -37, 800, bottom, height), sp(8, -37, 800, bottom, height), sp(8, -37, 822, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-8, -37, 800, bottom, height), sp(8, -37, 822, bottom, height), sp(-8, -37, 822, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -36, 875, bottom, height), sp(-7, -36, 875, bottom, height), sp(-7, -34, 1000, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-10, -36, 875, bottom, height), sp(-7, -34, 1000, bottom, height), sp(-9, -34, 1000, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(7, -36, 875, bottom, height), sp(10, -36, 875, bottom, height), sp(9, -34, 1000, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(7, -36, 875, bottom, height), sp(9, -34, 1000, bottom, height), sp(7, -34, 1000, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-7, -35, 925, bottom, height), sp(7, -35, 925, bottom, height), sp(7, -35, 948, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
    Path(Paint(Triangle(sp(-7, -35, 925, bottom, height), sp(7, -35, 948, bottom, height), sp(-7, -35, 948, bottom, height)), 110, 42, 10, 26), 15, 25, 2),
  ]
}

fn crown(top: Int) -> List(Path) {
  [
    // Soffit
    Path(Paint(Triangle(Point3(30, top, 12), Point3(12, top, 30), Point3(29, top - 16, 70)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(30, top, 12), Point3(29, top - 16, 70), Point3(70, top - 16, 29)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(12, top, 30), Point3(-12, top, 30), Point3(-29, top - 16, 70)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(12, top, 30), Point3(-29, top - 16, 70), Point3(29, top - 16, 70)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(-12, top, 30), Point3(-30, top, 12), Point3(-70, top - 16, 29)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(-12, top, 30), Point3(-70, top - 16, 29), Point3(-29, top - 16, 70)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(-30, top, 12), Point3(-30, top, -12), Point3(-70, top - 16, -29)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(-30, top, 12), Point3(-70, top - 16, -29), Point3(-70, top - 16, 29)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(-30, top, -12), Point3(-12, top, -30), Point3(-29, top - 16, -70)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(-30, top, -12), Point3(-29, top - 16, -70), Point3(-70, top - 16, -29)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(-12, top, -30), Point3(12, top, -30), Point3(29, top - 16, -70)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(-12, top, -30), Point3(29, top - 16, -70), Point3(-29, top - 16, -70)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(12, top, -30), Point3(30, top, -12), Point3(70, top - 16, -29)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(12, top, -30), Point3(70, top - 16, -29), Point3(29, top - 16, -70)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(30, top, -12), Point3(30, top, 12), Point3(70, top - 16, 29)), 180, 78, 18, 52), 20, 28, 2),
    Path(Paint(Triangle(Point3(30, top, -12), Point3(70, top - 16, 29), Point3(70, top - 16, -29)), 180, 78, 18, 52), 20, 28, 2),
    // Deck
    Path(Paint(Triangle(Point3(24, top - 16, 10), Point3(10, top - 16, 24), Point3(29, top - 16, 70)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(24, top - 16, 10), Point3(29, top - 16, 70), Point3(70, top - 16, 29)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(10, top - 16, 24), Point3(-10, top - 16, 24), Point3(-29, top - 16, 70)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(10, top - 16, 24), Point3(-29, top - 16, 70), Point3(29, top - 16, 70)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(-10, top - 16, 24), Point3(-24, top - 16, 10), Point3(-70, top - 16, 29)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(-10, top - 16, 24), Point3(-70, top - 16, 29), Point3(-29, top - 16, 70)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(-24, top - 16, 10), Point3(-24, top - 16, -10), Point3(-70, top - 16, -29)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(-24, top - 16, 10), Point3(-70, top - 16, -29), Point3(-70, top - 16, 29)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(-24, top - 16, -10), Point3(-10, top - 16, -24), Point3(-29, top - 16, -70)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(-24, top - 16, -10), Point3(-29, top - 16, -70), Point3(-70, top - 16, -29)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(-10, top - 16, -24), Point3(10, top - 16, -24), Point3(29, top - 16, -70)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(-10, top - 16, -24), Point3(29, top - 16, -70), Point3(-29, top - 16, -70)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(10, top - 16, -24), Point3(24, top - 16, -10), Point3(70, top - 16, -29)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(10, top - 16, -24), Point3(70, top - 16, -29), Point3(29, top - 16, -70)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(24, top - 16, -10), Point3(24, top - 16, 10), Point3(70, top - 16, 29)), 210, 108, 30, 62), 20, 28, 2),
    Path(Paint(Triangle(Point3(24, top - 16, -10), Point3(70, top - 16, 29), Point3(70, top - 16, -29)), 210, 108, 30, 62), 20, 28, 2),
    // Fascia
    Path(Paint(Triangle(Point3(70, top - 16, 29), Point3(29, top - 16, 70), Point3(29, top - 6, 70)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(70, top - 16, 29), Point3(29, top - 6, 70), Point3(70, top - 6, 29)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(29, top - 16, 70), Point3(-29, top - 16, 70), Point3(-29, top - 6, 70)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(29, top - 16, 70), Point3(-29, top - 6, 70), Point3(29, top - 6, 70)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(-29, top - 16, 70), Point3(-70, top - 16, 29), Point3(-70, top - 6, 29)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(-29, top - 16, 70), Point3(-70, top - 6, 29), Point3(-29, top - 6, 70)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(-70, top - 16, 29), Point3(-70, top - 16, -29), Point3(-70, top - 6, -29)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(-70, top - 16, 29), Point3(-70, top - 6, -29), Point3(-70, top - 6, 29)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(-70, top - 16, -29), Point3(-29, top - 16, -70), Point3(-29, top - 6, -70)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(-70, top - 16, -29), Point3(-29, top - 6, -70), Point3(-70, top - 6, -29)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(-29, top - 16, -70), Point3(29, top - 16, -70), Point3(29, top - 6, -70)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(-29, top - 16, -70), Point3(29, top - 6, -70), Point3(-29, top - 6, -70)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(29, top - 16, -70), Point3(70, top - 16, -29), Point3(70, top - 6, -29)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(29, top - 16, -70), Point3(70, top - 6, -29), Point3(29, top - 6, -70)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(70, top - 16, -29), Point3(70, top - 16, 29), Point3(70, top - 6, 29)), 196, 96, 26, 58), 21, 28, 2),
    Path(Paint(Triangle(Point3(70, top - 16, -29), Point3(70, top - 6, 29), Point3(70, top - 6, -29)), 196, 96, 26, 58), 21, 28, 2),
    // RailMid
    Path(Paint(Triangle(Point3(61, top - 32, 25), Point3(25, top - 32, 61), Point3(28, top - 32, 68)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(61, top - 32, 25), Point3(28, top - 32, 68), Point3(68, top - 32, 28)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(25, top - 32, 61), Point3(-25, top - 32, 61), Point3(-28, top - 32, 68)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(25, top - 32, 61), Point3(-28, top - 32, 68), Point3(28, top - 32, 68)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(-25, top - 32, 61), Point3(-61, top - 32, 25), Point3(-68, top - 32, 28)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(-25, top - 32, 61), Point3(-68, top - 32, 28), Point3(-28, top - 32, 68)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(-61, top - 32, 25), Point3(-61, top - 32, -25), Point3(-68, top - 32, -28)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(-61, top - 32, 25), Point3(-68, top - 32, -28), Point3(-68, top - 32, 28)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(-61, top - 32, -25), Point3(-25, top - 32, -61), Point3(-28, top - 32, -68)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(-61, top - 32, -25), Point3(-28, top - 32, -68), Point3(-68, top - 32, -28)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(-25, top - 32, -61), Point3(25, top - 32, -61), Point3(28, top - 32, -68)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(-25, top - 32, -61), Point3(28, top - 32, -68), Point3(-28, top - 32, -68)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(25, top - 32, -61), Point3(61, top - 32, -25), Point3(68, top - 32, -28)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(25, top - 32, -61), Point3(68, top - 32, -28), Point3(28, top - 32, -68)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(61, top - 32, -25), Point3(61, top - 32, 25), Point3(68, top - 32, 28)), 230, 146, 52, 80), 22, 30, 2),
    Path(Paint(Triangle(Point3(61, top - 32, -25), Point3(68, top - 32, 28), Point3(68, top - 32, -28)), 230, 146, 52, 80), 22, 30, 2),
    // RailTop
    Path(Paint(Triangle(Point3(61, top - 44, 25), Point3(25, top - 44, 61), Point3(28, top - 44, 68)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(61, top - 44, 25), Point3(28, top - 44, 68), Point3(68, top - 44, 28)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(25, top - 44, 61), Point3(-25, top - 44, 61), Point3(-28, top - 44, 68)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(25, top - 44, 61), Point3(-28, top - 44, 68), Point3(28, top - 44, 68)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(-25, top - 44, 61), Point3(-61, top - 44, 25), Point3(-68, top - 44, 28)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(-25, top - 44, 61), Point3(-68, top - 44, 28), Point3(-28, top - 44, 68)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(-61, top - 44, 25), Point3(-61, top - 44, -25), Point3(-68, top - 44, -28)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(-61, top - 44, 25), Point3(-68, top - 44, -28), Point3(-68, top - 44, 28)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(-61, top - 44, -25), Point3(-25, top - 44, -61), Point3(-28, top - 44, -68)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(-61, top - 44, -25), Point3(-28, top - 44, -68), Point3(-68, top - 44, -28)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(-25, top - 44, -61), Point3(25, top - 44, -61), Point3(28, top - 44, -68)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(-25, top - 44, -61), Point3(28, top - 44, -68), Point3(-28, top - 44, -68)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(25, top - 44, -61), Point3(61, top - 44, -25), Point3(68, top - 44, -28)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(25, top - 44, -61), Point3(68, top - 44, -28), Point3(28, top - 44, -68)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(61, top - 44, -25), Point3(61, top - 44, 25), Point3(68, top - 44, 28)), 230, 146, 52, 80), 23, 31, 2),
    Path(Paint(Triangle(Point3(61, top - 44, -25), Point3(68, top - 44, 28), Point3(68, top - 44, -28)), 230, 146, 52, 80), 23, 31, 2),
    // Post0
    Path(Paint(Box(Point3(65, top - 31, 27), Point3(4, 30, 4)), 214, 124, 40, 70), 22, 30, 2),
    // Post1
    Path(Paint(Box(Point3(27, top - 31, 65), Point3(4, 30, 4)), 214, 124, 40, 70), 22, 30, 2),
    // Post2
    Path(Paint(Box(Point3(-27, top - 31, 65), Point3(4, 30, 4)), 214, 124, 40, 70), 22, 30, 2),
    // Post3
    Path(Paint(Box(Point3(-65, top - 31, 27), Point3(4, 30, 4)), 214, 124, 40, 70), 22, 30, 2),
    // Post4
    Path(Paint(Box(Point3(-65, top - 31, -27), Point3(4, 30, 4)), 214, 124, 40, 70), 22, 30, 2),
    // Post5
    Path(Paint(Box(Point3(-27, top - 31, -65), Point3(4, 30, 4)), 214, 124, 40, 70), 22, 30, 2),
    // Post6
    Path(Paint(Box(Point3(27, top - 31, -65), Point3(4, 30, 4)), 214, 124, 40, 70), 22, 30, 2),
    // Post7
    Path(Paint(Box(Point3(65, top - 31, -27), Point3(4, 30, 4)), 214, 124, 40, 70), 22, 30, 2),
    // WatchRoom
    Path(Paint(Triangle(Point3(24, top - 16, 10), Point3(10, top - 16, 24), Point3(9, top - 52, 22)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(24, top - 16, 10), Point3(9, top - 52, 22), Point3(22, top - 52, 9)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(10, top - 16, 24), Point3(-10, top - 16, 24), Point3(-9, top - 52, 22)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(10, top - 16, 24), Point3(-9, top - 52, 22), Point3(9, top - 52, 22)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(-10, top - 16, 24), Point3(-24, top - 16, 10), Point3(-22, top - 52, 9)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(-10, top - 16, 24), Point3(-22, top - 52, 9), Point3(-9, top - 52, 22)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(-24, top - 16, 10), Point3(-24, top - 16, -10), Point3(-22, top - 52, -9)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(-24, top - 16, 10), Point3(-22, top - 52, -9), Point3(-22, top - 52, 9)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(-24, top - 16, -10), Point3(-10, top - 16, -24), Point3(-9, top - 52, -22)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(-24, top - 16, -10), Point3(-9, top - 52, -22), Point3(-22, top - 52, -9)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(-10, top - 16, -24), Point3(10, top - 16, -24), Point3(9, top - 52, -22)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(-10, top - 16, -24), Point3(9, top - 52, -22), Point3(-9, top - 52, -22)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(10, top - 16, -24), Point3(24, top - 16, -10), Point3(22, top - 52, -9)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(10, top - 16, -24), Point3(22, top - 52, -9), Point3(9, top - 52, -22)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(24, top - 16, -10), Point3(24, top - 16, 10), Point3(22, top - 52, 9)), 230, 132, 40, 88), 24, 31, 2),
    Path(Paint(Triangle(Point3(24, top - 16, -10), Point3(22, top - 52, 9), Point3(22, top - 52, -9)), 230, 132, 40, 88), 24, 31, 2),
    // WatchWindow
    Path(Paint(Box(Point3(0, top - 34, 28), Point3(10, 16, 6)), 255, 224, 164, 190), 25, 32, 2),
    // LanternLower
    Path(Paint(Triangle(Point3(22, top - 52, 9), Point3(9, top - 52, 22), Point3(8, top - 82, 20)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(22, top - 52, 9), Point3(8, top - 82, 20), Point3(20, top - 82, 8)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(9, top - 52, 22), Point3(-9, top - 52, 22), Point3(-8, top - 82, 20)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(9, top - 52, 22), Point3(-8, top - 82, 20), Point3(8, top - 82, 20)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(-9, top - 52, 22), Point3(-22, top - 52, 9), Point3(-20, top - 82, 8)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(-9, top - 52, 22), Point3(-20, top - 82, 8), Point3(-8, top - 82, 20)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(-22, top - 52, 9), Point3(-22, top - 52, -9), Point3(-20, top - 82, -8)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(-22, top - 52, 9), Point3(-20, top - 82, -8), Point3(-20, top - 82, 8)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(-22, top - 52, -9), Point3(-9, top - 52, -22), Point3(-8, top - 82, -20)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(-22, top - 52, -9), Point3(-8, top - 82, -20), Point3(-20, top - 82, -8)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(-9, top - 52, -22), Point3(9, top - 52, -22), Point3(8, top - 82, -20)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(-9, top - 52, -22), Point3(8, top - 82, -20), Point3(-8, top - 82, -20)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(9, top - 52, -22), Point3(22, top - 52, -9), Point3(20, top - 82, -8)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(9, top - 52, -22), Point3(20, top - 82, -8), Point3(8, top - 82, -20)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(22, top - 52, -9), Point3(22, top - 52, 9), Point3(20, top - 82, 8)), 255, 196, 100, 160), 26, 33, 2),
    Path(Paint(Triangle(Point3(22, top - 52, -9), Point3(20, top - 82, 8), Point3(20, top - 82, -8)), 255, 196, 100, 160), 26, 33, 2),
    // LanternUpper
    Path(Paint(Triangle(Point3(20, top - 82, 8), Point3(8, top - 82, 20), Point3(8, top - 112, 19)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(20, top - 82, 8), Point3(8, top - 112, 19), Point3(19, top - 112, 8)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(8, top - 82, 20), Point3(-8, top - 82, 20), Point3(-8, top - 112, 19)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(8, top - 82, 20), Point3(-8, top - 112, 19), Point3(8, top - 112, 19)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(-8, top - 82, 20), Point3(-20, top - 82, 8), Point3(-19, top - 112, 8)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(-8, top - 82, 20), Point3(-19, top - 112, 8), Point3(-8, top - 112, 19)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(-20, top - 82, 8), Point3(-20, top - 82, -8), Point3(-19, top - 112, -8)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(-20, top - 82, 8), Point3(-19, top - 112, -8), Point3(-19, top - 112, 8)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(-20, top - 82, -8), Point3(-8, top - 82, -20), Point3(-8, top - 112, -19)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(-20, top - 82, -8), Point3(-8, top - 112, -19), Point3(-19, top - 112, -8)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(-8, top - 82, -20), Point3(8, top - 82, -20), Point3(8, top - 112, -19)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(-8, top - 82, -20), Point3(8, top - 112, -19), Point3(-8, top - 112, -19)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(8, top - 82, -20), Point3(20, top - 82, -8), Point3(19, top - 112, -8)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(8, top - 82, -20), Point3(19, top - 112, -8), Point3(8, top - 112, -19)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(20, top - 82, -8), Point3(20, top - 82, 8), Point3(19, top - 112, 8)), 255, 196, 100, 160), 27, 34, 2),
    Path(Paint(Triangle(Point3(20, top - 82, -8), Point3(19, top - 112, 8), Point3(19, top - 112, -8)), 255, 196, 100, 160), 27, 34, 2),
    // LensRing
    Path(Paint(Triangle(Point3(12, top - 82, 5), Point3(5, top - 82, 12), Point3(6, top - 82, 15)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(12, top - 82, 5), Point3(6, top - 82, 15), Point3(15, top - 82, 6)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(5, top - 82, 12), Point3(-5, top - 82, 12), Point3(-6, top - 82, 15)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(5, top - 82, 12), Point3(-6, top - 82, 15), Point3(6, top - 82, 15)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(-5, top - 82, 12), Point3(-12, top - 82, 5), Point3(-15, top - 82, 6)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(-5, top - 82, 12), Point3(-15, top - 82, 6), Point3(-6, top - 82, 15)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(-12, top - 82, 5), Point3(-12, top - 82, -5), Point3(-15, top - 82, -6)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(-12, top - 82, 5), Point3(-15, top - 82, -6), Point3(-15, top - 82, 6)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(-12, top - 82, -5), Point3(-5, top - 82, -12), Point3(-6, top - 82, -15)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(-12, top - 82, -5), Point3(-6, top - 82, -15), Point3(-15, top - 82, -6)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(-5, top - 82, -12), Point3(5, top - 82, -12), Point3(6, top - 82, -15)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(-5, top - 82, -12), Point3(6, top - 82, -15), Point3(-6, top - 82, -15)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(5, top - 82, -12), Point3(12, top - 82, -5), Point3(15, top - 82, -6)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(5, top - 82, -12), Point3(15, top - 82, -6), Point3(6, top - 82, -15)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(12, top - 82, -5), Point3(12, top - 82, 5), Point3(15, top - 82, 6)), 255, 230, 176, 210), 28, 34, 2),
    Path(Paint(Triangle(Point3(12, top - 82, -5), Point3(15, top - 82, 6), Point3(15, top - 82, -6)), 255, 230, 176, 210), 28, 34, 2),
    // Lamp
    Path(Paint(Sphere(Point3(0, top - 82, 0), 11, 16), 255, 236, 196, 260), 28, 34, 2),
    // LampCore
    Path(Paint(Sphere(Point3(0, top - 82, 0), 4, 6), 255, 248, 232, 340), 29, 34, 2),
    // Dome
    Path(Paint(Triangle(Point3(19, top - 112, 8), Point3(8, top - 112, 19), Point3(11, top - 112, 28)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(19, top - 112, 8), Point3(11, top - 112, 28), Point3(28, top - 112, 11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(8, top - 112, 19), Point3(-8, top - 112, 19), Point3(-11, top - 112, 28)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(8, top - 112, 19), Point3(-11, top - 112, 28), Point3(11, top - 112, 28)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-8, top - 112, 19), Point3(-19, top - 112, 8), Point3(-28, top - 112, 11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-8, top - 112, 19), Point3(-28, top - 112, 11), Point3(-11, top - 112, 28)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-19, top - 112, 8), Point3(-19, top - 112, -8), Point3(-28, top - 112, -11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-19, top - 112, 8), Point3(-28, top - 112, -11), Point3(-28, top - 112, 11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-19, top - 112, -8), Point3(-8, top - 112, -19), Point3(-11, top - 112, -28)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-19, top - 112, -8), Point3(-11, top - 112, -28), Point3(-28, top - 112, -11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-8, top - 112, -19), Point3(8, top - 112, -19), Point3(11, top - 112, -28)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-8, top - 112, -19), Point3(11, top - 112, -28), Point3(-11, top - 112, -28)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(8, top - 112, -19), Point3(19, top - 112, -8), Point3(28, top - 112, -11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(8, top - 112, -19), Point3(28, top - 112, -11), Point3(11, top - 112, -28)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(19, top - 112, -8), Point3(19, top - 112, 8), Point3(28, top - 112, 11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(19, top - 112, -8), Point3(28, top - 112, 11), Point3(28, top - 112, -11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(28, top - 112, 11), Point3(11, top - 112, 28), Point3(12, top - 124, 30)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(28, top - 112, 11), Point3(12, top - 124, 30), Point3(30, top - 124, 12)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(11, top - 112, 28), Point3(-11, top - 112, 28), Point3(-12, top - 124, 30)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(11, top - 112, 28), Point3(-12, top - 124, 30), Point3(12, top - 124, 30)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-11, top - 112, 28), Point3(-28, top - 112, 11), Point3(-30, top - 124, 12)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-11, top - 112, 28), Point3(-30, top - 124, 12), Point3(-12, top - 124, 30)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-28, top - 112, 11), Point3(-28, top - 112, -11), Point3(-30, top - 124, -12)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-28, top - 112, 11), Point3(-30, top - 124, -12), Point3(-30, top - 124, 12)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-28, top - 112, -11), Point3(-11, top - 112, -28), Point3(-12, top - 124, -30)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-28, top - 112, -11), Point3(-12, top - 124, -30), Point3(-30, top - 124, -12)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-11, top - 112, -28), Point3(11, top - 112, -28), Point3(12, top - 124, -30)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-11, top - 112, -28), Point3(12, top - 124, -30), Point3(-12, top - 124, -30)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(11, top - 112, -28), Point3(28, top - 112, -11), Point3(30, top - 124, -12)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(11, top - 112, -28), Point3(30, top - 124, -12), Point3(12, top - 124, -30)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(28, top - 112, -11), Point3(28, top - 112, 11), Point3(30, top - 124, 12)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(28, top - 112, -11), Point3(30, top - 124, 12), Point3(30, top - 124, -12)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(30, top - 124, 12), Point3(12, top - 124, 30), Point3(5, top - 142, 11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(30, top - 124, 12), Point3(5, top - 142, 11), Point3(11, top - 142, 5)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(12, top - 124, 30), Point3(-12, top - 124, 30), Point3(-5, top - 142, 11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(12, top - 124, 30), Point3(-5, top - 142, 11), Point3(5, top - 142, 11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-12, top - 124, 30), Point3(-30, top - 124, 12), Point3(-11, top - 142, 5)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-12, top - 124, 30), Point3(-11, top - 142, 5), Point3(-5, top - 142, 11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-30, top - 124, 12), Point3(-30, top - 124, -12), Point3(-11, top - 142, -5)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-30, top - 124, 12), Point3(-11, top - 142, -5), Point3(-11, top - 142, 5)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-30, top - 124, -12), Point3(-12, top - 124, -30), Point3(-5, top - 142, -11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-30, top - 124, -12), Point3(-5, top - 142, -11), Point3(-11, top - 142, -5)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-12, top - 124, -30), Point3(12, top - 124, -30), Point3(5, top - 142, -11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-12, top - 124, -30), Point3(5, top - 142, -11), Point3(-5, top - 142, -11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(12, top - 124, -30), Point3(30, top - 124, -12), Point3(11, top - 142, -5)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(12, top - 124, -30), Point3(11, top - 142, -5), Point3(5, top - 142, -11)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(30, top - 124, -12), Point3(30, top - 124, 12), Point3(11, top - 142, 5)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(30, top - 124, -12), Point3(11, top - 142, 5), Point3(11, top - 142, -5)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(11, top - 142, 5), Point3(5, top - 142, 11), Point3(2, top - 154, 4)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(11, top - 142, 5), Point3(2, top - 154, 4), Point3(4, top - 154, 2)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(5, top - 142, 11), Point3(-5, top - 142, 11), Point3(-2, top - 154, 4)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(5, top - 142, 11), Point3(-2, top - 154, 4), Point3(2, top - 154, 4)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-5, top - 142, 11), Point3(-11, top - 142, 5), Point3(-4, top - 154, 2)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-5, top - 142, 11), Point3(-4, top - 154, 2), Point3(-2, top - 154, 4)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-11, top - 142, 5), Point3(-11, top - 142, -5), Point3(-4, top - 154, -2)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-11, top - 142, 5), Point3(-4, top - 154, -2), Point3(-4, top - 154, 2)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-11, top - 142, -5), Point3(-5, top - 142, -11), Point3(-2, top - 154, -4)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-11, top - 142, -5), Point3(-2, top - 154, -4), Point3(-4, top - 154, -2)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-5, top - 142, -11), Point3(5, top - 142, -11), Point3(2, top - 154, -4)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-5, top - 142, -11), Point3(2, top - 154, -4), Point3(-2, top - 154, -4)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(5, top - 142, -11), Point3(11, top - 142, -5), Point3(4, top - 154, -2)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(5, top - 142, -11), Point3(4, top - 154, -2), Point3(2, top - 154, -4)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(11, top - 142, -5), Point3(11, top - 142, 5), Point3(4, top - 154, 2)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(11, top - 142, -5), Point3(4, top - 154, 2), Point3(4, top - 154, -2)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(4, top - 154, 2), Point3(2, top - 154, 4), Point3(0, top - 162, 0)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(2, top - 154, 4), Point3(-2, top - 154, 4), Point3(0, top - 162, 0)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-2, top - 154, 4), Point3(-4, top - 154, 2), Point3(0, top - 162, 0)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-4, top - 154, 2), Point3(-4, top - 154, -2), Point3(0, top - 162, 0)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-4, top - 154, -2), Point3(-2, top - 154, -4), Point3(0, top - 162, 0)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(-2, top - 154, -4), Point3(2, top - 154, -4), Point3(0, top - 162, 0)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(2, top - 154, -4), Point3(4, top - 154, -2), Point3(0, top - 162, 0)), 160, 64, 16, 42), 29, 35, 2),
    Path(Paint(Triangle(Point3(4, top - 154, -2), Point3(4, top - 154, 2), Point3(0, top - 162, 0)), 160, 64, 16, 42), 29, 35, 2),
    // FinialBall
    Path(Paint(Sphere(Point3(0, top - 167, 0), 5, 8), 255, 214, 130, 200), 31, 35, 2),
    // FinialRod
    Path(Paint(Box(Point3(0, top - 179, 0), Point3(3, 14, 3)), 255, 196, 100, 170), 31, 35, 2),
    // FinialTip
    Path(Paint(Sphere(Point3(0, top - 189, 0), 3, 6), 255, 232, 170, 240), 32, 35, 2),
    // RayPosX
    Path(Paint(Box(Point3(96, top - 82, 0), Point3(140, 2, 2)), 255, 210, 120, 220), 32, 35, 2),
    // RayNegX
    Path(Paint(Box(Point3(-96, top - 82, 0), Point3(140, 2, 2)), 255, 210, 120, 220), 32, 35, 2),
    // RayPosZ
    Path(Paint(Box(Point3(0, top - 82, 96), Point3(2, 2, 140)), 255, 210, 120, 220), 32, 35, 2),
    // RayNegZ
    Path(Paint(Box(Point3(0, top - 82, -96), Point3(2, 2, 140)), 255, 210, 120, 220), 32, 35, 2),
    // RayDiagonals
    Path(Paint(Triangle(Point3(20, top - 82, 20), Point3(112, top - 82, 112), Point3(109, top - 82, 115)), 255, 210, 120, 220), 32, 35, 2),
    Path(Paint(Triangle(Point3(-20, top - 82, 20), Point3(-112, top - 82, 112), Point3(-115, top - 82, 109)), 255, 210, 120, 220), 32, 35, 2),
    Path(Paint(Triangle(Point3(-20, top - 82, -20), Point3(-112, top - 82, -112), Point3(-109, top - 82, -115)), 255, 210, 120, 220), 32, 35, 2),
    Path(Paint(Triangle(Point3(20, top - 82, -20), Point3(112, top - 82, -112), Point3(115, top - 82, -109)), 255, 210, 120, 220), 32, 35, 2),
  ]
}
",
  ),
  #(
    "outpost",
    "// The corner nearest the camera is the outpost. A grass field runs under the cabin and out to the stone.
// The other three corners are mountains. Snow hangs down the peaks in tongues,
// and the stone shows under it. The cabin is a log frame with a porch and rafters.
// The shape slider grows the trees and the campfire.

fn draw(shape_slider: Int) -> List(Path) {
  list.flatten([
    land(),
    water(),
    wild(shape_slider),
    outpost(),
    lights(shape_slider),
    sky(shape_slider),
  ])
}

fn foliage(x: Int, z: Int, base: Int, h: Int) -> List(Path) {
  [
    Path(Paint(Triangle(Point3(x, base, z), Point3(x + 48 * h / 100, base + 8 * h / 100, z), Point3(x + 9 * h / 100, base + 3 * h / 100, z + 4 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base, z), Point3(x + 15 * h / 100, base + 8 * h / 100, z + 46 * h / 100), Point3(x - 1 * h / 100, base + 3 * h / 100, z + 10 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base, z), Point3(x - 39 * h / 100, base + 8 * h / 100, z + 28 * h / 100), Point3(x - 9 * h / 100, base + 3 * h / 100, z + 2 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base, z), Point3(x - 39 * h / 100, base + 8 * h / 100, z - 28 * h / 100), Point3(x - 5 * h / 100, base + 3 * h / 100, z - 8 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base, z), Point3(x + 15 * h / 100, base + 8 * h / 100, z - 46 * h / 100), Point3(x + 6 * h / 100, base + 3 * h / 100, z - 7 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x + 28 * h / 100, base - 24 * h / 100, z + 20 * h / 100), Point3(x + 4 * h / 100, base - 29 * h / 100, z + 6 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x - 11 * h / 100, base - 24 * h / 100, z + 32 * h / 100), Point3(x - 4 * h / 100, base - 29 * h / 100, z + 5 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x - 34 * h / 100, base - 24 * h / 100, z), Point3(x - 6 * h / 100, base - 29 * h / 100, z - 3 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x - 11 * h / 100, base - 24 * h / 100, z - 32 * h / 100), Point3(x + 1 * h / 100, base - 29 * h / 100, z - 7 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x + 28 * h / 100, base - 24 * h / 100, z - 20 * h / 100), Point3(x + 7 * h / 100, base - 29 * h / 100, z - 2 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x + 21 * h / 100, base - 54 * h / 100, z + 5 * h / 100), Point3(x + 3 * h / 100, base - 59 * h / 100, z + 3 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x + 1 * h / 100, base - 54 * h / 100, z + 22 * h / 100), Point3(x - 1 * h / 100, base - 59 * h / 100, z + 4 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x - 20 * h / 100, base - 54 * h / 100, z + 8 * h / 100), Point3(x - 4 * h / 100, base - 59 * h / 100, z)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x - 14 * h / 100, base - 54 * h / 100, z - 17 * h / 100), Point3(x - 1 * h / 100, base - 59 * h / 100, z - 4 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x + 12 * h / 100, base - 54 * h / 100, z - 19 * h / 100), Point3(x + 4 * h / 100, base - 59 * h / 100, z - 3 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x + 8 * h / 100, base - 76 * h / 100, z + 9 * h / 100), Point3(x + 1 * h / 100, base - 81 * h / 100, z + 2 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x - 6 * h / 100, base - 76 * h / 100, z + 10 * h / 100), Point3(x - 2 * h / 100, base - 81 * h / 100, z + 1 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x - 12 * h / 100, base - 76 * h / 100, z - 3 * h / 100), Point3(x - 2 * h / 100, base - 81 * h / 100, z - 1 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x - 1 * h / 100, base - 76 * h / 100, z - 12 * h / 100), Point3(x + 1 * h / 100, base - 81 * h / 100, z - 2 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x + 11 * h / 100, base - 76 * h / 100, z - 4 * h / 100), Point3(x + 2 * h / 100, base - 81 * h / 100, z)), 36, 92, 58, 24), 10, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x, base - 100 * h / 100, z), Point3(x + 4 * h / 100, base - 92 * h / 100, z + 2 * h / 100)), 36, 92, 58, 24), 10, 18, 2),
  ]
}

fn crown(x: Int, attach: Int, z: Int, r: Int, sx: Int, sz: Int) -> List(Path) {
  [
    stroke(x, attach, z, x, attach - 76 * r / 100, z + 4 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x, attach - 18 * r / 100, z, x + 70 * r / 100 * sx, attach - 32 * r / 100, z + 24 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x, attach - 20 * r / 100, z, x - 62 * r / 100 * sx, attach - 36 * r / 100, z + 28 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x, attach - 22 * r / 100, z, x + 26 * r / 100 * sx, attach - 34 * r / 100, z - 66 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x, attach - 16 * r / 100, z, x - 24 * r / 100 * sx, attach - 28 * r / 100, z + 68 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x + 42 * r / 100 * sx, attach - 26 * r / 100, z + 14 * r / 100 * sz, x + 92 * r / 100 * sx, attach - 22 * r / 100, z + 46 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x - 37 * r / 100 * sx, attach - 30 * r / 100, z + 17 * r / 100 * sz, x - 84 * r / 100 * sx, attach - 24 * r / 100, z + 50 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x + 16 * r / 100 * sx, attach - 28 * r / 100, z - 40 * r / 100 * sz, x + 40 * r / 100 * sx, attach - 22 * r / 100, z - 88 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x - 14 * r / 100 * sx, attach - 22 * r / 100, z + 41 * r / 100 * sz, x - 6 * r / 100 * sx, attach - 16 * r / 100, z + 90 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x, attach - 50 * r / 100, z + 2 * r / 100 * sz, x + 48 * r / 100 * sx, attach - 64 * r / 100, z - 20 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x, attach - 52 * r / 100, z + 2 * r / 100 * sz, x - 44 * r / 100 * sx, attach - 68 * r / 100, z + 22 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
    stroke(x, attach - 70 * r / 100, z + 4 * r / 100 * sz, x + 10 * r / 100 * sx, attach - 96 * r / 100, z + 16 * r / 100 * sz, 48, 118, 62, 30, 10, 18),
  ]
}

fn shrub(x: Int, attach: Int, z: Int, r: Int) -> List(Path) {
  [
    stroke(x, attach, z, x + 80 * r / 100, attach - 28 * r / 100, z + 24 * r / 100, 64, 112, 48, 20, 12, 20),
    stroke(x, attach, z, x - 72 * r / 100, attach - 18 * r / 100, z + 40 * r / 100, 64, 112, 48, 20, 12, 20),
    stroke(x, attach, z, x + 24 * r / 100, attach - 46 * r / 100, z - 70 * r / 100, 64, 112, 48, 20, 12, 20),
    stroke(x, attach, z, x - 28 * r / 100, attach - 22 * r / 100, z - 82 * r / 100, 64, 112, 48, 20, 12, 20),
    stroke(x + 40 * r / 100, attach - 14 * r / 100, z + 12 * r / 100, x + 96 * r / 100, attach - 8 * r / 100, z + 52 * r / 100, 64, 112, 48, 20, 12, 20),
  ]
}

fn stroke(x0: Int, y0: Int, z0: Int, x1: Int, y1: Int, z1: Int, red: Int, green: Int, blue: Int, glow: Int, t0: Int, t1: Int) -> Path {
  let mx = x0 / 2 + x1 / 2
  let my = y0 / 2 + y1 / 2
  let mz = z0 / 2 + z1 / 2
  let ox = z1 / 8 - z0 / 8
  let oz = x0 / 8 - x1 / 8
  Path(Paint(Triangle(Point3(x0, y0, z0), Point3(x1, y1, z1), Point3(mx + ox, my - 2, mz + oz)), red, green, blue, glow), t0, t1, 2)
}

fn column(x: Int, ground: Int, z: Int, h: Int, sx: Int, sz: Int, red: Int, green: Int, blue: Int, glow: Int, t0: Int, t1: Int) -> List(Path) {
  [
    Path(Paint(Box(Point3(x, ground - h / 2, z), Point3(sx, h, sz)), red, green, blue, glow), t0, t1, 1),
  ]
}

fn wisp(x: Int, y: Int, z: Int, h: Int, sx: Int) -> List(Path) {
  [
    Path(Paint(Box(Point3(x, y - h / 2, z), Point3(sx, h, sx)), 186, 188, 196, 22), 30, 42, 1),
  ]
}

fn pinetree(x: Int, z: Int, base: Int, h: Int) -> List(Path) {
  let trunk = h * 28 / 100
  list.append(
    [
      Path(Paint(Box(Point3(x, base - trunk / 2, z), Point3(8, trunk, 8)), 102, 64, 32, 16), 10, 18, 2),
    ],
    foliage(x, z, base - trunk, h - trunk),
  )
}

fn land_0() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(-288, -384, -276), Point3(-272, -384, -288), Point3(-278, -384, -282)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-310, -384, -274), Point3(-288, -384, -276), Point3(-297, -384, -275)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-332, -384, -284), Point3(-310, -384, -274), Point3(-319, -384, -279)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-338, -384, -266), Point3(-332, -384, -284), Point3(-333, -384, -275)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-340, -384, -244), Point3(-338, -384, -266), Point3(-337, -384, -255)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-342, -384, -222), Point3(-340, -384, -244), Point3(-339, -384, -233)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-342, -384, -222), Point3(-336, -384, -200), Point3(-337, -384, -211)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-336, -384, -200), Point3(-332, -384, -192), Point3(-332, -384, -196)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-332, -384, -192), Point3(-310, -384, -178), Point3(-319, -384, -185)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-318, -384, -156), Point3(-310, -384, -178), Point3(-312, -384, -167)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-322, -384, -134), Point3(-318, -384, -156), Point3(-318, -384, -145)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-322, -384, -134), Point3(-310, -384, -122), Point3(-314, -384, -128)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-310, -384, -122), Point3(-290, -384, -112), Point3(-298, -384, -117)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-178, -384, -104), Point3(-174, -384, -112), Point3(-174, -384, -108)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-178, -384, -120), Point3(-174, -384, -112), Point3(-174, -384, -116)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-182, -384, -134), Point3(-178, -384, -120), Point3(-178, -384, -127)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-194, -384, -156), Point3(-182, -384, -134), Point3(-186, -384, -145)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-200, -384, -168), Point3(-194, -384, -156), Point3(-195, -384, -162)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-210, -384, -178), Point3(-200, -384, -168), Point3(-203, -384, -173)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-222, -384, -194), Point3(-210, -384, -178), Point3(-214, -384, -186)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-244, -384, -302), Point3(-230, -384, -310), Point3(-235, -384, -306)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-266, -384, -292), Point3(-244, -384, -302), Point3(-253, -384, -297)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-288, -384, 130), Point3(-266, -384, 122), Point3(-275, -384, 126)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-310, -384, 152), Point3(-288, -384, 130), Point3(-297, -384, 141)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-326, -384, 174), Point3(-310, -384, 152), Point3(-316, -384, 163)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-332, -384, 184), Point3(-326, -384, 174), Point3(-327, -384, 179)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-336, -384, 196), Point3(-332, -384, 184), Point3(-332, -384, 190)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-340, -384, 218), Point3(-336, -384, 196), Point3(-336, -384, 207)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-340, -384, 218), Point3(-338, -384, 240), Point3(-337, -384, 229)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-338, -384, 240), Point3(-336, -384, 262), Point3(-335, -384, 251)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-336, -384, 262), Point3(-332, -384, 272), Point3(-332, -384, 267)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-156, -384, 214), Point3(-150, -384, 196), Point3(-151, -384, 205)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-200, -384, -88), Point3(-190, -384, -90), Point3(-193, -384, -89)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-190, -384, -90), Point3(-178, -384, -104), Point3(-182, -384, -97)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-194, -384, -244), Point3(-178, -384, -256), Point3(-184, -384, -250)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-134, -384, -284), Point3(-124, -384, -288), Point3(-127, -384, -286)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-124, -384, -288), Point3(-116, -384, -310), Point3(-118, -384, -299)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-134, -384, -330), Point3(-116, -384, -310), Point3(-123, -384, -320)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-226, -384, -200), Point3(-224, -384, -222), Point3(-223, -384, -211)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-200, -384, -328), Point3(-188, -384, -332), Point3(-192, -384, -330)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-222, -384, -316), Point3(-200, -384, -328), Point3(-209, -384, -322)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-230, -384, -310), Point3(-222, -384, -316), Point3(-224, -384, -313)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-244, -384, -88), Point3(-222, -384, -84), Point3(-231, -384, -86)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-222, -384, -84), Point3(-200, -384, -88), Point3(-209, -384, -86)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-156, -384, -270), Point3(-134, -384, -284), Point3(-143, -384, -277)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-256, -384, -90), Point3(-244, -384, -88), Point3(-248, -384, -89)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-266, -384, 122), Point3(-244, -384, 124), Point3(-253, -384, 123)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-244, -384, 124), Point3(-222, -384, 128), Point3(-231, -384, 126)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Box(Point3(-211, -384, 128), Point3(22, 0, 0)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-188, -384, -332), Point3(-178, -384, -338), Point3(-181, -384, -335)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-266, -384, -94), Point3(-256, -384, -90), Point3(-259, -384, -92)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Box(Point3(-167, -384, -338), Point3(22, 0, 0)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-222, -384, -226), Point3(-200, -384, -240), Point3(-209, -384, -233)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-178, -384, -256), Point3(-162, -384, -266), Point3(-168, -384, -261)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-156, -384, -338), Point3(-140, -384, -332), Point3(-146, -384, -335)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-288, -384, -110), Point3(-266, -384, -94), Point3(-275, -384, -102)), 92, 102, 118, 14), 8, 14, 2), // Stone-384
    Path(Paint(Triangle(Point3(-224, -368, -354), Point3(-222, -368, -362), Point3(-221, -368, -358)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-242, -368, -332), Point3(-224, -368, -354), Point3(-231, -368, -343)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-178, -368, -164), Point3(-174, -368, -156), Point3(-174, -368, -160)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-188, -368, -178), Point3(-178, -368, -164), Point3(-181, -368, -171)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-196, -368, -200), Point3(-188, -368, -178), Point3(-190, -368, -189)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-196, -368, -200), Point3(-188, -368, -222), Point3(-190, -368, -211)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-188, -368, -222), Point3(-178, -368, -230), Point3(-181, -368, -226)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-178, -368, -230), Point3(-162, -368, -244), Point3(-168, -368, -237)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-200, -368, -398), Point3(-178, -368, -386), Point3(-187, -368, -392)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-178, -368, -386), Point3(-164, -368, -376), Point3(-169, -368, -381)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-164, -368, -376), Point3(-156, -368, -370), Point3(-158, -368, -373)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-156, -368, -370), Point3(-134, -368, -360), Point3(-143, -368, -365)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-134, -368, -360), Point3(-128, -368, -354), Point3(-129, -368, -357)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-128, -368, -354), Point3(-112, -368, -338), Point3(-118, -368, -346)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-112, -368, -338), Point3(-104, -368, -332), Point3(-106, -368, -335)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-104, -368, -332), Point3(-90, -368, -314), Point3(-95, -368, -323)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-324, -368, 130), Point3(-310, -368, 114), Point3(-315, -368, 122)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-332, -368, 140), Point3(-324, -368, 130), Point3(-326, -368, 135)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-338, -368, 152), Point3(-332, -368, 140), Point3(-333, -368, 146)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-348, -368, 174), Point3(-338, -368, 152), Point3(-341, -368, 163)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-354, -368, 192), Point3(-348, -368, 174), Point3(-349, -368, 183)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-134, -368, -264), Point3(-126, -368, -266), Point3(-128, -368, -265)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-126, -368, -266), Point3(-112, -368, -272), Point3(-117, -368, -269)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-112, -368, -272), Point3(-90, -368, -280), Point3(-99, -368, -276)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-90, -368, -280), Point3(-82, -368, -288), Point3(-84, -368, -284)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-88, -368, -310), Point3(-82, -368, -288), Point3(-83, -368, -299)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-134, -368, 172), Point3(-130, -368, 152), Point3(-130, -368, 162)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Box(Point3(-354, -368, 234), Point3(0, 0, 12)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Box(Point3(-354, -368, 251), Point3(0, 0, 22)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Box(Point3(-354, -368, 273), Point3(0, 0, 22)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-288, -368, -314), Point3(-266, -368, -320), Point3(-275, -368, -317)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-310, -368, -320), Point3(-288, -368, -314), Point3(-297, -368, -317)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-320, -368, -332), Point3(-310, -368, -320), Point3(-313, -368, -326)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-332, -368, -346), Point3(-320, -368, -332), Point3(-324, -368, -339)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-334, -368, -332), Point3(-332, -368, -346), Point3(-331, -368, -339)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-338, -368, -310), Point3(-334, -368, -332), Point3(-334, -368, -321)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-346, -368, -288), Point3(-338, -368, -310), Point3(-340, -368, -299)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-350, -368, -266), Point3(-346, -368, -288), Point3(-346, -368, -277)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-354, -368, -244), Point3(-350, -368, -266), Point3(-350, -368, -255)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-358, -368, -222), Point3(-354, -368, -244), Point3(-354, -368, -233)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-362, -368, -200), Point3(-358, -368, -222), Point3(-358, -368, -211)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Box(Point3(-362, -368, -189), Point3(0, 0, 22)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-362, -368, -178), Point3(-354, -368, -158), Point3(-356, -368, -168)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-222, -368, -72), Point3(-200, -368, -76), Point3(-209, -368, -74)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-200, -368, -76), Point3(-178, -368, -80), Point3(-187, -368, -78)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-178, -368, -80), Point3(-156, -368, -88), Point3(-165, -368, -84)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-156, -368, -88), Point3(-148, -368, -90), Point3(-150, -368, -89)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Box(Point3(-148, -368, -101), Point3(0, 0, 22)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-156, -368, -124), Point3(-148, -368, -112), Point3(-150, -368, -118)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-162, -368, -134), Point3(-156, -368, -124), Point3(-157, -368, -129)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-174, -368, -156), Point3(-162, -368, -134), Point3(-166, -368, -145)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-344, -368, -134), Point3(-334, -368, -112), Point3(-337, -368, -123)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(174, -368, -266), Point3(182, -368, -244), Point3(180, -368, -255)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(168, -368, -244), Point3(174, -368, -266), Point3(173, -368, -255)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Box(Point3(-356, -368, 207), Point3(0, 0, 22)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-356, -368, 218), Point3(-354, -368, 228), Point3(-353, -368, 223)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-90, -368, -110), Point3(-80, -368, -112), Point3(-83, -368, -111)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-90, -368, -114), Point3(-80, -368, -112), Point3(-83, -368, -113)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-266, -368, 102), Point3(-244, -368, 104), Point3(-253, -368, 103)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-288, -368, 104), Point3(-266, -368, 102), Point3(-275, -368, 103)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-296, -368, 108), Point3(-288, -368, 104), Point3(-290, -368, 106)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-310, -368, 114), Point3(-296, -368, 108), Point3(-301, -368, 111)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-332, -368, -108), Point3(-310, -368, -90), Point3(-319, -368, -99)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-310, -368, -90), Point3(-292, -368, -68), Point3(-299, -368, -79)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-142, -368, 196), Point3(-134, -368, 174), Point3(-136, -368, 185)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-152, -368, 218), Point3(-142, -368, 196), Point3(-145, -368, 207)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-352, -368, -156), Point3(-344, -368, -134), Point3(-346, -368, -145)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-222, -368, 110), Point3(-214, -368, 108), Point3(-216, -368, 109)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-232, -368, 108), Point3(-222, -368, 110), Point3(-225, -368, 109)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-244, -368, 104), Point3(-232, -368, 108), Point3(-236, -368, 106)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-214, -368, 108), Point3(-200, -368, 104), Point3(-205, -368, 106)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-178, -368, 248), Point3(-168, -368, 240), Point3(-171, -368, 244)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-266, -368, -320), Point3(-244, -368, -330), Point3(-253, -368, -325)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Box(Point3(-277, -368, -66), Point3(22, 0, 0)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-266, -368, -66), Point3(-250, -368, -68), Point3(-256, -368, -67)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-214, -368, -376), Point3(-200, -368, -398), Point3(-205, -368, -387)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-222, -368, -362), Point3(-214, -368, -376), Point3(-216, -368, -369)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-244, -368, -70), Point3(-222, -368, -72), Point3(-231, -368, -71)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-156, -368, -248), Point3(-134, -368, -264), Point3(-143, -368, -256)), 92, 102, 118, 14), 7, 13, 2), // Stone-368
    Path(Paint(Triangle(Point3(-266, -352, -54), Point3(-244, -352, -58), Point3(-253, -352, -56)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-244, -352, -58), Point3(-222, -352, -60), Point3(-231, -352, -59)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-222, -352, -60), Point3(-200, -352, -62), Point3(-209, -352, -61)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-200, -352, -62), Point3(-178, -352, -66), Point3(-187, -352, -64)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-178, -352, -66), Point3(-168, -352, -68), Point3(-171, -352, -67)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-168, -352, -68), Point3(-156, -352, -72), Point3(-160, -352, -70)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-156, -352, -72), Point3(-134, -352, -80), Point3(-143, -352, -76)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-134, -352, -80), Point3(-112, -352, -84), Point3(-121, -352, -82)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Box(Point3(-101, -352, -84), Point3(22, 0, 0)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-90, -352, -84), Point3(-68, -352, -82), Point3(-77, -352, -83)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-68, -352, -82), Point3(-46, -352, -80), Point3(-55, -352, -81)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-46, -352, -80), Point3(-24, -352, -90), Point3(-33, -352, -85)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-24, -352, -90), Point3(-22, -352, -112), Point3(-21, -352, -101)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(166, -352, -288), Point3(174, -352, -290), Point3(172, -352, -289)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(152, -352, -284), Point3(166, -352, -288), Point3(161, -352, -286)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-120, -352, -376), Point3(-112, -352, -366), Point3(-114, -352, -371)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-112, -352, -366), Point3(-98, -352, -354), Point3(-103, -352, -360)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-98, -352, -354), Point3(-90, -352, -348), Point3(-92, -352, -351)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-90, -352, -348), Point3(-76, -352, -332), Point3(-81, -352, -340)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-76, -352, -332), Point3(-68, -352, -314), Point3(-70, -352, -323)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(196, -352, -298), Point3(214, -352, -310), Point3(207, -352, -304)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(174, -352, -290), Point3(196, -352, -298), Point3(187, -352, -294)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(300, -352, -420), Point3(306, -352, -432), Point3(305, -352, -426)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-360, -352, 152), Point3(-354, -352, 134), Point3(-355, -352, 143)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-366, -352, 174), Point3(-360, -352, 152), Point3(-361, -352, 163)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-374, -352, 196), Point3(-366, -352, 174), Point3(-368, -352, 185)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-374, -352, 196), Point3(-372, -352, 218), Point3(-371, -352, 207)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-372, -352, 218), Point3(-370, -352, 240), Point3(-369, -352, 229)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-372, -352, 262), Point3(-370, -352, 240), Point3(-369, -352, 251)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Box(Point3(-372, -352, 273), Point3(0, 0, 22)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-372, -352, 284), Point3(-368, -352, 306), Point3(-368, -352, 295)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-120, -352, 130), Point3(-118, -352, 108), Point3(-117, -352, 119)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-124, -352, 152), Point3(-120, -352, 130), Point3(-120, -352, 141)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-128, -352, 174), Point3(-124, -352, 152), Point3(-124, -352, 163)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-134, -352, 192), Point3(-128, -352, 174), Point3(-129, -352, 183)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-166, -352, -222), Point3(-156, -352, -230), Point3(-159, -352, -226)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-176, -352, -200), Point3(-166, -352, -222), Point3(-169, -352, -211)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-176, -352, -200), Point3(-170, -352, -178), Point3(-171, -352, -189)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-170, -352, -178), Point3(-158, -352, -156), Point3(-162, -352, -167)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-378, -352, -178), Point3(-376, -352, -188), Point3(-375, -352, -183)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-380, -352, -156), Point3(-378, -352, -178), Point3(-377, -352, -167)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-380, -352, -156), Point3(-376, -352, -142), Point3(-376, -352, -149)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-376, -352, -142), Point3(-374, -352, -134), Point3(-373, -352, -138)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-374, -352, -134), Point3(-362, -352, -112), Point3(-366, -352, -123)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-362, -352, -112), Point3(-354, -352, -100), Point3(-356, -352, -106)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-354, -352, -100), Point3(-348, -352, -90), Point3(-349, -352, -95)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-348, -352, -90), Point3(-332, -352, -72), Point3(-338, -352, -81)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-318, -352, 86), Point3(-310, -352, 82), Point3(-312, -352, 84)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-332, -352, 96), Point3(-318, -352, 86), Point3(-323, -352, 91)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-338, -352, 108), Point3(-332, -352, 96), Point3(-333, -352, 102)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-352, -352, 130), Point3(-338, -352, 108), Point3(-343, -352, 119)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-398, -352, -382), Point3(-380, -352, -398), Point3(-387, -352, -390)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-412, -352, -376), Point3(-398, -352, -382), Point3(-403, -352, -379)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-412, -352, -376), Point3(-398, -352, -372), Point3(-403, -352, -374)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Box(Point3(-387, -352, -372), Point3(22, 0, 0)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-376, -352, -372), Point3(-360, -352, -354), Point3(-366, -352, -363)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-360, -352, -354), Point3(-356, -352, -332), Point3(-356, -352, -343)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-358, -352, -310), Point3(-356, -352, -332), Point3(-355, -352, -321)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-362, -352, -288), Point3(-358, -352, -310), Point3(-358, -352, -299)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Box(Point3(-362, -352, -277), Point3(0, 0, 22)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-366, -352, -244), Point3(-362, -352, -266), Point3(-362, -352, -255)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-372, -352, -222), Point3(-366, -352, -244), Point3(-367, -352, -233)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-376, -352, -200), Point3(-372, -352, -222), Point3(-372, -352, -211)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Box(Point3(-376, -352, -194), Point3(0, 0, 12)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(222, -352, -244), Point3(228, -352, -266), Point3(227, -352, -255)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Box(Point3(-123, -352, -132), Point3(22, 0, 0)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-178, -352, 252), Point3(-162, -352, 240), Point3(-168, -352, 246)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-110, -352, -134), Point3(-90, -352, -142), Point3(-98, -352, -138)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-66, -352, -310), Point3(-60, -352, -288), Point3(-61, -352, -299)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-60, -352, -288), Point3(-56, -352, -266), Point3(-56, -352, -277)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-68, -352, -256), Point3(-56, -352, -266), Point3(-60, -352, -261)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-90, -352, -258), Point3(-68, -352, -256), Point3(-77, -352, -257)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-112, -352, -256), Point3(-90, -352, -258), Point3(-99, -352, -257)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-134, -352, -248), Point3(-112, -352, -256), Point3(-121, -352, -252)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-198, -352, -442), Point3(-186, -352, -420), Point3(-190, -352, -431)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-186, -352, -420), Point3(-178, -352, -412), Point3(-180, -352, -416)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-178, -352, -412), Point3(-164, -352, -398), Point3(-169, -352, -405)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-164, -352, -398), Point3(-156, -352, -392), Point3(-158, -352, -395)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-156, -352, -392), Point3(-134, -352, -386), Point3(-143, -352, -389)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-134, -352, -386), Point3(-120, -352, -376), Point3(-125, -352, -381)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-222, -352, 80), Point3(-200, -352, 78), Point3(-209, -352, 79)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-244, -352, 74), Point3(-222, -352, 80), Point3(-231, -352, 77)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-266, -352, 76), Point3(-244, -352, 74), Point3(-253, -352, 75)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-288, -352, 80), Point3(-266, -352, 76), Point3(-275, -352, 78)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-310, -352, 82), Point3(-288, -352, 80), Point3(-297, -352, 81)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
  ]
}

fn land_1() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(176, -352, -134), Point3(196, -352, -148), Point3(188, -352, -141)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-90, -352, -142), Point3(-68, -352, -150), Point3(-77, -352, -146)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(240, -352, -280), Point3(248, -352, -288), Point3(246, -352, -284)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(248, -352, -288), Point3(262, -352, -292), Point3(257, -352, -290)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(262, -352, -292), Point3(284, -352, -308), Point3(275, -352, -300)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-146, -352, 218), Point3(-136, -352, 196), Point3(-139, -352, 207)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(262, -352, -326), Point3(284, -352, -314), Point3(275, -352, -320)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(244, -352, -332), Point3(262, -352, -326), Point3(255, -352, -329)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(218, -352, -316), Point3(234, -352, -332), Point3(228, -352, -324)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-40, -352, -156), Point3(-30, -352, -134), Point3(-33, -352, -145)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-30, -352, -134), Point3(-24, -352, -118), Point3(-25, -352, -126)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-288, -352, -52), Point3(-266, -352, -54), Point3(-275, -352, -53)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-68, -352, -150), Point3(-56, -352, -156), Point3(-60, -352, -153)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-328, -352, -68), Point3(-310, -352, -58), Point3(-317, -352, -63)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-310, -352, -58), Point3(-288, -352, -52), Point3(-297, -352, -55)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(306, -352, -432), Point3(312, -352, -420), Point3(311, -352, -426)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(228, -352, -266), Point3(240, -352, -280), Point3(236, -352, -273)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-156, -352, -230), Point3(-140, -352, -244), Point3(-146, -352, -237)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-354, -352, -424), Point3(-342, -352, -442), Point3(-346, -352, -433)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Box(Point3(163, -352, -132), Point3(22, 0, 0)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-156, -352, -152), Point3(-136, -352, -134), Point3(-144, -352, -143)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-376, -352, -400), Point3(-358, -352, -420), Point3(-365, -352, -410)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-46, -352, -162), Point3(-40, -352, -156), Point3(-41, -352, -159)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-56, -352, -156), Point3(-46, -352, -162), Point3(-49, -352, -159)), 92, 102, 118, 14), 7, 13, 2), // Stone-352
    Path(Paint(Triangle(Point3(-376, -336, -68), Point3(-354, -336, -50), Point3(-363, -336, -59)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-354, -336, -50), Point3(-346, -336, -46), Point3(-348, -336, -48)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-346, -336, -46), Point3(-332, -336, -38), Point3(-337, -336, -42)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-332, -336, -38), Point3(-310, -336, -36), Point3(-319, -336, -37)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(-299, -336, -36), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-288, -336, -36), Point3(-266, -336, -40), Point3(-275, -336, -38)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-266, -336, -40), Point3(-244, -336, -46), Point3(-253, -336, -43)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-244, -336, -46), Point3(-222, -336, -48), Point3(-231, -336, -47)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-222, -336, -48), Point3(-200, -336, -50), Point3(-209, -336, -49)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(-189, -336, -50), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-178, -336, -50), Point3(-156, -336, -56), Point3(-165, -336, -53)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-156, -336, -56), Point3(-134, -336, -64), Point3(-143, -336, -60)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-134, -336, -64), Point3(-120, -336, -68), Point3(-125, -336, -66)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-120, -336, -68), Point3(-112, -336, -70), Point3(-114, -336, -69)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-112, -336, -70), Point3(-98, -336, -68), Point3(-103, -336, -69)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-98, -336, -68), Point3(-90, -336, -66), Point3(-92, -336, -67)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-90, -336, -66), Point3(-68, -336, -56), Point3(-77, -336, -61)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-68, -336, -56), Point3(-48, -336, -46), Point3(-56, -336, -51)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(144, -336, -134), Point3(152, -336, -130), Point3(150, -336, -132)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(152, -336, -130), Point3(174, -336, -126), Point3(165, -336, -128)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(174, -336, -126), Point3(188, -336, -134), Point3(183, -336, -130)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(188, -336, -134), Point3(196, -336, -140), Point3(194, -336, -137)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-140, -336, 218), Point3(-134, -336, 206), Point3(-135, -336, 212)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(2, -336, -68), Point3(6, -336, -90), Point3(6, -336, -79)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-2, -336, -60), Point3(2, -336, -68), Point3(2, -336, -64)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-12, -336, -46), Point3(-2, -336, -60), Point3(-5, -336, -53)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-24, -336, -38), Point3(-12, -336, -46), Point3(-16, -336, -42)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-46, -336, -44), Point3(-24, -336, -38), Point3(-33, -336, -41)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(232, -336, -398), Point3(240, -336, -406), Point3(238, -336, -402)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(218, -336, -392), Point3(232, -336, -398), Point3(227, -336, -395)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(206, -336, -376), Point3(218, -336, -392), Point3(214, -336, -384)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(200, -336, -354), Point3(206, -336, -376), Point3(205, -336, -365)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(196, -336, -344), Point3(200, -336, -354), Point3(200, -336, -349)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(194, -336, -332), Point3(196, -336, -344), Point3(197, -336, -338)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(176, -336, -310), Point3(194, -336, -332), Point3(187, -336, -321)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-396, -336, 284), Point3(-392, -336, 262), Point3(-392, -336, 273)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-396, -336, 284), Point3(-388, -336, 306), Point3(-390, -336, 295)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-388, -336, 306), Point3(-382, -336, 328), Point3(-383, -336, 317)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(130, -336, -178), Point3(152, -336, -192), Point3(143, -336, -185)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(119, -336, -178), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-420, -336, -406), Point3(-398, -336, -414), Point3(-407, -336, -410)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-442, -336, -402), Point3(-420, -336, -406), Point3(-429, -336, -404)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(248, -336, -376), Point3(252, -336, -354), Point3(252, -336, -365)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(252, -336, -354), Point3(262, -336, -348), Point3(259, -336, -351)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(262, -336, -348), Point3(284, -336, -344), Point3(275, -336, -346)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(284, -336, -344), Point3(292, -336, -332), Point3(290, -336, -338)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(292, -336, -332), Point3(296, -336, -310), Point3(296, -336, -321)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(284, -336, -292), Point3(296, -336, -310), Point3(292, -336, -301)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(350, -336, -431), Point3(0, 0, 22)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(350, -336, -409), Point3(0, 0, 22)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(328, -336, -390), Point3(350, -336, -398), Point3(341, -336, -394)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(306, -336, -388), Point3(328, -336, -390), Point3(319, -336, -389)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(284, -336, -390), Point3(306, -336, -388), Point3(297, -336, -389)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(273, -336, -390), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(248, -336, -376), Point3(262, -336, -390), Point3(257, -336, -383)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(218, -336, -160), Point3(228, -336, -178), Point3(225, -336, -169)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(262, -336, -276), Point3(278, -336, -288), Point3(272, -336, -282)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-442, -336, 42), Point3(-436, -336, 20), Point3(-437, -336, 31)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-396, -336, -178), Point3(-392, -336, -200), Point3(-392, -336, -189)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-134, -336, -410), Point3(-112, -336, -402), Point3(-121, -336, -406)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-156, -336, -420), Point3(-134, -336, -410), Point3(-143, -336, -415)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-172, -336, -442), Point3(-156, -336, -420), Point3(-162, -336, -431)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-112, -336, -152), Point3(-100, -336, -156), Point3(-104, -336, -154)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(-123, -336, -152), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-46, -336, -310), Point3(-38, -336, -288), Point3(-40, -336, -299)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-38, -336, -288), Point3(-32, -336, -266), Point3(-33, -336, -277)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-44, -336, -244), Point3(-32, -336, -266), Point3(-36, -336, -255)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-46, -336, -234), Point3(-44, -336, -244), Point3(-43, -336, -239)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-66, -336, -222), Point3(-46, -336, -234), Point3(-54, -336, -228)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-380, -336, -288), Point3(-378, -336, -266), Point3(-377, -336, -277)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-382, -336, -244), Point3(-378, -336, -266), Point3(-378, -336, -255)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-388, -336, -222), Point3(-382, -336, -244), Point3(-383, -336, -233)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-392, -336, -200), Point3(-388, -336, -222), Point3(-388, -336, -211)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(-211, -336, 52), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-244, -336, 48), Point3(-222, -336, 52), Point3(-231, -336, 50)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(-255, -336, 48), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-288, -336, 50), Point3(-266, -336, 48), Point3(-275, -336, 49)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-310, -336, 48), Point3(-288, -336, 50), Point3(-297, -336, 49)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-332, -336, 42), Point3(-310, -336, 48), Point3(-319, -336, 45)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-350, -336, 64), Point3(-332, -336, 42), Point3(-339, -336, 53)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-354, -336, 86), Point3(-350, -336, 64), Point3(-350, -336, 75)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-364, -336, 108), Point3(-354, -336, 86), Point3(-357, -336, 97)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-374, -336, 130), Point3(-364, -336, 108), Point3(-367, -336, 119)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-100, -336, -156), Point3(-90, -336, -162), Point3(-93, -336, -159)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-394, -336, 240), Point3(-392, -336, 262), Point3(-391, -336, 251)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-156, -336, -178), Point3(-138, -336, -156), Point3(-145, -336, -167)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-386, -336, 174), Point3(-380, -336, 152), Point3(-381, -336, 163)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-392, -336, 196), Point3(-386, -336, 174), Point3(-387, -336, 185)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-394, -336, 218), Point3(-392, -336, 196), Point3(-391, -336, 207)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Box(Point3(-394, -336, 229), Point3(0, 0, 22)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-200, -336, 268), Point3(-186, -336, 262), Point3(-191, -336, 265)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-186, -336, 262), Point3(-178, -336, 258), Point3(-180, -336, 260)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(4, -336, -112), Point3(6, -336, -90), Point3(7, -336, -101)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-130, -336, 196), Point3(-122, -336, 174), Point3(-124, -336, 185)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-134, -336, 206), Point3(-130, -336, 196), Point3(-130, -336, 201)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-438, -336, -354), Point3(-420, -336, -336), Point3(-427, -336, -345)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-420, -336, -336), Point3(-412, -336, -332), Point3(-414, -336, -334)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-412, -336, -332), Point3(-398, -336, -324), Point3(-403, -336, -328)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-398, -336, -324), Point3(-390, -336, -310), Point3(-392, -336, -317)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-390, -336, -310), Point3(-380, -336, -288), Point3(-383, -336, -299)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-50, -336, -332), Point3(-46, -336, -310), Point3(-46, -336, -321)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-200, -336, 52), Point3(-178, -336, 46), Point3(-187, -336, 49)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(252, -336, -420), Point3(254, -336, -442), Point3(255, -336, -431)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(240, -336, -406), Point3(252, -336, -420), Point3(248, -336, -413)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-432, -336, -2), Point3(-430, -336, -24), Point3(-429, -336, -13)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-436, -336, 20), Point3(-432, -336, -2), Point3(-432, -336, 9)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-118, -336, 152), Point3(-112, -336, 130), Point3(-113, -336, 141)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-122, -336, 174), Point3(-118, -336, 152), Point3(-118, -336, 163)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-430, -336, -24), Point3(-424, -336, -46), Point3(-425, -336, -35)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-146, -336, -222), Point3(-134, -336, -232), Point3(-138, -336, -227)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-156, -336, -206), Point3(-146, -336, -222), Point3(-149, -336, -214)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-22, -336, -178), Point3(-14, -336, -156), Point3(-16, -336, -167)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-14, -336, -156), Point3(-4, -336, -134), Point3(-7, -336, -145)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-98, -336, 86), Point3(-90, -336, 66), Point3(-92, -336, 76)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-108, -336, 108), Point3(-98, -336, 86), Point3(-101, -336, 97)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-112, -336, 126), Point3(-108, -336, 108), Point3(-108, -336, 117)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-42, -336, -200), Point3(-24, -336, -180), Point3(-31, -336, -190)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-112, -336, -240), Point3(-90, -336, -236), Point3(-99, -336, -238)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-90, -336, -236), Point3(-70, -336, -222), Point3(-78, -336, -229)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-160, -336, -200), Point3(-156, -336, -178), Point3(-156, -336, -189)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-64, -336, -354), Point3(-50, -336, -332), Point3(-55, -336, -343)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(58, -336, -112), Point3(64, -336, -106), Point3(63, -336, -109)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-380, -336, 152), Point3(-376, -336, 136), Point3(-376, -336, 144)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-68, -336, -178), Point3(-52, -336, -200), Point3(-58, -336, -189)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-90, -336, -162), Point3(-68, -336, -178), Point3(-77, -336, -170)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-2, -336, -130), Point3(4, -336, -112), Point3(3, -336, -121)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-420, -336, -68), Point3(-398, -336, -80), Point3(-407, -336, -74)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-424, -336, -46), Point3(-420, -336, -68), Point3(-420, -336, -57)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-442, -336, -168), Point3(-420, -336, -162), Point3(-429, -336, -165)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-106, -336, -398), Point3(-90, -336, -376), Point3(-96, -336, -387)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-90, -336, -376), Point3(-68, -336, -358), Point3(-77, -336, -367)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-390, -336, -420), Point3(-376, -336, -432), Point3(-381, -336, -426)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-398, -336, -414), Point3(-390, -336, -420), Point3(-392, -336, -417)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(152, -336, -298), Point3(174, -336, -308), Point3(165, -336, -303)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-134, -336, -232), Point3(-112, -336, -240), Point3(-121, -336, -236)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-376, -336, -432), Point3(-368, -336, -442), Point3(-370, -336, -437)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-420, -336, -162), Point3(-398, -336, -172), Point3(-407, -336, -167)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(-398, -336, -80), Point3(-376, -336, -68), Point3(-385, -336, -74)), 92, 102, 118, 14), 6, 12, 2), // Stone-336
    Path(Paint(Triangle(Point3(42, -320, -134), Point3(64, -320, -118), Point3(55, -320, -126)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(64, -320, -118), Point3(76, -320, -112), Point3(72, -320, -115)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(76, -320, -112), Point3(86, -320, -98), Point3(83, -320, -105)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(86, -320, -98), Point3(96, -320, -90), Point3(93, -320, -94)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(86, -320, -84), Point3(96, -320, -90), Point3(93, -320, -87)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(64, -320, -80), Point3(86, -320, -84), Point3(77, -320, -82)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(42, -320, -68), Point3(64, -320, -80), Point3(55, -320, -74)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(20, -320, -52), Point3(42, -320, -68), Point3(33, -320, -60)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(294, -320, -288), Point3(306, -320, -308), Point3(302, -320, -298)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(284, -320, -278), Point3(294, -320, -288), Point3(291, -320, -283)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(268, -320, -266), Point3(284, -320, -278), Point3(278, -320, -272)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(222, -320, -156), Point3(232, -320, -178), Point3(229, -320, -167)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-134, -320, -48), Point3(-112, -320, -54), Point3(-121, -320, -51)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-112, -320, -54), Point3(-90, -320, -48), Point3(-99, -320, -51)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-46, -320, -364), Point3(-36, -320, -354), Point3(-39, -320, -359)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-56, -320, -376), Point3(-46, -320, -364), Point3(-49, -320, -370)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-68, -320, -386), Point3(-56, -320, -376), Point3(-60, -320, -381)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-80, -320, -398), Point3(-68, -320, -386), Point3(-72, -320, -392)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-90, -320, -408), Point3(-80, -320, -398), Point3(-83, -320, -403)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-104, -320, -420), Point3(-90, -320, -408), Point3(-95, -320, -414)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-112, -320, -438), Point3(-104, -320, -420), Point3(-106, -320, -429)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-442, -320, -244), Point3(-420, -320, -222), Point3(-429, -320, -233)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-420, -320, -222), Point3(-416, -320, -244), Point3(-416, -320, -233)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-420, -320, -266), Point3(-416, -320, -244), Point3(-416, -320, -255)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-442, -320, -244), Point3(-420, -320, -266), Point3(-429, -320, -255)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-200, -320, 32), Point3(-178, -320, 26), Point3(-187, -320, 29)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Box(Point3(-211, -320, 32), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-244, -320, 28), Point3(-222, -320, 32), Point3(-231, -320, 30)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-266, -320, 24), Point3(-244, -320, 28), Point3(-253, -320, 26)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-420, -320, 136), Point3(-404, -320, 152), Point3(-410, -320, 144)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-408, -320, 174), Point3(-404, -320, 152), Point3(-404, -320, 163)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-420, -320, 190), Point3(-408, -320, 174), Point3(-412, -320, 182)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-432, -320, 196), Point3(-420, -320, 190), Point3(-424, -320, 193)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-442, -320, 202), Point3(-432, -320, 196), Point3(-435, -320, 199)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-18, -320, -288), Point3(-16, -320, -266), Point3(-15, -320, -277)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-22, -320, -310), Point3(-18, -320, -288), Point3(-18, -320, -299)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Box(Point3(-22, -320, -321), Point3(0, 0, 22)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-294, -320, -2), Point3(-288, -320, 4), Point3(-289, -320, 1)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-288, -320, 4), Point3(-272, -320, 20), Point3(-278, -320, 12)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-412, -320, 284), Point3(-408, -320, 306), Point3(-408, -320, 295)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-408, -320, 306), Point3(-402, -320, 328), Point3(-403, -320, 317)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-402, -320, 328), Point3(-398, -320, 336), Point3(-398, -320, 332)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(372, -320, -432), Point3(374, -320, -442), Point3(375, -320, -437)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(130, -320, -146), Point3(140, -320, -134), Point3(137, -320, -140)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(140, -320, -134), Point3(152, -320, -126), Point3(148, -320, -130)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(152, -320, -126), Point3(174, -320, -118), Point3(165, -320, -122)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(350, -320, -382), Point3(366, -320, -398), Point3(360, -320, -390)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(366, -320, -398), Point3(370, -320, -420), Point3(370, -320, -409)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(370, -320, -420), Point3(372, -320, -432), Point3(373, -320, -426)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(174, -320, -420), Point3(184, -320, -398), Point3(181, -320, -409)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(180, -320, -376), Point3(184, -320, -398), Point3(184, -320, -387)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Box(Point3(180, -320, -365), Point3(0, 0, 22)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(174, -320, -336), Point3(180, -320, -354), Point3(179, -320, -345)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-294, -320, -2), Point3(-288, -320, -10), Point3(-289, -320, -6)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Box(Point3(-431, -320, -430), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-6, -320, -178), Point3(-2, -320, -170), Point3(-2, -320, -174)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-2, -320, -170), Point3(6, -320, -156), Point3(4, -320, -163)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(6, -320, -156), Point3(18, -320, -134), Point3(14, -320, -145)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
  ]
}

fn land_2() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(18, -320, -134), Point3(20, -320, -126), Point3(21, -320, -130)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(20, -320, -126), Point3(42, -320, -134), Point3(33, -320, -130)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-420, -320, -430), Point3(-398, -320, -438), Point3(-407, -320, -434)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-60, -320, -24), Point3(-46, -320, -6), Point3(-51, -320, -15)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-46, -320, -6), Point3(-24, -320, -12), Point3(-33, -320, -9)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-24, -320, -12), Point3(-8, -320, -24), Point3(-14, -320, -18)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-288, -320, -10), Point3(-276, -320, -24), Point3(-280, -320, -17)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-276, -320, -24), Point3(-266, -320, -26), Point3(-269, -320, -25)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-266, -320, -26), Point3(-244, -320, -32), Point3(-253, -320, -29)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Box(Point3(100, -320, -233), Point3(0, 0, 22)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(98, -320, -200), Point3(100, -320, -222), Point3(101, -320, -211)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(96, -320, -178), Point3(98, -320, -200), Point3(99, -320, -189)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(96, -320, -178), Point3(108, -320, -168), Point3(104, -320, -173)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(314, -320, -354), Point3(328, -320, -368), Point3(323, -320, -361)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(310, -320, -332), Point3(314, -320, -354), Point3(314, -320, -343)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(308, -320, -310), Point3(310, -320, -332), Point3(311, -320, -321)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-200, -320, 274), Point3(-178, -320, 264), Point3(-187, -320, 269)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-2, -320, -28), Point3(16, -320, -46), Point3(9, -320, -37)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-412, -320, 284), Point3(-408, -320, 262), Point3(-408, -320, 273)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-98, -320, 108), Point3(-90, -320, 92), Point3(-92, -320, 100)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-106, -320, 130), Point3(-98, -320, 108), Point3(-100, -320, 119)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-110, -320, 152), Point3(-106, -320, 130), Point3(-106, -320, 141)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-22, -320, -200), Point3(-6, -320, -178), Point3(-12, -320, -189)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-68, -320, -30), Point3(-60, -320, -24), Point3(-62, -320, -27)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-442, -320, 132), Point3(-420, -320, 136), Point3(-429, -320, 134)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(340, -320, -376), Point3(350, -320, -382), Point3(347, -320, -379)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(328, -320, -368), Point3(340, -320, -376), Point3(336, -320, -372)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-86, -320, 42), Point3(-74, -320, 64), Point3(-78, -320, 53)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-84, -320, 86), Point3(-74, -320, 64), Point3(-77, -320, 75)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-90, -320, 92), Point3(-84, -320, 86), Point3(-85, -320, 89)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(152, -320, -312), Point3(172, -320, -332), Point3(164, -320, -322)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(130, -320, -306), Point3(146, -320, -310), Point3(140, -320, -308)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-148, -320, 240), Point3(-134, -320, 218), Point3(-139, -320, 229)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-134, -320, 218), Point3(-124, -320, 196), Point3(-127, -320, 207)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-124, -320, 196), Point3(-116, -320, 174), Point3(-118, -320, 185)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-116, -320, 174), Point3(-112, -320, 158), Point3(-112, -320, 166)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-36, -320, -354), Point3(-24, -320, -334), Point3(-28, -320, -344)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-442, -320, 226), Point3(-420, -320, 230), Point3(-429, -320, 228)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-420, -320, 230), Point3(-414, -320, 240), Point3(-415, -320, 235)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-414, -320, 240), Point3(-408, -320, 262), Point3(-409, -320, 251)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(170, -320, -442), Point3(174, -320, -420), Point3(174, -320, -431)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-176, -320, 262), Point3(-156, -320, 248), Point3(-164, -320, 255)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Triangle(Point3(-86, -320, -46), Point3(-68, -320, -30), Point3(-75, -320, -38)), 92, 102, 118, 14), 6, 12, 2), // Stone-320
    Path(Paint(Box(Point3(88, -304, -233), Point3(0, 0, 22)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(86, -304, -212), Point3(88, -304, -222), Point3(89, -304, -217)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(82, -304, -200), Point3(86, -304, -212), Point3(86, -304, -206)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(82, -304, -200), Point3(86, -304, -178), Point3(86, -304, -189)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(86, -304, -178), Point3(108, -304, -158), Point3(99, -304, -168)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Box(Point3(-2, -304, -271), Point3(0, 0, 10)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-2, -304, -276), Point3(0, -304, -288), Point3(1, -304, -282)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(0, -304, -288), Point3(2, -304, -310), Point3(3, -304, -299)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(2, -304, -310), Point3(10, -304, -332), Point3(8, -304, -321)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-2, -304, -346), Point3(10, -304, -332), Point3(6, -304, -339)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-8, -304, -354), Point3(-2, -304, -346), Point3(-3, -304, -350)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-24, -304, -364), Point3(-8, -304, -354), Point3(-14, -304, -359)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-36, -304, -376), Point3(-24, -304, -364), Point3(-28, -304, -370)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-46, -304, -386), Point3(-36, -304, -376), Point3(-39, -304, -381)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-60, -304, -398), Point3(-46, -304, -386), Point3(-51, -304, -392)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-68, -304, -408), Point3(-60, -304, -398), Point3(-62, -304, -403)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-80, -304, -420), Point3(-68, -304, -408), Point3(-72, -304, -414)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-82, -304, -442), Point3(-80, -304, -420), Point3(-79, -304, -431)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(152, -304, -390), Point3(158, -304, -376), Point3(157, -304, -383)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(158, -304, -376), Point3(160, -304, -354), Point3(161, -304, -365)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(152, -304, -332), Point3(160, -304, -354), Point3(158, -304, -343)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(130, -304, -322), Point3(152, -304, -332), Point3(143, -304, -327)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(42, -304, -50), Point3(64, -304, -64), Point3(55, -304, -57)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(64, -304, -64), Point3(74, -304, -68), Point3(71, -304, -66)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(74, -304, -68), Point3(86, -304, -72), Point3(82, -304, -70)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(86, -304, -72), Point3(108, -304, -86), Point3(99, -304, -79)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(146, -304, -398), Point3(152, -304, -390), Point3(151, -304, -394)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(110, -304, -156), Point3(130, -304, -142), Point3(122, -304, -149)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(130, -304, -142), Point3(138, -304, -134), Point3(136, -304, -138)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(138, -304, -134), Point3(152, -304, -124), Point3(147, -304, -129)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(152, -304, -124), Point3(174, -304, -112), Point3(165, -304, -118)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(218, -304, -144), Point3(228, -304, -156), Point3(225, -304, -150)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-208, -304, 284), Point3(-200, -304, 280), Point3(-202, -304, 282)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-222, -304, 292), Point3(-208, -304, 284), Point3(-213, -304, 288)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-134, -304, -24), Point3(-112, -304, -32), Point3(-121, -304, -28)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-144, -304, -2), Point3(-134, -304, -24), Point3(-137, -304, -13)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-144, -304, -2), Point3(-134, -304, 16), Point3(-137, -304, 7)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(364, -304, -376), Point3(372, -304, -384), Point3(370, -304, -380)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(350, -304, -368), Point3(364, -304, -376), Point3(359, -304, -372)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(334, -304, -354), Point3(350, -304, -368), Point3(344, -304, -361)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(328, -304, -344), Point3(334, -304, -354), Point3(333, -304, -349)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(322, -304, -332), Point3(328, -304, -344), Point3(327, -304, -338)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(316, -304, -310), Point3(322, -304, -332), Point3(321, -304, -321)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(306, -304, -288), Point3(316, -304, -310), Point3(313, -304, -299)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(284, -304, -266), Point3(306, -304, -288), Point3(297, -304, -277)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-42, -304, 20), Point3(-24, -304, 8), Point3(-31, -304, 14)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-2, -304, -12), Point3(12, -304, -24), Point3(7, -304, -18)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(12, -304, -24), Point3(20, -304, -32), Point3(18, -304, -28)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(20, -304, -32), Point3(38, -304, -46), Point3(31, -304, -39)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-60, -304, 64), Point3(-58, -304, 42), Point3(-57, -304, 53)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-68, -304, 80), Point3(-60, -304, 64), Point3(-62, -304, 72)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-412, -304, 350), Point3(-398, -304, 364), Point3(-403, -304, 357)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-88, -304, 108), Point3(-72, -304, 86), Point3(-78, -304, 97)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-428, -304, 306), Point3(-420, -304, 328), Point3(-422, -304, 317)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-420, -304, 328), Point3(-412, -304, 350), Point3(-414, -304, 339)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Box(Point3(-101, -304, 24), Point3(22, 0, 0)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-90, -304, 24), Point3(-80, -304, 20), Point3(-83, -304, 22)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-80, -304, 20), Point3(-78, -304, -2), Point3(-77, -304, 9)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-90, -304, -24), Point3(-78, -304, -2), Point3(-82, -304, -13)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-112, -304, -32), Point3(-90, -304, -24), Point3(-99, -304, -28)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(22, -304, -156), Point3(42, -304, -138), Point3(34, -304, -147)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(372, -304, -384), Point3(380, -304, -398), Point3(378, -304, -391)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(380, -304, -398), Point3(388, -304, -420), Point3(386, -304, -409)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(388, -304, -420), Point3(394, -304, -430), Point3(393, -304, -425)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(394, -304, -430), Point3(406, -304, -442), Point3(402, -304, -436)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-14, -304, -2), Point3(-2, -304, -12), Point3(-6, -304, -7)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-24, -304, 8), Point3(-14, -304, -2), Point3(-17, -304, 3)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-436, -304, 284), Point3(-428, -304, 306), Point3(-430, -304, 295)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(0, -304, -178), Point3(20, -304, -158), Point3(12, -304, -168)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-128, -304, 218), Point3(-118, -304, 196), Point3(-121, -304, 207)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-134, -304, 228), Point3(-128, -304, 218), Point3(-129, -304, 223)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-156, -304, 254), Point3(-142, -304, 240), Point3(-147, -304, 247)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-168, -304, 262), Point3(-156, -304, 254), Point3(-160, -304, 258)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-178, -304, 270), Point3(-168, -304, 262), Point3(-171, -304, 266)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-200, -304, 280), Point3(-178, -304, 270), Point3(-187, -304, 275)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-98, -304, 130), Point3(-90, -304, 112), Point3(-92, -304, 121)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-104, -304, 152), Point3(-98, -304, 130), Point3(-99, -304, 141)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-110, -304, 174), Point3(-104, -304, 152), Point3(-105, -304, 163)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-436, -304, 284), Point3(-434, -304, 262), Point3(-433, -304, 273)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(122, -304, -420), Point3(130, -304, -412), Point3(128, -304, -416)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(130, -304, -412), Point3(146, -304, -398), Point3(140, -304, -405)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-118, -304, 196), Point3(-112, -304, 180), Point3(-113, -304, 188)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(48, -304, -134), Point3(64, -304, -122), Point3(58, -304, -128)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(64, -304, -122), Point3(84, -304, -112), Point3(76, -304, -117)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-18, -304, -200), Point3(-2, -304, -182), Point3(-8, -304, -191)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(108, -304, -442), Point3(122, -304, -420), Point3(117, -304, -431)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-58, -304, 42), Point3(-46, -304, 26), Point3(-50, -304, 34)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(-442, -304, 258), Point3(-434, -304, 262), Point3(-436, -304, 260)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(86, -304, -110), Point3(108, -304, -90), Point3(99, -304, -100)), 92, 102, 118, 14), 6, 12, 2), // Stone-304
    Path(Paint(Triangle(Point3(12, -288, -266), Point3(18, -288, -288), Point3(17, -288, -277)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(20, -288, -18), Point3(26, -288, -24), Point3(25, -288, -21)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(26, -288, -24), Point3(42, -288, -36), Point3(36, -288, -30)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(42, -288, -36), Point3(56, -288, -46), Point3(51, -288, -41)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(56, -288, -46), Point3(64, -288, -52), Point3(62, -288, -49)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(64, -288, -52), Point3(86, -288, -62), Point3(77, -288, -57)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(86, -288, -62), Point3(104, -288, -68), Point3(97, -288, -65)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-420, -288, 376), Point3(-398, -288, 380), Point3(-407, -288, 378)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(20, -288, -162), Point3(26, -288, -156), Point3(25, -288, -159)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(4, -288, -178), Point3(20, -288, -162), Point3(14, -288, -170)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-2, -288, -186), Point3(4, -288, -178), Point3(3, -288, -182)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-10, -288, -376), Point3(-2, -288, -370), Point3(-4, -288, -373)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-2, -288, -370), Point3(20, -288, -368), Point3(11, -288, -369)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(20, -288, -368), Point3(42, -288, -364), Point3(33, -288, -366)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-68, -288, 96), Point3(-60, -288, 86), Point3(-62, -288, 91)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-60, -288, 86), Point3(-50, -288, 64), Point3(-53, -288, 75)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-50, -288, 64), Point3(-46, -288, 54), Point3(-46, -288, 59)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-46, -288, 54), Point3(-40, -288, 42), Point3(-41, -288, 48)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-40, -288, 42), Point3(-24, -288, 24), Point3(-30, -288, 33)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(174, -288, -110), Point3(184, -288, -112), Point3(181, -288, -111)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-134, -288, 236), Point3(-122, -288, 218), Point3(-126, -288, 227)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-122, -288, 218), Point3(-112, -288, 196), Point3(-115, -288, 207)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-112, -288, 196), Point3(-104, -288, 174), Point3(-106, -288, 185)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-104, -288, 174), Point3(-98, -288, 152), Point3(-99, -288, 163)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-98, -288, 152), Point3(-90, -288, 132), Point3(-92, -288, 142)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(66, -288, -266), Point3(74, -288, -244), Point3(72, -288, -255)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(74, -288, -244), Point3(76, -288, -222), Point3(77, -288, -233)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(68, -288, -200), Point3(76, -288, -222), Point3(74, -288, -211)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(68, -288, -200), Point3(82, -288, -178), Point3(77, -288, -189)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(406, -288, -420), Point3(416, -288, -430), Point3(413, -288, -425)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(394, -288, -400), Point3(406, -288, -420), Point3(402, -288, -410)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(124, -288, -376), Point3(130, -288, -362), Point3(129, -288, -369)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(130, -288, -362), Point3(132, -288, -354), Point3(133, -288, -358)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(26, -288, -156), Point3(42, -288, -142), Point3(36, -288, -149)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(42, -288, -142), Point3(54, -288, -134), Point3(50, -288, -138)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(54, -288, -134), Point3(64, -288, -128), Point3(61, -288, -131)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(64, -288, -128), Point3(86, -288, -114), Point3(77, -288, -121)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-90, -288, 130), Point3(-78, -288, 108), Point3(-82, -288, 119)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-238, -288, 306), Point3(-222, -288, 298), Point3(-228, -288, 302)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-58, -288, -442), Point3(-56, -288, -420), Point3(-55, -288, -431)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-56, -288, -420), Point3(-46, -288, -406), Point3(-49, -288, -413)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-46, -288, -406), Point3(-38, -288, -398), Point3(-40, -288, -402)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-38, -288, -398), Point3(-24, -288, -386), Point3(-29, -288, -392)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-24, -288, -386), Point3(-10, -288, -376), Point3(-15, -288, -381)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-156, -288, 260), Point3(-136, -288, 240), Point3(-144, -288, 250)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-440, -288, 328), Point3(-434, -288, 350), Point3(-435, -288, 339)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-434, -288, 350), Point3(-426, -288, 372), Point3(-428, -288, 361)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(326, -288, -310), Point3(328, -288, -318), Point3(329, -288, -314)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(316, -288, -288), Point3(326, -288, -310), Point3(323, -288, -299)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(306, -288, -276), Point3(316, -288, -288), Point3(313, -288, -282)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(296, -288, -266), Point3(306, -288, -276), Point3(303, -288, -271)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(134, -288, -134), Point3(152, -288, -122), Point3(145, -288, -128)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(152, -288, -122), Point3(170, -288, -112), Point3(163, -288, -117)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(350, -288, -354), Point3(372, -288, -370), Point3(363, -288, -362)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(334, -288, -332), Point3(350, -288, -354), Point3(344, -288, -343)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(328, -288, -318), Point3(334, -288, -332), Point3(333, -288, -325)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-196, -288, 284), Point3(-178, -288, 276), Point3(-185, -288, 280)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(416, -288, -430), Point3(430, -288, -442), Point3(425, -288, -436)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-20, -288, 20), Point3(-2, -288, 2), Point3(-9, -288, 11)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Box(Point3(76, -288, -431), Point3(0, 0, 22)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(76, -288, -420), Point3(86, -288, -402), Point3(83, -288, -411)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(108, -288, -154), Point3(130, -288, -138), Point3(121, -288, -146)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(372, -288, -370), Point3(378, -288, -376), Point3(377, -288, -373)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(378, -288, -376), Point3(394, -288, -398), Point3(388, -288, -387)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-222, -288, 298), Point3(-200, -288, 286), Point3(-209, -288, 292)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(92, -288, -398), Point3(108, -288, -390), Point3(102, -288, -394)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(108, -288, -390), Point3(124, -288, -376), Point3(118, -288, -383)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(218, -288, -138), Point3(234, -288, -156), Point3(228, -288, -147)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(234, -288, -156), Point3(240, -288, -168), Point3(239, -288, -162)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(86, -288, -176), Point3(106, -288, -156), Point3(98, -288, -166)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(88, -288, -112), Point3(108, -288, -94), Point3(100, -288, -103)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-178, -288, 276), Point3(-160, -288, 262), Point3(-167, -288, 269)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(108, -288, -344), Point3(130, -288, -352), Point3(121, -288, -348)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(-78, -288, 108), Point3(-68, -288, 96), Point3(-71, -288, 102)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(2, -288, -2), Point3(20, -288, -18), Point3(13, -288, -10)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(108, -288, -70), Point3(112, -288, -90), Point3(112, -288, -80)), 92, 102, 118, 14), 5, 11, 2), // Stone-288
    Path(Paint(Triangle(Point3(324, -272, -288), Point3(328, -272, -296), Point3(328, -272, -292)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(308, -272, -266), Point3(324, -272, -288), Point3(318, -272, -277)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-112, -272, 208), Point3(-106, -272, 196), Point3(-107, -272, 202)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-106, -272, 196), Point3(-98, -272, 174), Point3(-100, -272, 185)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-98, -272, 174), Point3(-90, -272, 152), Point3(-92, -272, 163)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-2, -272, -190), Point3(8, -272, -178), Point3(5, -272, -184)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(8, -272, -178), Point3(20, -272, -166), Point3(16, -272, -172)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(20, -272, -166), Point3(30, -272, -156), Point3(27, -272, -161)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(30, -272, -156), Point3(42, -272, -146), Point3(38, -272, -151)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(42, -272, -146), Point3(62, -272, -134), Point3(54, -272, -140)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(114, -272, -90), Point3(120, -272, -68), Point3(119, -272, -79)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(108, -272, -62), Point3(120, -272, -68), Point3(116, -272, -65)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
  ]
}

fn land_3() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(86, -272, -52), Point3(108, -272, -62), Point3(99, -272, -57)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(74, -272, -46), Point3(86, -272, -52), Point3(82, -272, -49)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(64, -272, -40), Point3(74, -272, -46), Point3(71, -272, -43)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(42, -272, -24), Point3(64, -272, -40), Point3(55, -272, -32)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(20, -272, -6), Point3(42, -272, -24), Point3(33, -272, -15)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(252, -272, -178), Point3(262, -272, -200), Point3(259, -272, -189)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(240, -272, -156), Point3(252, -272, -178), Point3(248, -272, -167)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-32, -272, -420), Point3(-24, -272, -410), Point3(-26, -272, -415)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-24, -272, -410), Point3(-2, -272, -398), Point3(-11, -272, -404)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-2, -272, -398), Point3(20, -272, -400), Point3(11, -272, -399)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(20, -272, -400), Point3(42, -272, -420), Point3(33, -272, -410)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(42, -272, -420), Point3(52, -272, -442), Point3(49, -272, -431)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(64, -272, -132), Point3(86, -272, -118), Point3(77, -272, -125)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-244, -272, 316), Point3(-226, -272, 306), Point3(-233, -272, 311)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(328, -272, -296), Point3(334, -272, -310), Point3(333, -272, -303)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(334, -272, -310), Point3(344, -272, -332), Point3(341, -272, -321)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(344, -272, -332), Point3(350, -272, -340), Point3(349, -272, -336)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(350, -272, -340), Point3(364, -272, -354), Point3(359, -272, -347)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(364, -272, -354), Point3(372, -272, -360), Point3(370, -272, -357)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(372, -272, -360), Point3(390, -272, -376), Point3(383, -272, -368)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(406, -272, -398), Point3(416, -272, -412), Point3(413, -272, -405)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(394, -272, -382), Point3(406, -272, -398), Point3(402, -272, -390)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-398, -272, 394), Point3(-376, -272, 386), Point3(-385, -272, 390)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-420, -272, 400), Point3(-402, -272, 394), Point3(-409, -272, 397)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-40, -272, 64), Point3(-28, -272, 42), Point3(-32, -272, 53)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-46, -272, 78), Point3(-40, -272, 64), Point3(-41, -272, 71)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-50, -272, 86), Point3(-46, -272, 78), Point3(-46, -272, 82)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-68, -272, 108), Point3(-50, -272, 86), Point3(-57, -272, 97)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-80, -272, 130), Point3(-68, -272, 108), Point3(-72, -272, 119)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-90, -272, 150), Point3(-80, -272, 130), Point3(-83, -272, 140)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(416, -272, -412), Point3(422, -272, -420), Point3(421, -272, -416)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(422, -272, -420), Point3(438, -272, -434), Point3(432, -272, -427)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-442, -272, 408), Point3(-420, -272, 400), Point3(-429, -272, 404)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(152, -272, -120), Point3(164, -272, -112), Point3(160, -272, -116)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(164, -272, -112), Point3(174, -272, -106), Point3(171, -272, -109)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(86, -272, -174), Point3(104, -272, -156), Point3(97, -272, -165)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-266, -272, 328), Point3(-244, -272, 316), Point3(-253, -272, 322)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(64, -272, -198), Point3(80, -272, -178), Point3(74, -272, -188)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(92, -272, -112), Point3(108, -272, -96), Point3(102, -272, -104)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(108, -272, -96), Point3(114, -272, -90), Point3(113, -272, -93)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-130, -272, 240), Point3(-116, -272, 218), Point3(-121, -272, 229)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-178, -272, 280), Point3(-156, -272, 266), Point3(-165, -272, 273)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-200, -272, 292), Point3(-184, -272, 284), Point3(-190, -272, 288)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-222, -272, 304), Point3(-200, -272, 292), Point3(-209, -272, 298)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-24, -272, 38), Point3(-6, -272, 20), Point3(-13, -272, 29)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(108, -272, -152), Point3(130, -272, -134), Point3(121, -272, -143)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(130, -272, -134), Point3(152, -272, -120), Point3(143, -272, -127)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Box(Point3(60, -272, -211), Point3(0, 0, 22)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-2, -272, 16), Point3(16, -272, -2), Point3(9, -272, 7)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(42, -272, -264), Point3(54, -272, -244), Point3(50, -272, -254)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(54, -272, -244), Point3(60, -272, -222), Point3(59, -272, -233)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(86, -272, -118), Point3(92, -272, -112), Point3(91, -272, -115)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-116, -272, 218), Point3(-112, -272, 208), Point3(-112, -272, 213)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-152, -272, 262), Point3(-134, -272, 244), Point3(-141, -272, 253)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-38, -272, -442), Point3(-32, -272, -420), Point3(-33, -272, -431)), 92, 102, 118, 14), 5, 11, 2), // Stone-272
    Path(Paint(Triangle(Point3(-90, -256, 170), Point3(-82, -256, 152), Point3(-84, -256, 161)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-82, -256, 152), Point3(-72, -256, 130), Point3(-75, -256, 141)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-72, -256, 130), Point3(-68, -256, 122), Point3(-68, -256, 126)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-68, -256, 122), Point3(-58, -256, 108), Point3(-61, -256, 115)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-58, -256, 108), Point3(-46, -256, 94), Point3(-50, -256, 101)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-46, -256, 94), Point3(-42, -256, 86), Point3(-42, -256, 90)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-42, -256, 86), Point3(-32, -256, 64), Point3(-35, -256, 75)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-32, -256, 64), Point3(-24, -256, 52), Point3(-26, -256, 58)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-24, -256, 52), Point3(-16, -256, 42), Point3(-18, -256, 47)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-16, -256, 42), Point3(-2, -256, 28), Point3(-7, -256, 35)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-2, -256, 28), Point3(6, -256, 20), Point3(4, -256, 24)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(6, -256, 20), Point3(20, -256, 6), Point3(15, -256, 13)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(20, -256, 6), Point3(28, -256, -2), Point3(26, -256, 2)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(28, -256, -2), Point3(42, -256, -16), Point3(37, -256, -9)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(42, -256, -16), Point3(54, -256, -24), Point3(50, -256, -20)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(54, -256, -24), Point3(64, -256, -32), Point3(61, -256, -28)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(64, -256, -32), Point3(86, -256, -44), Point3(77, -256, -38)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(378, -256, -354), Point3(394, -256, -370), Point3(388, -256, -362)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(372, -256, -348), Point3(378, -256, -354), Point3(377, -256, -351)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(354, -256, -332), Point3(372, -256, -348), Point3(365, -256, -340)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(20, -256, -232), Point3(38, -256, -222), Point3(31, -256, -227)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(230, -256, -134), Point3(240, -256, -146), Point3(237, -256, -140)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(174, -256, -104), Point3(196, -256, -106), Point3(187, -256, -105)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(160, -256, -112), Point3(174, -256, -104), Point3(169, -256, -108)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(152, -256, -116), Point3(160, -256, -112), Point3(158, -256, -114)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(130, -256, -132), Point3(152, -256, -116), Point3(143, -256, -124)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-200, -256, 300), Point3(-178, -256, 286), Point3(-187, -256, 293)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(42, -256, -220), Point3(56, -256, -200), Point3(51, -256, -210)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(56, -256, -200), Point3(64, -256, -194), Point3(62, -256, -197)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(64, -256, -194), Point3(78, -256, -178), Point3(73, -256, -186)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(78, -256, -178), Point3(86, -256, -170), Point3(84, -256, -174)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(86, -256, -170), Point3(102, -256, -156), Point3(96, -256, -163)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(102, -256, -156), Point3(108, -256, -150), Point3(107, -256, -153)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(108, -256, -150), Point3(128, -256, -134), Point3(120, -256, -142)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-110, -256, 218), Point3(-100, -256, 196), Point3(-103, -256, 207)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(240, -256, -146), Point3(248, -256, -156), Point3(246, -256, -151)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(248, -256, -156), Point3(258, -256, -178), Point3(255, -256, -167)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(90, -256, -46), Point3(108, -256, -54), Point3(101, -256, -50)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(96, -256, -112), Point3(108, -256, -100), Point3(104, -256, -106)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(108, -256, -100), Point3(116, -256, -90), Point3(114, -256, -95)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(116, -256, -90), Point3(130, -256, -70), Point3(125, -256, -80)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(306, -256, -250), Point3(318, -256, -266), Point3(314, -256, -258)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(318, -256, -266), Point3(328, -256, -280), Point3(325, -256, -273)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(328, -256, -280), Point3(332, -256, -288), Point3(332, -256, -284)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(332, -256, -288), Point3(342, -256, -310), Point3(339, -256, -299)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(342, -256, -310), Point3(350, -256, -326), Point3(348, -256, -318)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-222, -256, 310), Point3(-214, -256, 306), Point3(-216, -256, 308)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-214, -256, 306), Point3(-200, -256, 300), Point3(-205, -256, 303)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(36, -256, -156), Point3(42, -256, -150), Point3(41, -256, -153)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(42, -256, -150), Point3(64, -256, -138), Point3(55, -256, -144)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-372, -256, 394), Point3(-354, -256, 384), Point3(-361, -256, 389)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-174, -256, 284), Point3(-156, -256, 272), Point3(-163, -256, 278)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(12, -256, -178), Point3(20, -256, -170), Point3(18, -256, -174)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(20, -256, -170), Point3(36, -256, -156), Point3(30, -256, -163)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(66, -256, -134), Point3(86, -256, -122), Point3(78, -256, -128)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(86, -256, -122), Point3(96, -256, -112), Point3(93, -256, -117)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-134, -256, 252), Point3(-124, -256, 240), Point3(-127, -256, 246)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-124, -256, 240), Point3(-112, -256, 220), Point3(-116, -256, 230)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-266, -256, 334), Point3(-254, -256, 328), Point3(-258, -256, 331)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-254, -256, 328), Point3(-244, -256, 322), Point3(-247, -256, 325)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-244, -256, 322), Point3(-222, -256, 310), Point3(-231, -256, 316)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-438, -256, 438), Point3(-420, -256, 420), Point3(-427, -256, 429)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-100, -256, 196), Point3(-92, -256, 174), Point3(-94, -256, 185)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(420, -256, -398), Point3(436, -256, -420), Point3(430, -256, -409)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-398, -256, 406), Point3(-376, -256, 396), Point3(-385, -256, 401)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(400, -256, -376), Point3(416, -256, -394), Point3(410, -256, -385)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(394, -256, -370), Point3(400, -256, -376), Point3(399, -256, -373)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-288, -256, 344), Point3(-266, -256, 334), Point3(-275, -256, 339)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(108, -256, -54), Point3(130, -256, -66), Point3(121, -256, -60)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(-416, -256, 416), Point3(-398, -256, 406), Point3(-405, -256, 411)), 92, 102, 118, 14), 5, 11, 2), // Stone-256
    Path(Paint(Triangle(Point3(372, -240, -338), Point3(390, -240, -354), Point3(383, -240, -346)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-90, -240, 186), Point3(-84, -240, 174), Point3(-85, -240, 180)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-84, -240, 174), Point3(-76, -240, 152), Point3(-78, -240, 163)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-76, -240, 152), Point3(-68, -240, 138), Point3(-70, -240, 145)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-68, -240, 138), Point3(-64, -240, 130), Point3(-64, -240, 134)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-64, -240, 130), Point3(-48, -240, 108), Point3(-54, -240, 119)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-200, -240, 306), Point3(-178, -240, 292), Point3(-187, -240, 299)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-178, -240, 292), Point3(-164, -240, 284), Point3(-169, -240, 288)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-164, -240, 284), Point3(-156, -240, 278), Point3(-158, -240, 281)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(68, -240, -24), Point3(86, -240, -36), Point3(79, -240, -30)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-394, -240, 416), Point3(-376, -240, 406), Point3(-383, -240, 411)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(254, -240, -156), Point3(262, -240, -170), Point3(260, -240, -163)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(240, -240, -138), Point3(254, -240, -156), Point3(249, -240, -147)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(20, -240, -174), Point3(40, -240, -156), Point3(32, -240, -165)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(74, -240, -178), Point3(86, -240, -168), Point3(82, -240, -173)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(86, -240, -168), Point3(100, -240, -156), Point3(95, -240, -162)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(100, -240, -156), Point3(108, -240, -148), Point3(106, -240, -152)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(108, -240, -148), Point3(126, -240, -134), Point3(119, -240, -141)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-112, -240, 230), Point3(-104, -240, 218), Point3(-106, -240, 224)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-104, -240, 218), Point3(-94, -240, 196), Point3(-97, -240, 207)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-94, -240, 196), Point3(-90, -240, 186), Point3(-90, -240, 191)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(42, -240, -6), Point3(64, -240, -22), Point3(55, -240, -14)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-354, -240, 392), Point3(-332, -240, 380), Point3(-341, -240, 386)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-118, -240, 240), Point3(-112, -240, 230), Point3(-113, -240, 235)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(64, -240, -142), Point3(72, -240, -134), Point3(70, -240, -138)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(42, -240, -154), Point3(64, -240, -142), Point3(55, -240, -148)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(416, -240, -382), Point3(430, -240, -398), Point3(425, -240, -390)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(430, -240, -398), Point3(438, -240, -408), Point3(436, -240, -403)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-2, -240, 38), Point3(16, -240, 20), Point3(9, -240, 29)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-242, -240, 328), Point3(-222, -240, 318), Point3(-230, -240, 323)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(64, -240, -190), Point3(74, -240, -178), Point3(71, -240, -184)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(42, -240, -214), Point3(52, -240, -200), Point3(49, -240, -207)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(52, -240, -200), Point3(64, -240, -190), Point3(60, -240, -195)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(130, -240, -130), Point3(152, -240, -114), Point3(143, -240, -122)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-418, -240, 438), Point3(-398, -240, 418), Point3(-406, -240, 428)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(328, -240, -268), Point3(340, -240, -288), Point3(336, -240, -278)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(340, -240, -288), Point3(350, -240, -310), Point3(347, -240, -299)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(350, -240, -310), Point3(364, -240, -332), Point3(359, -240, -321)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(364, -240, -332), Point3(372, -240, -338), Point3(370, -240, -335)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(266, -240, -178), Point3(280, -240, -200), Point3(275, -240, -189)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(262, -240, -170), Point3(266, -240, -178), Point3(266, -240, -174)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(130, -240, -58), Point3(134, -240, -68), Point3(134, -240, -63)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(86, -240, -124), Point3(98, -240, -112), Point3(94, -240, -118)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(72, -240, -134), Point3(86, -240, -124), Point3(81, -240, -129)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-46, -240, 106), Point3(-34, -240, 86), Point3(-38, -240, 96)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-34, -240, 86), Point3(-24, -240, 66), Point3(-27, -240, 76)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(98, -240, -112), Point3(108, -240, -102), Point3(105, -240, -107)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(108, -240, -102), Point3(120, -240, -90), Point3(116, -240, -96)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(120, -240, -90), Point3(130, -240, -74), Point3(127, -240, -82)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-222, -240, 318), Point3(-202, -240, 306), Point3(-210, -240, 312)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-22, -240, 64), Point3(-6, -240, 42), Point3(-12, -240, 53)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(218, -240, -116), Point3(238, -240, -134), Point3(230, -240, -125)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(108, -240, -46), Point3(130, -240, -58), Point3(121, -240, -52)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-266, -240, 340), Point3(-244, -240, 330), Point3(-253, -240, 335)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(394, -240, -358), Point3(412, -240, -376), Point3(405, -240, -367)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(20, -240, 16), Point3(38, -240, -2), Point3(31, -240, 7)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-376, -240, 406), Point3(-356, -240, 394), Point3(-364, -240, 400)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(86, -240, -36), Point3(106, -240, -46), Point3(98, -240, -41)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(22, -240, -222), Point3(42, -240, -214), Point3(34, -240, -218)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(156, -240, -112), Point3(174, -240, -102), Point3(167, -240, -107)), 92, 102, 118, 14), 4, 10, 2), // Stone-240
    Path(Paint(Triangle(Point3(-354, -224, 402), Point3(-342, -224, 394), Point3(-346, -224, 398)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-342, -224, 394), Point3(-332, -224, 388), Point3(-335, -224, 391)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(72, -224, -178), Point3(86, -224, -166), Point3(81, -224, -172)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(86, -224, -166), Point3(96, -224, -156), Point3(93, -224, -161)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(96, -224, -156), Point3(108, -224, -146), Point3(104, -224, -151)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(108, -224, -146), Point3(122, -224, -134), Point3(117, -224, -140)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(122, -224, -134), Point3(130, -224, -128), Point3(128, -224, -131)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(130, -224, -128), Point3(152, -224, -112), Point3(143, -224, -120)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(152, -224, -112), Point3(174, -224, -98), Point3(165, -224, -105)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-190, -224, 306), Point3(-178, -224, 298), Point3(-182, -224, 302)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-200, -224, 312), Point3(-190, -224, 306), Point3(-193, -224, 309)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-222, -224, 324), Point3(-200, -224, 312), Point3(-209, -224, 318)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-230, -224, 328), Point3(-222, -224, 324), Point3(-224, -224, 326)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-244, -224, 336), Point3(-230, -224, 328), Point3(-235, -224, 332)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-266, -224, 348), Point3(-244, -224, 336), Point3(-253, -224, 342)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(8, -224, -200), Point3(20, -224, -178), Point3(16, -224, -189)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(20, -224, -178), Point3(42, -224, -168), Point3(33, -224, -173)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(42, -224, -168), Point3(48, -224, -156), Point3(47, -224, -162)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(48, -224, -156), Point3(64, -224, -148), Point3(58, -224, -152)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(64, -224, -148), Point3(78, -224, -134), Point3(73, -224, -141)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(78, -224, -134), Point3(86, -224, -128), Point3(84, -224, -131)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(86, -224, -128), Point3(102, -224, -112), Point3(96, -224, -120)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(102, -224, -112), Point3(108, -224, -106), Point3(107, -224, -109)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(108, -224, -106), Point3(122, -224, -90), Point3(117, -224, -98)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(122, -224, -90), Point3(130, -224, -78), Point3(128, -224, -84)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(130, -224, -78), Point3(136, -224, -68), Point3(135, -224, -73)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(130, -224, -50), Point3(136, -224, -68), Point3(135, -224, -59)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(122, -224, -46), Point3(130, -224, -50), Point3(128, -224, -48)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(108, -224, -40), Point3(122, -224, -46), Point3(117, -224, -43)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(86, -224, -28), Point3(108, -224, -40), Point3(99, -224, -34)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(376, -224, -332), Point3(394, -224, -348), Point3(387, -224, -340)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(350, -224, -294), Point3(358, -224, -310), Point3(356, -224, -302)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(358, -224, -310), Point3(372, -224, -328), Point3(367, -224, -319)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-68, -224, 152), Point3(-54, -224, 130), Point3(-59, -224, 141)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-78, -224, 174), Point3(-68, -224, 152), Point3(-71, -224, 163)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
  ]
}

fn land_4() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(-88, -224, 196), Point3(-78, -224, 174), Point3(-81, -224, 185)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(20, -224, -210), Point3(42, -224, -206), Point3(33, -224, -208)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(416, -224, -370), Point3(422, -224, -376), Point3(421, -224, -373)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(422, -224, -376), Point3(438, -224, -396), Point3(432, -224, -386)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-24, -224, 80), Point3(-14, -224, 64), Point3(-17, -224, 72)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-14, -224, 64), Point3(-2, -224, 50), Point3(-6, -224, 57)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-2, -224, 50), Point3(4, -224, 42), Point3(3, -224, 46)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(4, -224, 42), Point3(20, -224, 26), Point3(14, -224, 34)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(20, -224, 26), Point3(26, -224, 20), Point3(25, -224, 23)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(26, -224, 20), Point3(42, -224, 4), Point3(36, -224, 12)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(42, -224, 4), Point3(48, -224, -2), Point3(47, -224, 1)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(48, -224, -2), Point3(64, -224, -14), Point3(58, -224, -8)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(64, -224, -14), Point3(80, -224, -24), Point3(74, -224, -19)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-376, -224, 416), Point3(-354, -224, 402), Point3(-363, -224, 409)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(246, -224, -134), Point3(262, -224, -156), Point3(256, -224, -145)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(240, -224, -128), Point3(246, -224, -134), Point3(245, -224, -131)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-46, -224, 118), Point3(-40, -224, 108), Point3(-41, -224, 113)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-40, -224, 108), Point3(-28, -224, 86), Point3(-32, -224, 97)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(328, -224, -256), Point3(334, -224, -266), Point3(333, -224, -261)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(334, -224, -266), Point3(346, -224, -288), Point3(342, -224, -277)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-112, -224, 240), Point3(-98, -224, 218), Point3(-103, -224, 229)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(274, -224, -178), Point3(284, -224, -194), Point3(281, -224, -186)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(262, -224, -156), Point3(274, -224, -178), Point3(270, -224, -167)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-98, -224, 218), Point3(-90, -224, 200), Point3(-92, -224, 209)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-54, -224, 130), Point3(-46, -224, 118), Point3(-48, -224, 124)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(400, -224, -354), Point3(416, -224, -370), Point3(410, -224, -362)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(394, -224, -348), Point3(400, -224, -354), Point3(399, -224, -351)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-398, -224, 434), Point3(-378, -224, 416), Point3(-386, -224, 425)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-288, -224, 360), Point3(-270, -224, 350), Point3(-277, -224, 355)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(-178, -224, 298), Point3(-156, -224, 284), Point3(-165, -224, 291)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(46, -224, -200), Point3(64, -224, -188), Point3(57, -224, -194)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(64, -224, -188), Point3(72, -224, -178), Point3(70, -224, -183)), 92, 102, 118, 14), 4, 10, 2), // Stone-224
    Path(Paint(Triangle(Point3(430, -208, -376), Point3(438, -208, -384), Point3(436, -208, -380)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(416, -208, -360), Point3(430, -208, -376), Point3(425, -208, -368)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(410, -208, -354), Point3(416, -208, -360), Point3(415, -208, -357)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(394, -208, -340), Point3(410, -208, -354), Point3(404, -208, -347)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(386, -208, -332), Point3(394, -208, -340), Point3(392, -208, -336)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(372, -208, -316), Point3(386, -208, -332), Point3(381, -208, -324)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-156, -208, 290), Point3(-146, -208, 284), Point3(-149, -208, 287)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-122, -208, 262), Point3(-112, -208, 250), Point3(-115, -208, 256)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-112, -208, 250), Point3(-106, -208, 240), Point3(-107, -208, 245)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-106, -208, 240), Point3(-92, -208, 218), Point3(-97, -208, 229)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(14, -208, 42), Point3(20, -208, 36), Point3(19, -208, 39)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-2, -208, 60), Point3(14, -208, 42), Point3(8, -208, 51)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(354, -208, -288), Point3(368, -208, -310), Point3(363, -208, -299)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(42, -208, -198), Point3(46, -208, -178), Point3(46, -208, -188)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(42, -208, 14), Point3(60, -208, -2), Point3(53, -208, 6)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-20, -208, 86), Point3(-6, -208, 64), Point3(-11, -208, 75)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(70, -208, -178), Point3(86, -208, -164), Point3(80, -208, -171)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(86, -208, -164), Point3(94, -208, -156), Point3(92, -208, -160)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(94, -208, -156), Point3(108, -208, -144), Point3(103, -208, -150)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(108, -208, -144), Point3(120, -208, -134), Point3(116, -208, -139)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(120, -208, -134), Point3(130, -208, -126), Point3(127, -208, -130)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(130, -208, -126), Point3(148, -208, -112), Point3(141, -208, -119)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(284, -208, -180), Point3(298, -208, -200), Point3(293, -208, -190)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-362, -208, 416), Point3(-354, -208, 410), Point3(-356, -208, 413)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-376, -208, 428), Point3(-362, -208, 416), Point3(-367, -208, 422)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-388, -208, 438), Point3(-376, -208, 428), Point3(-380, -208, 433)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-34, -208, 108), Point3(-24, -208, 92), Point3(-27, -208, 100)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-46, -208, 130), Point3(-34, -208, 108), Point3(-38, -208, 119)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-60, -208, 152), Point3(-46, -208, 130), Point3(-51, -208, 141)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-68, -208, 168), Point3(-60, -208, 152), Point3(-62, -208, 160)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(124, -208, -90), Point3(130, -208, -82), Point3(129, -208, -86)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(130, -208, -82), Point3(140, -208, -68), Point3(137, -208, -75)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(136, -208, -46), Point3(140, -208, -68), Point3(140, -208, -57)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-82, -208, 196), Point3(-72, -208, 174), Point3(-75, -208, 185)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-90, -208, 212), Point3(-82, -208, 196), Point3(-84, -208, 204)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-244, -208, 342), Point3(-222, -208, 330), Point3(-231, -208, 336)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-296, -208, 372), Point3(-288, -208, 366), Point3(-290, -208, 369)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-310, -208, 382), Point3(-296, -208, 372), Point3(-301, -208, 377)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-330, -208, 394), Point3(-310, -208, 382), Point3(-318, -208, 388)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(46, -208, -178), Point3(60, -208, -156), Point3(55, -208, -167)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(94, -208, -24), Point3(108, -208, -32), Point3(103, -208, -28)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(86, -208, -20), Point3(94, -208, -24), Point3(92, -208, -22)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(64, -208, -6), Point3(86, -208, -20), Point3(77, -208, -13)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(270, -208, -156), Point3(282, -208, -178), Point3(278, -208, -167)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(262, -208, -146), Point3(270, -208, -156), Point3(268, -208, -151)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(254, -208, -134), Point3(262, -208, -146), Point3(260, -208, -140)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(240, -208, -120), Point3(254, -208, -134), Point3(249, -208, -127)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-258, -208, 350), Point3(-244, -208, 342), Point3(-249, -208, 346)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-266, -208, 354), Point3(-258, -208, 350), Point3(-260, -208, 352)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-288, -208, 366), Point3(-266, -208, 354), Point3(-275, -208, 360)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(42, -208, -200), Point3(64, -208, -184), Point3(55, -208, -192)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(64, -208, -184), Point3(70, -208, -178), Point3(69, -208, -181)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-178, -208, 304), Point3(-156, -208, 290), Point3(-165, -208, 297)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(152, -208, -110), Point3(174, -208, -96), Point3(165, -208, -103)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(174, -208, -96), Point3(192, -208, -90), Point3(185, -208, -93)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-200, -208, 318), Point3(-180, -208, 306), Point3(-188, -208, 312)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(108, -208, -108), Point3(124, -208, -90), Point3(118, -208, -99)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-354, -208, 410), Point3(-332, -208, 396), Point3(-341, -208, 403)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(108, -208, -32), Point3(130, -208, -42), Point3(121, -208, -37)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-218, -208, 328), Point3(-200, -208, 318), Point3(-207, -208, 323)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(64, -208, -154), Point3(82, -208, -134), Point3(75, -208, -144)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(86, -208, -132), Point3(104, -208, -112), Point3(97, -208, -122)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(36, -208, 20), Point3(42, -208, 14), Point3(41, -208, 17)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(20, -208, 36), Point3(36, -208, 20), Point3(30, -208, 28)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(342, -208, -266), Point3(350, -208, -282), Point3(348, -208, -274)), 92, 102, 118, 14), 4, 10, 2), // Stone-208
    Path(Paint(Triangle(Point3(-134, -192, 280), Point3(-116, -192, 262), Point3(-123, -192, 271)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-244, -192, 350), Point3(-222, -192, 336), Point3(-231, -192, 343)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-222, -192, 336), Point3(-206, -192, 328), Point3(-212, -192, 332)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-286, -192, 372), Point3(-266, -192, 360), Point3(-274, -192, 366)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-178, -192, 312), Point3(-170, -192, 306), Point3(-172, -192, 309)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-170, -192, 306), Point3(-156, -192, 298), Point3(-161, -192, 302)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-156, -192, 298), Point3(-138, -192, 284), Point3(-145, -192, 291)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(108, -192, -24), Point3(130, -192, -36), Point3(121, -192, -30)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(130, -192, -36), Point3(146, -192, -46), Point3(140, -192, -41)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(142, -192, -68), Point3(146, -192, -46), Point3(146, -192, -57)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(130, -192, -86), Point3(142, -192, -68), Point3(138, -192, -77)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(292, -192, -178), Point3(306, -192, -198), Point3(301, -192, -188)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(284, -192, -166), Point3(292, -192, -178), Point3(290, -192, -172)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(278, -192, -156), Point3(284, -192, -166), Point3(283, -192, -161)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(262, -192, -134), Point3(278, -192, -156), Point3(272, -192, -145)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(240, -192, -112), Point3(262, -192, -134), Point3(253, -192, -123)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-46, -192, 144), Point3(-38, -192, 130), Point3(-40, -192, 137)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-38, -192, 130), Point3(-26, -192, 108), Point3(-30, -192, 119)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(130, -192, -124), Point3(146, -192, -112), Point3(140, -192, -118)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(4, -192, 64), Point3(20, -192, 46), Point3(14, -192, 55)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-2, -192, 70), Point3(4, -192, 64), Point3(3, -192, 67)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-12, -192, 86), Point3(-2, -192, 70), Point3(-5, -192, 78)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-24, -192, 104), Point3(-12, -192, 86), Point3(-16, -192, 95)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-68, -192, 182), Point3(-64, -192, 174), Point3(-64, -192, 178)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-64, -192, 174), Point3(-52, -192, 152), Point3(-56, -192, 163)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-52, -192, 152), Point3(-46, -192, 144), Point3(-47, -192, 148)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(108, -192, -142), Point3(118, -192, -134), Point3(115, -192, -138)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(118, -192, -134), Point3(130, -192, -124), Point3(126, -192, -129)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(88, -192, -134), Point3(108, -192, -112), Point3(100, -192, -123)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(108, -192, -112), Point3(128, -192, -90), Point3(120, -192, -101)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-112, -192, 258), Point3(-98, -192, 240), Point3(-103, -192, 249)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-98, -192, 240), Point3(-90, -192, 224), Point3(-92, -192, 232)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(56, -192, -178), Point3(64, -192, -180), Point3(62, -192, -179)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(56, -192, -178), Point3(64, -192, -166), Point3(62, -192, -172)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(64, -192, -166), Point3(68, -192, -156), Point3(68, -192, -161)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(68, -192, -156), Point3(86, -192, -136), Point3(79, -192, -146)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(66, -192, -178), Point3(86, -192, -162), Point3(78, -192, -170)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(86, -192, -162), Point3(92, -192, -156), Point3(91, -192, -159)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(92, -192, -156), Point3(108, -192, -142), Point3(102, -192, -149)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(46, -192, 20), Point3(64, -192, 2), Point3(57, -192, 11)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(24, -192, 42), Point3(42, -192, 24), Point3(35, -192, 33)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(152, -192, -108), Point3(174, -192, -94), Point3(165, -192, -101)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(174, -192, -94), Point3(184, -192, -90), Point3(181, -192, -92)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(184, -192, -90), Point3(196, -192, -84), Point3(192, -192, -87)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(362, -192, -288), Point3(372, -192, -304), Point3(369, -192, -296)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(350, -192, -270), Point3(362, -192, -288), Point3(358, -192, -279)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-266, -192, 360), Point3(-244, -192, 350), Point3(-253, -192, 355)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-348, -192, 416), Point3(-332, -192, 404), Point3(-338, -192, 410)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(376, -192, -310), Point3(394, -192, -330), Point3(387, -192, -320)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(418, -192, -354), Point3(438, -192, -374), Point3(430, -192, -364)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-318, -192, 394), Point3(-310, -192, 388), Point3(-312, -192, 391)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-332, -192, 404), Point3(-318, -192, 394), Point3(-323, -192, 399)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-200, -192, 324), Point3(-178, -192, 312), Point3(-187, -192, 318)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(86, -192, -12), Point3(108, -192, -24), Point3(99, -192, -18)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(70, -192, -2), Point3(86, -192, -12), Point3(80, -192, -7)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(396, -192, -332), Point3(416, -192, -352), Point3(408, -192, -342)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-74, -192, 196), Point3(-68, -192, 182), Point3(-69, -192, 189)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-86, -192, 218), Point3(-74, -192, 196), Point3(-78, -192, 207)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(218, -192, -94), Point3(238, -192, -112), Point3(230, -192, -103)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-310, -192, 388), Point3(-288, -192, 374), Point3(-297, -192, 381)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(-376, -192, 438), Point3(-354, -192, 420), Point3(-363, -192, 429)), 92, 102, 118, 14), 3, 9, 2), // Stone-192
    Path(Paint(Triangle(Point3(146, -176, -68), Point3(152, -176, -50), Point3(151, -176, -59)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(74, -176, -156), Point3(86, -176, -160), Point3(82, -176, -158)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(74, -176, -156), Point3(86, -176, -144), Point3(82, -176, -150)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(86, -176, -144), Point3(92, -176, -134), Point3(91, -176, -139)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(92, -176, -134), Point3(108, -176, -116), Point3(102, -176, -125)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(130, -176, -30), Point3(152, -176, -42), Point3(143, -176, -36)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(56, -176, 20), Point3(64, -176, 12), Point3(62, -176, 16)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(42, -176, 34), Point3(56, -176, 20), Point3(51, -176, 27)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(34, -176, 42), Point3(42, -176, 34), Point3(40, -176, 38)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(20, -176, 56), Point3(34, -176, 42), Point3(29, -176, 49)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(14, -176, 64), Point3(20, -176, 56), Point3(19, -176, 60)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-2, -176, 82), Point3(14, -176, 64), Point3(8, -176, 73)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-130, -176, 284), Point3(-112, -176, 266), Point3(-119, -176, 275)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-222, -176, 344), Point3(-200, -176, 330), Point3(-209, -176, 337)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(270, -176, -134), Point3(284, -176, -152), Point3(279, -176, -143)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(262, -176, -126), Point3(270, -176, -134), Point3(268, -176, -130)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(248, -176, -112), Point3(262, -176, -126), Point3(257, -176, -119)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(240, -176, -104), Point3(248, -176, -112), Point3(246, -176, -108)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(428, -176, -354), Point3(438, -176, -366), Point3(435, -176, -360)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(416, -176, -342), Point3(428, -176, -354), Point3(424, -176, -348)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(406, -176, -332), Point3(416, -176, -342), Point3(413, -176, -337)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(394, -176, -320), Point3(406, -176, -332), Point3(402, -176, -326)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(384, -176, -310), Point3(394, -176, -320), Point3(391, -176, -315)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(372, -176, -292), Point3(384, -176, -310), Point3(380, -176, -301)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(342, -176, -244), Point3(350, -176, -258), Point3(348, -176, -251)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-288, -176, 382), Point3(-274, -176, 372), Point3(-279, -176, 377)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-274, -176, 372), Point3(-266, -176, 368), Point3(-268, -176, 370)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-266, -176, 368), Point3(-244, -176, 356), Point3(-253, -176, 362)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-244, -176, 356), Point3(-234, -176, 350), Point3(-237, -176, 353)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-234, -176, 350), Point3(-222, -176, 344), Point3(-226, -176, 347)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(112, -176, -112), Point3(130, -176, -90), Point3(123, -176, -101)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(130, -176, -90), Point3(146, -176, -68), Point3(140, -176, -79)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(108, -176, -142), Point3(116, -176, -134), Point3(114, -176, -138)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(116, -176, -134), Point3(130, -176, -122), Point3(125, -176, -128)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(130, -176, -122), Point3(144, -176, -112), Point3(139, -176, -117)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(144, -176, -112), Point3(152, -176, -104), Point3(150, -176, -108)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(152, -176, -104), Point3(174, -176, -92), Point3(165, -176, -98)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(120, -176, -24), Point3(130, -176, -30), Point3(127, -176, -27)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(108, -176, -16), Point3(120, -176, -24), Point3(116, -176, -20)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(86, -176, -4), Point3(108, -176, -16), Point3(99, -176, -10)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-178, -176, 318), Point3(-160, -176, 306), Point3(-167, -176, 312)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-24, -176, 116), Point3(-20, -176, 108), Point3(-20, -176, 112)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-20, -176, 108), Point3(-4, -176, 86), Point3(-10, -176, 97)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(90, -176, -156), Point3(108, -176, -142), Point3(101, -176, -149)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(300, -176, -178), Point3(306, -176, -186), Point3(305, -176, -182)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(286, -176, -156), Point3(300, -176, -178), Point3(295, -176, -167)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-80, -176, 218), Point3(-68, -176, 196), Point3(-72, -176, 207)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-90, -176, 236), Point3(-80, -176, 218), Point3(-83, -176, 227)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(178, -176, -90), Point3(196, -176, -82), Point3(189, -176, -86)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-44, -176, 152), Point3(-32, -176, 130), Point3(-36, -176, 141)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-56, -176, 174), Point3(-46, -176, 158), Point3(-49, -176, 166)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-68, -176, 196), Point3(-56, -176, 174), Point3(-60, -176, 185)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(350, -176, -258), Point3(356, -176, -266), Point3(355, -176, -262)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(356, -176, -266), Point3(370, -176, -288), Point3(365, -176, -277)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-156, -176, 304), Point3(-134, -176, 288), Point3(-143, -176, 296)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-354, -176, 430), Point3(-338, -176, 416), Point3(-344, -176, 423)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(64, -176, 12), Point3(82, -176, -2), Point3(75, -176, 5)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-108, -176, 262), Point3(-92, -176, 240), Point3(-98, -176, 251)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-362, -176, 438), Point3(-354, -176, 430), Point3(-356, -176, 434)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-196, -176, 328), Point3(-178, -176, 318), Point3(-185, -176, 323)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-308, -176, 394), Point3(-288, -176, 382), Point3(-296, -176, 388)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-32, -176, 130), Point3(-24, -176, 116), Point3(-26, -176, 123)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
  ]
}

fn land_5() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(-332, -176, 412), Point3(-310, -176, 396), Point3(-319, -176, 404)), 92, 102, 118, 14), 3, 9, 2), // Stone-176
    Path(Paint(Triangle(Point3(-222, -160, 350), Point3(-200, -160, 338), Point3(-209, -160, 344)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-244, -160, 362), Point3(-222, -160, 350), Point3(-231, -160, 356)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-262, -160, 372), Point3(-244, -160, 362), Point3(-251, -160, 367)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(240, -160, -96), Point3(258, -160, -112), Point3(251, -160, -104)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(362, -160, -266), Point3(372, -160, -280), Point3(369, -160, -273)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(350, -160, -246), Point3(362, -160, -266), Point3(358, -160, -256)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-150, -160, 306), Point3(-134, -160, 294), Point3(-140, -160, 300)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(152, -160, -58), Point3(158, -160, -46), Point3(157, -160, -52)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(148, -160, -68), Point3(152, -160, -58), Point3(152, -160, -63)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(134, -160, -90), Point3(148, -160, -68), Point3(143, -160, -79)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(134, -160, -24), Point3(152, -160, -36), Point3(145, -160, -30)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(86, -160, -150), Point3(96, -160, -134), Point3(93, -160, -142)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(80, -160, -156), Point3(86, -160, -150), Point3(85, -160, -153)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-310, -160, 404), Point3(-296, -160, 394), Point3(-301, -160, 399)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-296, -160, 394), Point3(-288, -160, 388), Point3(-290, -160, 391)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-288, -160, 388), Point3(-266, -160, 374), Point3(-275, -160, 381)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-12, -160, 108), Point3(-2, -160, 92), Point3(-5, -160, 100)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-24, -160, 128), Point3(-12, -160, 108), Point3(-16, -160, 118)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(108, -160, -140), Point3(114, -160, -134), Point3(113, -160, -137)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(114, -160, -134), Point3(130, -160, -120), Point3(124, -160, -127)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(130, -160, -120), Point3(142, -160, -112), Point3(138, -160, -116)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(142, -160, -112), Point3(152, -160, -102), Point3(149, -160, -107)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(152, -160, -102), Point3(172, -160, -90), Point3(164, -160, -96)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-86, -160, 240), Point3(-72, -160, 218), Point3(-77, -160, 229)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(310, -160, -178), Point3(326, -160, -200), Point3(320, -160, -189)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-122, -160, 284), Point3(-112, -160, 274), Point3(-115, -160, 279)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-134, -160, 294), Point3(-122, -160, 284), Point3(-126, -160, 289)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-72, -160, 218), Point3(-68, -160, 210), Point3(-68, -160, 214)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(394, -160, -310), Point3(416, -160, -332), Point3(407, -160, -321)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(378, -160, -288), Point3(394, -160, -310), Point3(388, -160, -299)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(372, -160, -280), Point3(378, -160, -288), Point3(377, -160, -284)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(96, -160, -134), Point3(108, -160, -122), Point3(104, -160, -128)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(108, -160, -122), Point3(116, -160, -112), Point3(114, -160, -117)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(116, -160, -112), Point3(130, -160, -94), Point3(125, -160, -103)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-68, -160, 210), Point3(-60, -160, 196), Point3(-62, -160, 203)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-60, -160, 196), Point3(-48, -160, 174), Point3(-52, -160, 185)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(24, -160, 64), Point3(42, -160, 44), Point3(35, -160, 54)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(338, -160, -222), Point3(350, -160, -244), Point3(346, -160, -233)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(262, -160, -116), Point3(280, -160, -134), Point3(273, -160, -125)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(174, -160, -88), Point3(196, -160, -78), Point3(187, -160, -83)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(232, -160, -90), Point3(240, -160, -96), Point3(238, -160, -93)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(96, -160, -2), Point3(108, -160, -10), Point3(104, -160, -6)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(86, -160, 4), Point3(96, -160, -2), Point3(93, -160, 1)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(64, -160, 20), Point3(86, -160, 4), Point3(77, -160, 12)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(44, -160, 42), Point3(64, -160, 20), Point3(56, -160, 31)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(152, -160, -36), Point3(158, -160, -46), Point3(157, -160, -41)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(108, -160, -10), Point3(130, -160, -22), Point3(121, -160, -16)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-178, -160, 324), Point3(-156, -160, 310), Point3(-165, -160, 317)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-112, -160, 274), Point3(-102, -160, 262), Point3(-105, -160, 268)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-102, -160, 262), Point3(-90, -160, 246), Point3(-94, -160, 254)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(416, -160, -332), Point3(436, -160, -354), Point3(428, -160, -343)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-46, -160, 170), Point3(-36, -160, 152), Point3(-39, -160, 161)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-36, -160, 152), Point3(-24, -160, 130), Point3(-28, -160, 141)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(294, -160, -156), Point3(306, -160, -172), Point3(302, -160, -164)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(284, -160, -140), Point3(294, -160, -156), Point3(291, -160, -148)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-332, -160, 422), Point3(-326, -160, 416), Point3(-327, -160, 419)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-326, -160, 416), Point3(-310, -160, 404), Point3(-316, -160, 410)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-350, -160, 438), Point3(-332, -160, 422), Point3(-339, -160, 430)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-2, -160, 92), Point3(4, -160, 86), Point3(3, -160, 89)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(4, -160, 86), Point3(20, -160, 68), Point3(14, -160, 77)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-200, -160, 338), Point3(-184, -160, 328), Point3(-190, -160, 333)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(88, -160, -156), Point3(108, -160, -140), Point3(100, -160, -148)), 92, 102, 118, 14), 3, 9, 2), // Stone-160
    Path(Paint(Triangle(Point3(-200, -144, 344), Point3(-178, -144, 332), Point3(-187, -144, 338)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(404, -144, -310), Point3(416, -144, -324), Point3(412, -144, -317)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(394, -144, -300), Point3(404, -144, -310), Point3(401, -144, -305)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(386, -144, -288), Point3(394, -144, -300), Point3(392, -144, -294)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(372, -144, -270), Point3(386, -144, -288), Point3(381, -144, -279)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(108, -144, -126), Point3(118, -144, -112), Point3(115, -144, -119)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(100, -144, -134), Point3(108, -144, -126), Point3(106, -144, -130)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(100, -144, -134), Point3(108, -144, -138), Point3(106, -144, -136)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(130, -144, -118), Point3(138, -144, -112), Point3(136, -144, -115)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(138, -144, -112), Point3(152, -144, -100), Point3(147, -144, -106)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(152, -144, -100), Point3(168, -144, -90), Point3(162, -144, -95)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(152, -144, -68), Point3(160, -144, -46), Point3(158, -144, -57)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(136, -144, -90), Point3(152, -144, -68), Point3(146, -144, -79)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(130, -144, -98), Point3(136, -144, -90), Point3(135, -144, -94)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(118, -144, -112), Point3(130, -144, -98), Point3(126, -144, -105)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(12, -144, 86), Point3(20, -144, 76), Point3(18, -144, 81)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-2, -144, 104), Point3(12, -144, 86), Point3(7, -144, 95)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-30, -144, 152), Point3(-24, -144, 142), Point3(-25, -144, 147)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-40, -144, 174), Point3(-30, -144, 152), Point3(-33, -144, 163)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-46, -144, 184), Point3(-40, -144, 174), Point3(-41, -144, 179)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-54, -144, 196), Point3(-46, -144, 184), Point3(-48, -144, 190)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-66, -144, 218), Point3(-54, -144, 196), Point3(-58, -144, 207)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-310, -144, 412), Point3(-288, -144, 396), Point3(-297, -144, 404)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-90, -144, 254), Point3(-80, -144, 240), Point3(-83, -144, 247)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-80, -144, 240), Point3(-68, -144, 222), Point3(-72, -144, 231)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(242, -144, -90), Point3(262, -144, -108), Point3(254, -144, -99)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-266, -144, 382), Point3(-248, -144, 372), Point3(-255, -144, 377)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-172, -144, 328), Point3(-156, -144, 318), Point3(-162, -144, 323)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-156, -144, 318), Point3(-140, -144, 306), Point3(-146, -144, 312)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-94, -144, 262), Point3(-90, -144, 254), Point3(-90, -144, 258)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-112, -144, 282), Point3(-94, -144, 262), Point3(-101, -144, 272)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(32, -144, 64), Point3(42, -144, 54), Point3(39, -144, 59)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(20, -144, 76), Point3(32, -144, 64), Point3(28, -144, 70)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(424, -144, -332), Point3(438, -144, -346), Point3(433, -144, -339)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(416, -144, -324), Point3(424, -144, -332), Point3(422, -144, -328)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-286, -144, 394), Point3(-266, -144, 382), Point3(-274, -144, 388)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(332, -144, -200), Point3(344, -144, -222), Point3(340, -144, -211)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(328, -144, -192), Point3(332, -144, -200), Point3(332, -144, -196)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(318, -144, -178), Point3(328, -144, -192), Point3(325, -144, -185)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(306, -144, -160), Point3(318, -144, -178), Point3(314, -144, -169)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-134, -144, 302), Point3(-114, -144, 284), Point3(-122, -144, 293)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-244, -144, 370), Point3(-222, -144, 358), Point3(-231, -144, 364)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-222, -144, 358), Point3(-210, -144, 350), Point3(-214, -144, 354)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-210, -144, 350), Point3(-200, -144, 344), Point3(-203, -144, 347)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(288, -144, -134), Point3(304, -144, -156), Point3(298, -144, -145)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(152, -144, -28), Point3(160, -144, -46), Point3(158, -144, -37)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(112, -144, -134), Point3(130, -144, -118), Point3(123, -144, -126)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(356, -144, -244), Point3(370, -144, -266), Point3(365, -144, -255)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(350, -144, -232), Point3(356, -144, -244), Point3(355, -144, -238)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(42, -144, 54), Point3(54, -144, 42), Point3(50, -144, 48)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(54, -144, 42), Point3(64, -144, 32), Point3(61, -144, 37)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(64, -144, 32), Point3(76, -144, 20), Point3(72, -144, 26)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(76, -144, 20), Point3(86, -144, 12), Point3(83, -144, 16)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(86, -144, 12), Point3(108, -144, -2), Point3(99, -144, 5)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(108, -144, -2), Point3(130, -144, -14), Point3(121, -144, -8)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(130, -144, -14), Point3(146, -144, -24), Point3(140, -144, -19)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(218, -144, -72), Point3(240, -144, -88), Point3(231, -144, -80)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-18, -144, 130), Point3(-4, -144, 108), Point3(-9, -144, 119)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-24, -144, 142), Point3(-18, -144, 130), Point3(-19, -144, 136)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(266, -144, -112), Point3(284, -144, -130), Point3(277, -144, -121)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-332, -144, 430), Point3(-316, -144, 416), Point3(-322, -144, 423)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-340, -144, 438), Point3(-332, -144, 430), Point3(-334, -144, 434)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(174, -144, -86), Point3(196, -144, -76), Point3(187, -144, -81)), 92, 102, 118, 14), 2, 8, 2), // Stone-144
    Path(Paint(Triangle(Point3(-106, -128, 284), Point3(-90, -128, 264), Point3(-96, -128, 274)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-112, -128, 290), Point3(-106, -128, 284), Point3(-107, -128, 287)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-132, -128, 306), Point3(-112, -128, 290), Point3(-120, -128, 298)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(130, -128, -8), Point3(152, -128, -20), Point3(143, -128, -14)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(42, -128, 64), Point3(64, -128, 42), Point3(55, -128, 53)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(20, -128, 86), Point3(42, -128, 64), Point3(33, -128, 75)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(4, -128, 108), Point3(20, -128, 86), Point3(14, -128, 97)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-2, -128, 116), Point3(4, -128, 108), Point3(3, -128, 112)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-10, -128, 130), Point3(-2, -128, 116), Point3(-4, -128, 123)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-22, -128, 152), Point3(-10, -128, 130), Point3(-14, -128, 141)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(156, -128, -68), Point3(164, -128, -46), Point3(162, -128, -57)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(156, -128, -24), Point3(164, -128, -46), Point3(162, -128, -35)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(306, -128, -150), Point3(312, -128, -156), Point3(311, -128, -153)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(312, -128, -156), Point3(326, -128, -178), Point3(321, -128, -167)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(108, -128, -130), Point3(122, -128, -112), Point3(117, -128, -121)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-306, -128, 416), Point3(-288, -128, 404), Point3(-295, -128, 410)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(88, -128, 20), Point3(108, -128, 6), Point3(100, -128, 13)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-34, -128, 174), Point3(-24, -128, 154), Point3(-27, -128, 164)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-46, -128, 196), Point3(-34, -128, 174), Point3(-38, -128, 185)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-58, -128, 218), Point3(-46, -128, 196), Point3(-50, -128, 207)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-68, -128, 232), Point3(-58, -128, 218), Point3(-61, -128, 225)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-72, -128, 240), Point3(-68, -128, 232), Point3(-68, -128, 236)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-88, -128, 262), Point3(-72, -128, 240), Point3(-78, -128, 251)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(140, -128, -90), Point3(152, -128, -72), Point3(148, -128, -81)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(164, -128, -90), Point3(174, -128, -82), Point3(171, -128, -86)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(174, -128, -82), Point3(196, -128, -72), Point3(187, -128, -77)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-274, -128, 394), Point3(-266, -128, 390), Point3(-268, -128, 392)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-288, -128, 404), Point3(-274, -128, 394), Point3(-279, -128, 399)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(120, -128, -2), Point3(130, -128, -8), Point3(127, -128, -5)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(108, -128, 6), Point3(120, -128, -2), Point3(116, -128, 2)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-244, -128, 376), Point3(-236, -128, 372), Point3(-238, -128, 374)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-236, -128, 372), Point3(-222, -128, 364), Point3(-227, -128, 368)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-222, -128, 364), Point3(-200, -128, 352), Point3(-209, -128, 358)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(378, -128, -266), Point3(394, -128, -288), Point3(388, -128, -277)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(372, -128, -258), Point3(378, -128, -266), Point3(377, -128, -262)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(364, -128, -244), Point3(372, -128, -258), Point3(370, -128, -251)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(352, -128, -222), Point3(364, -128, -244), Point3(360, -128, -233)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(340, -128, -200), Point3(350, -128, -220), Point3(347, -128, -210)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(328, -128, -180), Point3(340, -128, -200), Point3(336, -128, -190)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(294, -128, -134), Point3(306, -128, -150), Point3(302, -128, -142)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(284, -128, -122), Point3(294, -128, -134), Point3(291, -128, -128)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(276, -128, -112), Point3(284, -128, -122), Point3(282, -128, -117)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(262, -128, -98), Point3(276, -128, -112), Point3(271, -128, -105)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(252, -128, -90), Point3(262, -128, -98), Point3(259, -128, -94)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(240, -128, -80), Point3(252, -128, -90), Point3(248, -128, -85)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-198, -128, 350), Point3(-178, -128, 338), Point3(-186, -128, 344)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(394, -128, -288), Point3(412, -128, -310), Point3(405, -128, -299)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(136, -128, -112), Point3(152, -128, -98), Point3(146, -128, -105)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(152, -128, -98), Point3(164, -128, -90), Point3(160, -128, -94)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(64, -128, 42), Point3(86, -128, 22), Point3(77, -128, 32)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-156, -128, 324), Point3(-134, -128, 308), Point3(-143, -128, 316)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(130, -128, -102), Point3(140, -128, -90), Point3(137, -128, -96)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(122, -128, -112), Point3(130, -128, -102), Point3(128, -128, -107)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-178, -128, 338), Point3(-162, -128, 328), Point3(-168, -128, 333)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(110, -128, -134), Point3(130, -128, -116), Point3(122, -128, -125)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(416, -128, -314), Point3(434, -128, -332), Point3(427, -128, -323)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-330, -128, 438), Point3(-310, -128, 420), Point3(-318, -128, 429)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(-266, -128, 390), Point3(-244, -128, 376), Point3(-253, -128, 383)), 92, 102, 118, 14), 2, 8, 2), // Stone-128
    Path(Paint(Triangle(Point3(416, -112, -304), Point3(422, -112, -310), Point3(421, -112, -307)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(422, -112, -310), Point3(438, -112, -326), Point3(432, -112, -318)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(162, -112, -90), Point3(174, -112, -80), Point3(170, -112, -85)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(174, -112, -80), Point3(196, -112, -68), Point3(187, -112, -74)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(12, -112, 108), Point3(20, -112, 98), Point3(18, -112, 103)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-2, -112, 128), Point3(12, -112, 108), Point3(7, -112, 118)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-24, -112, 168), Point3(-14, -112, 152), Point3(-17, -112, 160)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-14, -112, 152), Point3(-2, -112, 130), Point3(-6, -112, 141)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(20, -112, 98), Point3(32, -112, 86), Point3(28, -112, 92)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(32, -112, 86), Point3(42, -112, 76), Point3(39, -112, 81)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(42, -112, 76), Point3(52, -112, 64), Point3(49, -112, 70)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(52, -112, 64), Point3(64, -112, 52), Point3(60, -112, 58)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(64, -112, 52), Point3(74, -112, 42), Point3(71, -112, 47)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(74, -112, 42), Point3(86, -112, 32), Point3(82, -112, 37)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(86, -112, 32), Point3(100, -112, 20), Point3(95, -112, 26)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(100, -112, 20), Point3(108, -112, 14), Point3(106, -112, 17)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(108, -112, 14), Point3(130, -112, 0), Point3(121, -112, 7)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-52, -112, 218), Point3(-46, -112, 210), Point3(-47, -112, 214)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-66, -112, 240), Point3(-52, -112, 218), Point3(-57, -112, 229)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-46, -112, 210), Point3(-38, -112, 196), Point3(-40, -112, 203)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-38, -112, 196), Point3(-26, -112, 174), Point3(-30, -112, 185)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(166, -112, -24), Point3(168, -112, -46), Point3(169, -112, -35)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(152, -112, -14), Point3(166, -112, -24), Point3(161, -112, -19)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(134, -112, -2), Point3(152, -112, -14), Point3(145, -112, -8)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(334, -112, -178), Point3(348, -112, -200), Point3(343, -112, -189)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(328, -112, -168), Point3(334, -112, -178), Point3(333, -112, -173)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(318, -112, -156), Point3(328, -112, -168), Point3(325, -112, -162)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(306, -112, -140), Point3(318, -112, -156), Point3(314, -112, -148)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-178, -112, 346), Point3(-156, -112, 332), Point3(-165, -112, 339)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-222, -112, 372), Point3(-200, -112, 358), Point3(-209, -112, 365)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-200, -112, 358), Point3(-186, -112, 350), Point3(-191, -112, 354)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-186, -112, 350), Point3(-178, -112, 346), Point3(-180, -112, 348)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(144, -112, -90), Point3(152, -112, -78), Point3(150, -112, -84)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(152, -112, -78), Point3(160, -112, -68), Point3(158, -112, -73)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(160, -112, -68), Point3(168, -112, -46), Point3(166, -112, -57)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-288, -112, 412), Point3(-266, -112, 396), Point3(-275, -112, 404)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
  ]
}

fn land_6() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(-112, -112, 298), Point3(-100, -112, 284), Point3(-104, -112, 291)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-100, -112, 284), Point3(-90, -112, 272), Point3(-93, -112, 278)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-90, -112, 272), Point3(-80, -112, 262), Point3(-83, -112, 267)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-80, -112, 262), Point3(-68, -112, 244), Point3(-72, -112, 253)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(372, -112, -246), Point3(386, -112, -266), Point3(381, -112, -256)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(386, -112, -266), Point3(394, -112, -276), Point3(392, -112, -271)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(394, -112, -276), Point3(404, -112, -288), Point3(401, -112, -282)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(404, -112, -288), Point3(416, -112, -304), Point3(412, -112, -296)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(130, -112, -106), Point3(144, -112, -90), Point3(139, -112, -98)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(134, -112, -112), Point3(152, -112, -96), Point3(145, -112, -104)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(152, -112, -96), Point3(162, -112, -90), Point3(159, -112, -93)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-320, -112, 438), Point3(-310, -112, 430), Point3(-313, -112, 434)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(284, -112, -112), Point3(302, -112, -134), Point3(295, -112, -123)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(262, -112, -90), Point3(284, -112, -112), Point3(275, -112, -101)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(240, -112, -72), Point3(262, -112, -90), Point3(253, -112, -81)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-134, -112, 316), Point3(-122, -112, 306), Point3(-126, -112, 311)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-122, -112, 306), Point3(-112, -112, 298), Point3(-115, -112, 302)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(218, -112, -60), Point3(236, -112, -68), Point3(229, -112, -64)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(358, -112, -222), Point3(370, -112, -244), Point3(366, -112, -233)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(350, -112, -206), Point3(358, -112, -222), Point3(356, -112, -214)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-310, -112, 430), Point3(-294, -112, 416), Point3(-300, -112, 423)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-244, -112, 384), Point3(-224, -112, 372), Point3(-232, -112, 378)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-152, -112, 328), Point3(-134, -112, 316), Point3(-141, -112, 322)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(-262, -112, 394), Point3(-244, -112, 384), Point3(-251, -112, 389)), 92, 102, 118, 14), 2, 8, 2), // Stone-112
    Path(Paint(Triangle(Point3(350, -96, -192), Point3(354, -96, -200), Point3(354, -96, -196)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(354, -96, -200), Point3(366, -96, -222), Point3(362, -96, -211)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(366, -96, -222), Point3(372, -96, -232), Point3(371, -96, -227)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(372, -96, -232), Point3(380, -96, -244), Point3(378, -96, -238)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(380, -96, -244), Point3(394, -96, -266), Point3(389, -96, -255)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(394, -96, -266), Point3(412, -96, -288), Point3(405, -96, -277)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(292, -96, -112), Point3(306, -96, -128), Point3(301, -96, -120)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(284, -96, -102), Point3(292, -96, -112), Point3(290, -96, -107)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(272, -96, -90), Point3(284, -96, -102), Point3(280, -96, -96)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(262, -96, -82), Point3(272, -96, -90), Point3(269, -96, -86)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(246, -96, -68), Point3(262, -96, -82), Point3(256, -96, -75)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(218, -96, -56), Point3(240, -96, -64), Point3(231, -96, -60)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-266, -96, 404), Point3(-248, -96, 394), Point3(-255, -96, 399)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(416, -96, -292), Point3(432, -96, -310), Point3(426, -96, -301)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(432, -96, -310), Point3(438, -96, -316), Point3(437, -96, -313)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(20, -96, 108), Point3(42, -96, 86), Point3(33, -96, 97)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(6, -96, 130), Point3(20, -96, 108), Point3(15, -96, 119)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-2, -96, 142), Point3(6, -96, 130), Point3(4, -96, 136)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-6, -96, 152), Point3(-2, -96, 142), Point3(-2, -96, 147)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-20, -96, 174), Point3(-6, -96, 152), Point3(-11, -96, 163)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-24, -96, 184), Point3(-20, -96, 174), Point3(-20, -96, 179)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-30, -96, 196), Point3(-24, -96, 184), Point3(-25, -96, 190)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-44, -96, 218), Point3(-30, -96, 196), Point3(-35, -96, 207)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-74, -96, 262), Point3(-68, -96, 254), Point3(-69, -96, 258)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-90, -96, 282), Point3(-74, -96, 262), Point3(-80, -96, 272)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(196, -96, -64), Point3(218, -96, -56), Point3(209, -96, -60)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(170, -96, -46), Point3(174, -96, -28), Point3(174, -96, -37)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-112, -96, 306), Point3(-92, -96, 284), Point3(-100, -96, 295)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-156, -96, 338), Point3(-142, -96, 328), Point3(-147, -96, 333)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-142, -96, 328), Point3(-134, -96, 322), Point3(-136, -96, 325)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-134, -96, 322), Point3(-114, -96, 306), Point3(-122, -96, 314)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-308, -96, 438), Point3(-288, -96, 420), Point3(-296, -96, 429)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-58, -96, 240), Point3(-46, -96, 222), Point3(-50, -96, 231)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-68, -96, 254), Point3(-58, -96, 240), Point3(-61, -96, 247)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-200, -96, 366), Point3(-178, -96, 352), Point3(-187, -96, 359)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(152, -96, -6), Point3(174, -96, -22), Point3(165, -96, -14)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(130, -96, 8), Point3(146, -96, -2), Point3(140, -96, 3)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(130, -96, -112), Point3(152, -96, -94), Point3(143, -96, -103)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(86, -96, 42), Point3(108, -96, 24), Point3(99, -96, 33)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(174, -96, -76), Point3(192, -96, -68), Point3(185, -96, -72)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(130, -96, -110), Point3(146, -96, -90), Point3(140, -96, -100)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(158, -96, -90), Point3(174, -96, -76), Point3(168, -96, -83)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(152, -96, -82), Point3(164, -96, -68), Point3(160, -96, -75)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(146, -96, -90), Point3(152, -96, -82), Point3(151, -96, -86)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-222, -96, 378), Point3(-212, -96, 372), Point3(-215, -96, 375)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-212, -96, 372), Point3(-200, -96, 366), Point3(-204, -96, 369)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(164, -96, -68), Point3(170, -96, -46), Point3(169, -96, -57)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(328, -96, -158), Point3(342, -96, -178), Point3(337, -96, -168)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(342, -96, -178), Point3(350, -96, -192), Point3(348, -96, -185)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-174, -96, 350), Point3(-156, -96, 338), Point3(-163, -96, 344)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-282, -96, 416), Point3(-266, -96, 404), Point3(-272, -96, 410)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(42, -96, 86), Point3(64, -96, 64), Point3(55, -96, 75)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(64, -96, 64), Point3(86, -96, 42), Point3(77, -96, 53)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(112, -96, 20), Point3(130, -96, 8), Point3(123, -96, 14)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(-244, -96, 392), Point3(-222, -96, 378), Point3(-231, -96, 385)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(310, -96, -134), Point3(326, -96, -156), Point3(320, -96, -145)), 92, 102, 118, 14), 1, 7, 2), // Stone-96
    Path(Paint(Triangle(Point3(196, -80, -60), Point3(218, -80, -52), Point3(209, -80, -56)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(218, -80, -52), Point3(240, -80, -56), Point3(231, -80, -54)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(240, -80, -56), Point3(256, -80, -68), Point3(250, -80, -62)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(256, -80, -68), Point3(262, -80, -74), Point3(261, -80, -71)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(262, -80, -74), Point3(280, -80, -90), Point3(273, -80, -82)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(154, -80, -90), Point3(174, -80, -74), Point3(166, -80, -82)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(174, -80, -74), Point3(186, -80, -68), Point3(182, -80, -71)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(186, -80, -68), Point3(196, -80, -60), Point3(193, -80, -64)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(174, -80, -12), Point3(180, -80, -24), Point3(179, -80, -18)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(174, -80, -46), Point3(180, -80, -24), Point3(179, -80, -35)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(166, -80, -68), Point3(174, -80, -46), Point3(172, -80, -57)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(152, -80, -86), Point3(166, -80, -68), Point3(161, -80, -77)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(86, -80, 52), Point3(96, -80, 42), Point3(93, -80, 47)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(96, -80, 42), Point3(108, -80, 32), Point3(104, -80, 37)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(108, -80, 32), Point3(126, -80, 20), Point3(119, -80, 26)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-236, -80, 394), Point3(-222, -80, 386), Point3(-227, -80, 390)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-244, -80, 400), Point3(-236, -80, 394), Point3(-238, -80, 397)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-266, -80, 412), Point3(-244, -80, 400), Point3(-253, -80, 406)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(388, -80, -244), Point3(394, -80, -252), Point3(393, -80, -248)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(374, -80, -222), Point3(388, -80, -244), Point3(383, -80, -233)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(158, -80, -2), Point3(174, -80, -12), Point3(168, -80, -7)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(20, -80, 122), Point3(30, -80, 108), Point3(27, -80, 115)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(30, -80, 108), Point3(42, -80, 96), Point3(38, -80, 102)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(42, -80, 96), Point3(52, -80, 86), Point3(49, -80, 91)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(52, -80, 86), Point3(64, -80, 74), Point3(60, -80, 80)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(64, -80, 74), Point3(76, -80, 64), Point3(72, -80, 69)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(76, -80, 64), Point3(86, -80, 52), Point3(83, -80, 58)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(336, -80, -156), Point3(350, -80, -178), Point3(345, -80, -167)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(328, -80, -146), Point3(336, -80, -156), Point3(334, -80, -151)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(318, -80, -134), Point3(328, -80, -146), Point3(325, -80, -140)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(306, -80, -118), Point3(318, -80, -134), Point3(314, -80, -126)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-288, -80, 430), Point3(-270, -80, 416), Point3(-277, -80, 423)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-298, -80, 438), Point3(-288, -80, 430), Point3(-291, -80, 434)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-66, -80, 262), Point3(-50, -80, 240), Point3(-56, -80, 251)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-90, -80, 292), Point3(-82, -80, 284), Point3(-84, -80, 288)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-82, -80, 284), Point3(-68, -80, 266), Point3(-73, -80, 275)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-156, -80, 346), Point3(-134, -80, 330), Point3(-143, -80, 338)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-12, -80, 174), Point3(-2, -80, 158), Point3(-5, -80, 166)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-22, -80, 196), Point3(-12, -80, 174), Point3(-15, -80, 185)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-200, -80, 372), Point3(-178, -80, 360), Point3(-187, -80, 366)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-222, -80, 386), Point3(-200, -80, 372), Point3(-209, -80, 379)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(130, -80, 16), Point3(152, -80, 2), Point3(143, -80, 9)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(422, -80, -288), Point3(438, -80, -304), Point3(432, -80, -296)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(416, -80, -282), Point3(422, -80, -288), Point3(421, -80, -285)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(404, -80, -266), Point3(416, -80, -282), Point3(412, -80, -274)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(394, -80, -252), Point3(404, -80, -266), Point3(401, -80, -259)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(350, -80, -178), Point3(362, -80, -200), Point3(358, -80, -189)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(362, -80, -200), Point3(372, -80, -218), Point3(369, -80, -209)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-130, -80, 328), Point3(-112, -80, 314), Point3(-119, -80, 321)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-46, -80, 234), Point3(-36, -80, 218), Point3(-39, -80, 226)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-36, -80, 218), Point3(-24, -80, 198), Point3(-28, -80, 208)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-102, -80, 306), Point3(-90, -80, 292), Point3(-94, -80, 299)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-112, -80, 314), Point3(-102, -80, 306), Point3(-105, -80, 310)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(2, -80, 152), Point3(14, -80, 130), Point3(10, -80, 141)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(14, -80, 130), Point3(20, -80, 122), Point3(19, -80, 126)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(284, -80, -94), Point3(302, -80, -112), Point3(295, -80, -103)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-178, -80, 360), Point3(-162, -80, 350), Point3(-168, -80, 355)), 92, 102, 118, 14), 1, 7, 2), // Stone-80
    Path(Paint(Triangle(Point3(-112, -64, 324), Point3(-92, -64, 306), Point3(-100, -64, 315)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(10, -64, 152), Point3(20, -64, 136), Point3(17, -64, 144)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-2, -64, 172), Point3(10, -64, 152), Point3(6, -64, 162)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-266, -64, 422), Point3(-258, -64, 416), Point3(-260, -64, 419)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-258, -64, 416), Point3(-244, -64, 408), Point3(-249, -64, 412)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-244, -64, 408), Point3(-222, -64, 394), Point3(-231, -64, 401)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-222, -64, 394), Point3(-200, -64, 382), Point3(-209, -64, 388)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-200, -64, 382), Point3(-186, -64, 372), Point3(-191, -64, 377)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-186, -64, 372), Point3(-178, -64, 368), Point3(-180, -64, 370)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-178, -64, 368), Point3(-156, -64, 354), Point3(-165, -64, 361)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-156, -64, 354), Point3(-148, -64, 350), Point3(-150, -64, 352)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-148, -64, 350), Point3(-134, -64, 340), Point3(-139, -64, 345)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-134, -64, 340), Point3(-118, -64, 328), Point3(-124, -64, 334)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(350, -64, -166), Point3(358, -64, -178), Point3(356, -64, -172)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(358, -64, -178), Point3(370, -64, -200), Point3(366, -64, -189)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(182, -64, -46), Point3(186, -64, -24), Point3(186, -64, -35)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(174, -64, -4), Point3(186, -64, -24), Point3(182, -64, -14)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(398, -64, -244), Point3(414, -64, -266), Point3(408, -64, -255)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(344, -64, -156), Point3(350, -64, -166), Point3(349, -64, -161)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(328, -64, -134), Point3(344, -64, -156), Point3(338, -64, -145)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(310, -64, -112), Point3(328, -64, -134), Point3(321, -64, -123)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-46, -64, 248), Point3(-40, -64, 240), Point3(-41, -64, 244)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-40, -64, 240), Point3(-26, -64, 218), Point3(-31, -64, 229)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(130, -64, 26), Point3(138, -64, 20), Point3(136, -64, 23)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(138, -64, 20), Point3(152, -64, 10), Point3(147, -64, 15)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(152, -64, 10), Point3(170, -64, -2), Point3(163, -64, 4)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(174, -64, -58), Point3(182, -64, -46), Point3(180, -64, -52)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(170, -64, -68), Point3(174, -64, -58), Point3(174, -64, -63)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-286, -64, 438), Point3(-266, -64, 422), Point3(-274, -64, 430)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-74, -64, 284), Point3(-68, -64, 278), Point3(-69, -64, 281)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-90, -64, 304), Point3(-74, -64, 284), Point3(-80, -64, 294)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(196, -64, -54), Point3(218, -64, -48), Point3(209, -64, -51)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Box(Point3(229, -64, -48), Point3(22, 0, 0)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(240, -64, -48), Point3(262, -64, -64), Point3(253, -64, -56)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(284, -64, -84), Point3(292, -64, -90), Point3(290, -64, -87)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(292, -64, -90), Point3(306, -64, -106), Point3(301, -64, -98)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(416, -64, -270), Point3(434, -64, -288), Point3(427, -64, -279)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(42, -64, 106), Point3(64, -64, 86), Point3(55, -64, 96)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(64, -64, 86), Point3(86, -64, 64), Point3(77, -64, 75)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(86, -64, 64), Point3(108, -64, 42), Point3(99, -64, 53)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(108, -64, 42), Point3(130, -64, 26), Point3(121, -64, 34)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-68, -64, 278), Point3(-56, -64, 262), Point3(-60, -64, 270)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-56, -64, 262), Point3(-46, -64, 248), Point3(-49, -64, 255)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-24, -64, 214), Point3(-14, -64, 196), Point3(-17, -64, 205)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(-14, -64, 196), Point3(-4, -64, 174), Point3(-7, -64, 185)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(372, -64, -202), Point3(384, -64, -222), Point3(380, -64, -212)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(384, -64, -222), Point3(394, -64, -240), Point3(391, -64, -231)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(266, -64, -68), Point3(284, -64, -84), Point3(277, -64, -76)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(24, -64, 130), Point3(40, -64, 108), Point3(34, -64, 119)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(180, -64, -68), Point3(196, -64, -54), Point3(190, -64, -61)), 92, 102, 118, 14), 1, 7, 2), // Stone-64
    Path(Paint(Triangle(Point3(262, -48, -54), Point3(280, -48, -68), Point3(273, -48, -61)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(98, -48, 64), Point3(108, -48, 54), Point3(105, -48, 59)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(86, -48, 76), Point3(98, -48, 64), Point3(94, -48, 70)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(76, -48, 86), Point3(86, -48, 76), Point3(83, -48, 81)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(64, -48, 98), Point3(76, -48, 86), Point3(72, -48, 92)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(52, -48, 108), Point3(64, -48, 98), Point3(60, -48, 103)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(42, -48, 120), Point3(52, -48, 108), Point3(49, -48, 114)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(34, -48, 130), Point3(42, -48, 120), Point3(40, -48, 125)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(20, -48, 152), Point3(34, -48, 130), Point3(29, -48, 141)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(6, -48, 174), Point3(20, -48, 152), Point3(15, -48, 163)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-2, -48, 188), Point3(6, -48, 174), Point3(4, -48, 181)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-6, -48, 196), Point3(-2, -48, 188), Point3(-2, -48, 192)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-16, -48, 218), Point3(-6, -48, 196), Point3(-9, -48, 207)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-24, -48, 230), Point3(-16, -48, 218), Point3(-18, -48, 224)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-30, -48, 240), Point3(-24, -48, 230), Point3(-25, -48, 235)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-46, -48, 262), Point3(-30, -48, 240), Point3(-36, -48, 251)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-62, -48, 284), Point3(-46, -48, 262), Point3(-52, -48, 273)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-68, -48, 292), Point3(-62, -48, 284), Point3(-63, -48, 288)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-80, -48, 306), Point3(-68, -48, 292), Point3(-72, -48, 299)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-90, -48, 316), Point3(-80, -48, 306), Point3(-83, -48, 311)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-102, -48, 328), Point3(-90, -48, 316), Point3(-94, -48, 322)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-112, -48, 336), Point3(-102, -48, 328), Point3(-105, -48, 332)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-134, -48, 350), Point3(-112, -48, 336), Point3(-121, -48, 343)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-156, -48, 364), Point3(-134, -48, 350), Point3(-143, -48, 357)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-170, -48, 372), Point3(-156, -48, 364), Point3(-161, -48, 368)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-178, -48, 378), Point3(-170, -48, 372), Point3(-172, -48, 375)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-200, -48, 390), Point3(-178, -48, 378), Point3(-187, -48, 384)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-208, -48, 394), Point3(-200, -48, 390), Point3(-202, -48, 392)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-222, -48, 402), Point3(-208, -48, 394), Point3(-213, -48, 398)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-244, -48, 416), Point3(-222, -48, 402), Point3(-231, -48, 409)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-266, -48, 432), Point3(-244, -48, 416), Point3(-253, -48, 424)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(-274, -48, 438), Point3(-266, -48, 432), Point3(-268, -48, 435)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(380, -48, -200), Point3(392, -48, -222), Point3(388, -48, -211)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
  ]
}

fn land_7() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(372, -48, -186), Point3(380, -48, -200), Point3(378, -48, -193)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(368, -48, -178), Point3(372, -48, -186), Point3(372, -48, -182)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(354, -48, -156), Point3(368, -48, -178), Point3(363, -48, -167)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(416, -48, -256), Point3(424, -48, -266), Point3(422, -48, -261)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(424, -48, -266), Point3(438, -48, -280), Point3(433, -48, -273)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(252, -48, -46), Point3(262, -48, -54), Point3(259, -48, -50)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(240, -48, -40), Point3(252, -48, -46), Point3(248, -48, -43)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Box(Point3(229, -48, -40), Point3(22, 0, 0)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(208, -48, -46), Point3(218, -48, -40), Point3(215, -48, -43)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(196, -48, -50), Point3(208, -48, -46), Point3(204, -48, -48)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(152, -48, 18), Point3(174, -48, 6), Point3(165, -48, 12)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(174, -48, 6), Point3(184, -48, -2), Point3(181, -48, 2)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(184, -48, -2), Point3(192, -48, -24), Point3(190, -48, -13)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(190, -48, -46), Point3(192, -48, -24), Point3(193, -48, -35)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(322, -48, -112), Point3(328, -48, -120), Point3(327, -48, -116)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(306, -48, -94), Point3(322, -48, -112), Point3(316, -48, -103)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(108, -48, 54), Point3(120, -48, 42), Point3(116, -48, 48)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(120, -48, 42), Point3(130, -48, 36), Point3(127, -48, 39)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(130, -48, 36), Point3(150, -48, 20), Point3(142, -48, 28)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(408, -48, -244), Point3(416, -48, -256), Point3(414, -48, -250)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(394, -48, -224), Point3(408, -48, -244), Point3(403, -48, -234)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(328, -48, -120), Point3(340, -48, -134), Point3(336, -48, -127)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(340, -48, -134), Point3(350, -48, -150), Point3(347, -48, -142)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(284, -48, -72), Point3(302, -48, -90), Point3(295, -48, -81)), 92, 102, 118, 14), 0, 6, 2), // Stone-48
    Path(Paint(Triangle(Point3(352, -32, -134), Point3(366, -32, -156), Point3(361, -32, -145)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-68, -32, 312), Point3(-62, -32, 306), Point3(-63, -32, 309)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-62, -32, 306), Point3(-46, -32, 284), Point3(-52, -32, 295)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(418, -32, -244), Point3(436, -32, -266), Point3(429, -32, -255)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-262, -32, 438), Point3(-244, -32, 426), Point3(-251, -32, 432)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(20, -32, 168), Point3(30, -32, 152), Point3(27, -32, 160)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(30, -32, 152), Point3(42, -32, 134), Point3(38, -32, 143)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(46, -32, 130), Point3(64, -32, 110), Point3(57, -32, 120)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(284, -32, -58), Point3(296, -32, -68), Point3(292, -32, -63)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(296, -32, -68), Point3(306, -32, -78), Point3(303, -32, -73)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(306, -32, -78), Point3(318, -32, -90), Point3(314, -32, -84)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(318, -32, -90), Point3(328, -32, -102), Point3(325, -32, -96)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(328, -32, -102), Point3(336, -32, -112), Point3(334, -32, -107)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(336, -32, -112), Point3(350, -32, -132), Point3(345, -32, -122)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(196, -32, -2), Point3(200, -32, -24), Point3(200, -32, -13)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(174, -32, 14), Point3(196, -32, -2), Point3(187, -32, 6)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(166, -32, 20), Point3(174, -32, 14), Point3(172, -32, 17)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(152, -32, 30), Point3(166, -32, 20), Point3(161, -32, 25)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(134, -32, 42), Point3(152, -32, 30), Point3(145, -32, 36)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-190, -32, 394), Point3(-178, -32, 388), Point3(-182, -32, 391)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-200, -32, 400), Point3(-190, -32, 394), Point3(-193, -32, 397)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-222, -32, 412), Point3(-200, -32, 400), Point3(-209, -32, 406)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(6, -32, 196), Point3(16, -32, 174), Point3(13, -32, 185)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-2, -32, 210), Point3(6, -32, 196), Point3(4, -32, 203)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-6, -32, 218), Point3(-2, -32, 210), Point3(-2, -32, 214)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-16, -32, 240), Point3(-6, -32, 218), Point3(-9, -32, 229)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-24, -32, 252), Point3(-16, -32, 240), Point3(-18, -32, 246)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-30, -32, 262), Point3(-24, -32, 252), Point3(-25, -32, 257)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-46, -32, 282), Point3(-30, -32, 262), Point3(-36, -32, 272)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-178, -32, 388), Point3(-156, -32, 376), Point3(-165, -32, 382)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-156, -32, 376), Point3(-148, -32, 372), Point3(-150, -32, 374)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-148, -32, 372), Point3(-134, -32, 364), Point3(-139, -32, 368)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-134, -32, 364), Point3(-114, -32, 350), Point3(-122, -32, 357)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-90, -32, 334), Point3(-84, -32, 328), Point3(-85, -32, 331)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-84, -32, 328), Point3(-68, -32, 312), Point3(-74, -32, 320)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(262, -32, -40), Point3(268, -32, -46), Point3(267, -32, -43)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(268, -32, -46), Point3(284, -32, -58), Point3(278, -32, -52)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(66, -32, 108), Point3(86, -32, 88), Point3(78, -32, 98)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(372, -32, -168), Point3(378, -32, -178), Point3(377, -32, -173)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(378, -32, -178), Point3(390, -32, -200), Point3(386, -32, -189)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(200, -32, -24), Point3(218, -32, -30), Point3(211, -32, -27)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(404, -32, -222), Point3(416, -32, -240), Point3(412, -32, -231)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(394, -32, -206), Point3(404, -32, -222), Point3(401, -32, -214)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-112, -32, 350), Point3(-90, -32, 334), Point3(-99, -32, 342)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(-244, -32, 426), Point3(-228, -32, 416), Point3(-234, -32, 421)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(240, -32, -30), Point3(262, -32, -40), Point3(253, -32, -35)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(366, -32, -156), Point3(372, -32, -168), Point3(371, -32, -162)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(88, -32, 86), Point3(108, -32, 66), Point3(100, -32, 76)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Box(Point3(229, -32, -30), Point3(22, 0, 0)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(110, -32, 64), Point3(130, -32, 46), Point3(122, -32, 55)), 92, 102, 118, 14), 0, 6, 2), // Stone-32
    Path(Paint(Triangle(Point3(404, -16, -200), Point3(416, -16, -222), Point3(412, -16, -211)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(394, -16, -182), Point3(404, -16, -200), Point3(401, -16, -191)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(80, -16, 108), Point3(86, -16, 102), Point3(85, -16, 105)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(64, -16, 124), Point3(80, -16, 108), Point3(74, -16, 116)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(58, -16, 130), Point3(64, -16, 124), Point3(63, -16, 127)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(42, -16, 152), Point3(58, -16, 130), Point3(52, -16, 141)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(30, -16, 174), Point3(42, -16, 152), Point3(38, -16, 163)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(20, -16, 192), Point3(30, -16, 174), Point3(27, -16, 183)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-46, -16, 314), Point3(-38, -16, 306), Point3(-40, -16, 310)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-38, -16, 306), Point3(-24, -16, 284), Point3(-29, -16, 295)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-24, -16, 284), Point3(-10, -16, 262), Point3(-15, -16, 273)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-10, -16, 262), Point3(-2, -16, 246), Point3(-4, -16, 254)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-56, -16, 328), Point3(-46, -16, 314), Point3(-49, -16, 321)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-68, -16, 340), Point3(-56, -16, 328), Point3(-60, -16, 334)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-82, -16, 350), Point3(-68, -16, 340), Point3(-73, -16, 345)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-90, -16, 356), Point3(-82, -16, 350), Point3(-84, -16, 353)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-112, -16, 370), Point3(-90, -16, 356), Point3(-99, -16, 363)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(262, -16, -24), Point3(284, -16, -38), Point3(275, -16, -31)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(240, -16, -18), Point3(262, -16, -24), Point3(253, -16, -21)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(218, -16, -16), Point3(240, -16, -18), Point3(231, -16, -17)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(210, -16, -2), Point3(218, -16, -16), Point3(216, -16, -9)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(196, -16, 12), Point3(210, -16, -2), Point3(205, -16, 5)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(184, -16, 20), Point3(196, -16, 12), Point3(192, -16, 16)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(174, -16, 26), Point3(184, -16, 20), Point3(181, -16, 23)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(152, -16, 40), Point3(174, -16, 26), Point3(165, -16, 33)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(130, -16, 58), Point3(150, -16, 42), Point3(142, -16, 50)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-178, -16, 402), Point3(-160, -16, 394), Point3(-167, -16, 398)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(320, -16, -68), Point3(328, -16, -76), Point3(326, -16, -72)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(306, -16, -54), Point3(320, -16, -68), Point3(315, -16, -61)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(296, -16, -46), Point3(306, -16, -54), Point3(303, -16, -50)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(284, -16, -38), Point3(296, -16, -46), Point3(292, -16, -42)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(382, -16, -156), Point3(392, -16, -178), Point3(389, -16, -167)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(372, -16, -138), Point3(382, -16, -156), Point3(379, -16, -147)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(350, -16, -104), Point3(356, -16, -112), Point3(355, -16, -108)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(356, -16, -112), Point3(370, -16, -134), Point3(365, -16, -123)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(416, -16, -222), Point3(432, -16, -244), Point3(426, -16, -233)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(124, -16, 64), Point3(130, -16, 58), Point3(129, -16, 61)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(108, -16, 80), Point3(124, -16, 64), Point3(118, -16, 72)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(102, -16, 86), Point3(108, -16, 80), Point3(107, -16, 83)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(86, -16, 102), Point3(102, -16, 86), Point3(96, -16, 94)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-244, -16, 436), Point3(-222, -16, 424), Point3(-231, -16, 430)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-222, -16, 424), Point3(-208, -16, 416), Point3(-213, -16, 420)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-208, -16, 416), Point3(-200, -16, 412), Point3(-202, -16, 414)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-200, -16, 412), Point3(-178, -16, 402), Point3(-187, -16, 407)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(342, -16, -90), Point3(350, -16, -104), Point3(348, -16, -97)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(328, -16, -76), Point3(342, -16, -90), Point3(337, -16, -83)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-134, -16, 384), Point3(-114, -16, 372), Point3(-122, -16, 378)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(2, -16, 240), Point3(10, -16, 218), Point3(8, -16, 229)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(10, -16, 218), Point3(18, -16, 196), Point3(16, -16, 207)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-156, -16, 392), Point3(-134, -16, 384), Point3(-143, -16, 388)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(432, -16, -244), Point3(438, -16, -252), Point3(437, -16, -248)), 92, 102, 118, 14), 0, 6, 2), // Stone-16
    Path(Paint(Triangle(Point3(-176, -384, 240), Point3(-160, -384, 218), Point3(-166, -384, 229)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-266, -384, 272), Point3(-244, -384, 268), Point3(-253, -384, 270)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-244, -384, 268), Point3(-230, -384, 262), Point3(-235, -384, 265)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-230, -384, 262), Point3(-222, -384, 256), Point3(-224, -384, 259)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-222, -384, 256), Point3(-200, -384, 248), Point3(-209, -384, 252)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-200, -384, 248), Point3(-178, -384, 242), Point3(-187, -384, 245)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-332, -384, 272), Point3(-310, -384, 274), Point3(-319, -384, 273)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Box(Point3(-299, -384, 274), Point3(22, 0, 0)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-288, -384, 274), Point3(-266, -384, 272), Point3(-275, -384, 273)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-176, -384, 108), Point3(-156, -384, 96), Point3(-164, -384, 102)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-142, -384, 108), Point3(-140, -384, 130), Point3(-139, -384, 119)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-142, -384, 152), Point3(-140, -384, 130), Point3(-139, -384, 141)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-146, -384, 174), Point3(-142, -384, 152), Point3(-142, -384, 163)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-150, -384, 196), Point3(-146, -384, 174), Point3(-146, -384, 185)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-156, -384, 96), Point3(-142, -384, 108), Point3(-147, -384, 102)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-200, -384, 128), Point3(-178, -384, 110), Point3(-187, -384, 119)), 246, 250, 255, 58), 8, 14, 2), // Snow-384
    Path(Paint(Triangle(Point3(-172, -368, 86), Point3(-156, -368, 78), Point3(-162, -368, 82)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(198, -368, -156), Point3(208, -368, -178), Point3(205, -368, -167)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(186, -368, -222), Point3(196, -368, -232), Point3(193, -368, -227)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Box(Point3(186, -368, -211), Point3(0, 0, 22)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(184, -368, -178), Point3(186, -368, -200), Point3(187, -368, -189)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(174, -368, -168), Point3(184, -368, -178), Point3(181, -368, -173)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(164, -368, -156), Point3(174, -368, -168), Point3(171, -368, -162)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(164, -368, -156), Point3(174, -368, -148), Point3(171, -368, -152)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(174, -368, -148), Point3(196, -368, -154), Point3(187, -368, -151)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-134, -368, 86), Point3(-128, -368, 108), Point3(-129, -368, 97)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Box(Point3(-128, -368, 119), Point3(0, 0, 22)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-130, -368, 152), Point3(-128, -368, 130), Point3(-127, -368, 141)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-354, -368, 284), Point3(-332, -368, 298), Point3(-341, -368, 291)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-332, -368, 298), Point3(-310, -368, 290), Point3(-319, -368, 294)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-310, -368, 290), Point3(-288, -368, 284), Point3(-297, -368, 287)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(174, -368, -236), Point3(182, -368, -244), Point3(180, -368, -240)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(168, -368, -244), Point3(174, -368, -236), Point3(173, -368, -240)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-200, -368, 104), Point3(-178, -368, 90), Point3(-187, -368, 97)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-214, -368, 262), Point3(-200, -368, 256), Point3(-205, -368, 259)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-222, -368, 266), Point3(-214, -368, 262), Point3(-216, -368, 264)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-244, -368, 274), Point3(-222, -368, 266), Point3(-231, -368, 270)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-266, -368, 282), Point3(-244, -368, 274), Point3(-253, -368, 278)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-284, -368, 284), Point3(-266, -368, 282), Point3(-273, -368, 283)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-200, -368, 256), Point3(-178, -368, 248), Point3(-187, -368, 252)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-168, -368, 240), Point3(-156, -368, 224), Point3(-160, -368, 232)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(202, -368, -222), Point3(208, -368, -200), Point3(207, -368, -211)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Box(Point3(208, -368, -189), Point3(0, 0, 22)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(-156, -368, 78), Point3(-134, -368, 86), Point3(-143, -368, 82)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(196, -368, -232), Point3(202, -368, -222), Point3(201, -368, -227)), 246, 250, 255, 58), 8, 14, 2), // Snow-368
    Path(Paint(Triangle(Point3(132, -352, -266), Point3(152, -352, -284), Point3(144, -352, -275)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(130, -352, -252), Point3(132, -352, -266), Point3(133, -352, -259)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Box(Point3(130, -352, -248), Point3(0, 0, 8)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-310, -352, 302), Point3(-288, -352, 294), Point3(-297, -352, 298)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-288, -352, 294), Point3(-266, -352, 290), Point3(-275, -352, 292)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-266, -352, 290), Point3(-250, -352, 284), Point3(-256, -352, 287)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-368, -352, 306), Point3(-354, -352, 320), Point3(-359, -352, 313)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-354, -352, 320), Point3(-332, -352, 314), Point3(-341, -352, 317)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-332, -352, 314), Point3(-318, -352, 306), Point3(-323, -352, 310)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-318, -352, 306), Point3(-310, -352, 302), Point3(-312, -352, 304)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(222, -352, -244), Point3(224, -352, -222), Point3(225, -352, -233)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(222, -352, -200), Point3(224, -352, -222), Point3(225, -352, -211)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Box(Point3(222, -352, -189), Point3(0, 0, 22)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-162, -352, 240), Point3(-156, -352, 234), Point3(-157, -352, 237)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-198, -352, 262), Point3(-178, -352, 252), Point3(-186, -352, 257)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(196, -352, -148), Point3(206, -352, -156), Point3(203, -352, -152)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(206, -352, -156), Point3(218, -352, -172), Point3(214, -352, -164)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(130, -352, -158), Point3(152, -352, -162), Point3(143, -352, -160)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(130, -352, -242), Point3(152, -352, -232), Point3(143, -352, -237)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(152, -352, -232), Point3(160, -352, -222), Point3(158, -352, -227)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(160, -352, -222), Point3(168, -352, -200), Point3(166, -352, -211)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(166, -352, -178), Point3(168, -352, -200), Point3(169, -352, -189)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(152, -352, -162), Point3(166, -352, -178), Point3(161, -352, -170)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-222, -352, 272), Point3(-200, -352, 262), Point3(-209, -352, 267)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-156, -352, 234), Point3(-146, -352, 218), Point3(-149, -352, 226)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-134, -352, 62), Point3(-112, -352, 64), Point3(-121, -352, 63)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Box(Point3(-145, -352, 62), Point3(22, 0, 0)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-164, -352, 64), Point3(-156, -352, 62), Point3(-158, -352, 63)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-178, -352, 68), Point3(-164, -352, 64), Point3(-169, -352, 66)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-200, -352, 78), Point3(-178, -352, 68), Point3(-187, -352, 73)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-244, -352, 282), Point3(-222, -352, 272), Point3(-231, -352, 277)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-114, -352, 86), Point3(-112, -352, 64), Point3(-111, -352, 75)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(-118, -352, 108), Point3(-114, -352, 86), Point3(-114, -352, 97)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(130, -352, -156), Point3(148, -352, -134), Point3(141, -352, -145)), 246, 250, 255, 58), 8, 14, 2), // Snow-352
    Path(Paint(Triangle(Point3(196, -336, -140), Point3(214, -336, -156), Point3(207, -336, -148)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-154, -336, 240), Point3(-140, -336, 218), Point3(-145, -336, 229)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(108, -336, -178), Point3(122, -336, -156), Point3(117, -336, -167)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(122, -336, -156), Point3(130, -336, -152), Point3(128, -336, -154)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(130, -336, -152), Point3(144, -336, -134), Point3(139, -336, -143)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(232, -336, -200), Point3(238, -336, -222), Point3(237, -336, -211)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(228, -336, -178), Point3(232, -336, -200), Point3(232, -336, -189)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(238, -336, -222), Point3(240, -336, -230), Point3(241, -336, -226)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-354, -336, 334), Point3(-334, -336, 328), Point3(-342, -336, 331)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Box(Point3(152, -336, -196), Point3(0, 0, 8)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-288, -336, 304), Point3(-266, -336, 298), Point3(-275, -336, 301)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-266, -336, 298), Point3(-244, -336, 290), Point3(-253, -336, 294)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-244, -336, 290), Point3(-234, -336, 284), Point3(-237, -336, 287)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-234, -336, 284), Point3(-222, -336, 278), Point3(-226, -336, 281)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-222, -336, 278), Point3(-200, -336, 268), Point3(-209, -336, 273)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-178, -336, 258), Point3(-156, -336, 242), Point3(-165, -336, 250)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
  ]
}

fn land_8() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(-112, -336, 50), Point3(-90, -336, 62), Point3(-99, -336, 56)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-134, -336, 48), Point3(-112, -336, 50), Point3(-121, -336, 49)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-156, -336, 44), Point3(-134, -336, 48), Point3(-143, -336, 46)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-178, -336, 46), Point3(-156, -336, 44), Point3(-165, -336, 45)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(130, -336, -208), Point3(152, -336, -202), Point3(143, -336, -205)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(114, -336, -244), Point3(116, -336, -266), Point3(117, -336, -255)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(114, -336, -244), Point3(118, -336, -222), Point3(118, -336, -233)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(118, -336, -222), Point3(130, -336, -208), Point3(126, -336, -215)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(130, -336, -292), Point3(152, -336, -298), Point3(143, -336, -295)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(122, -336, -288), Point3(130, -336, -292), Point3(128, -336, -290)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(116, -336, -266), Point3(122, -336, -288), Point3(121, -336, -277)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(252, -336, -266), Point3(262, -336, -276), Point3(259, -336, -271)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(242, -336, -244), Point3(252, -336, -266), Point3(249, -336, -255)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(240, -336, -230), Point3(242, -336, -244), Point3(243, -336, -237)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-376, -336, 332), Point3(-354, -336, 334), Point3(-363, -336, 333)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-310, -336, 314), Point3(-294, -336, 306), Point3(-300, -336, 310)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(-332, -336, 328), Point3(-310, -336, 314), Point3(-319, -336, 321)), 246, 250, 255, 58), 9, 15, 2), // Snow-336
    Path(Paint(Triangle(Point3(262, -320, -258), Point3(268, -320, -266), Point3(267, -320, -262)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(254, -320, -244), Point3(262, -320, -258), Point3(260, -320, -251)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(248, -320, -222), Point3(254, -320, -244), Point3(253, -320, -233)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(240, -320, -200), Point3(248, -320, -222), Point3(246, -320, -211)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(232, -320, -178), Point3(240, -320, -200), Point3(238, -320, -189)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-354, -320, 346), Point3(-332, -320, 338), Point3(-341, -320, 342)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-332, -320, 338), Point3(-316, -320, 328), Point3(-322, -320, 333)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-178, -320, 26), Point3(-156, -320, 28), Point3(-165, -320, 27)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-178, -320, -30), Point3(-156, -320, -34), Point3(-165, -320, -32)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-156, -320, -34), Point3(-140, -320, -46), Point3(-146, -320, -40)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-24, -320, -264), Point3(-16, -320, -266), Point3(-18, -320, -265)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-398, -320, 336), Point3(-376, -320, 350), Point3(-385, -320, 343)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-376, -320, 350), Point3(-354, -320, 346), Point3(-363, -320, 348)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(174, -320, -118), Point3(196, -320, -132), Point3(187, -320, -125)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-244, -320, 296), Point3(-222, -320, 286), Point3(-231, -320, 291)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(198, -320, -134), Point3(218, -320, -152), Point3(210, -320, -143)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-44, -320, -222), Point3(-24, -320, -202), Point3(-32, -320, -212)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-200, -320, -32), Point3(-178, -320, -30), Point3(-187, -320, -31)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-134, -320, -204), Point3(-112, -320, -218), Point3(-121, -320, -211)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-112, -320, -218), Point3(-94, -320, -200), Point3(-101, -320, -209)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-108, -320, -178), Point3(-94, -320, -200), Point3(-99, -320, -189)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(116, -320, -156), Point3(130, -320, -146), Point3(125, -320, -151)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-244, -320, -32), Point3(-222, -320, -34), Point3(-231, -320, -33)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-222, -320, -34), Point3(-200, -320, -32), Point3(-209, -320, -33)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-288, -320, 312), Point3(-268, -320, 306), Point3(-276, -320, 309)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-44, -320, -222), Point3(-38, -320, -244), Point3(-39, -320, -233)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(108, -320, -168), Point3(116, -320, -156), Point3(114, -320, -162)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(108, -320, -300), Point3(130, -320, -306), Point3(121, -320, -303)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(100, -320, -288), Point3(108, -320, -300), Point3(106, -320, -294)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Box(Point3(100, -320, -277), Point3(0, 0, 22)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Box(Point3(100, -320, -255), Point3(0, 0, 22)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-136, -320, -200), Point3(-134, -320, -178), Point3(-133, -320, -189)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-134, -320, -178), Point3(-112, -320, -176), Point3(-121, -320, -177)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-112, -320, 36), Point3(-90, -320, 40), Point3(-99, -320, 38)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-134, -320, 34), Point3(-112, -320, 36), Point3(-121, -320, 35)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-156, -320, 28), Point3(-134, -320, 34), Point3(-143, -320, 31)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-38, -320, -244), Point3(-24, -320, -264), Point3(-29, -320, -254)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-156, -320, 248), Point3(-148, -320, 240), Point3(-150, -320, 244)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-310, -320, 324), Point3(-288, -320, 312), Point3(-297, -320, 318)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-220, -320, 284), Point3(-200, -320, 274), Point3(-208, -320, 279)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-266, -320, 306), Point3(-244, -320, 296), Point3(-253, -320, 301)), 246, 250, 255, 58), 9, 15, 2), // Snow-320
    Path(Paint(Triangle(Point3(-24, -304, -208), Point3(-18, -304, -200), Point3(-19, -304, -204)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-40, -304, -222), Point3(-24, -304, -208), Point3(-30, -304, -215)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-40, -304, -222), Point3(-34, -304, -244), Point3(-35, -304, -233)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-34, -304, -244), Point3(-24, -304, -258), Point3(-27, -304, -251)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-24, -304, -258), Point3(-2, -304, -266), Point3(-11, -304, -262)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(108, -304, -320), Point3(130, -304, -322), Point3(121, -304, -321)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(86, -304, -322), Point3(108, -304, -320), Point3(99, -304, -321)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(70, -304, -310), Point3(86, -304, -322), Point3(80, -304, -316)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(70, -304, -310), Point3(80, -304, -288), Point3(77, -304, -299)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(80, -304, -288), Point3(84, -304, -266), Point3(84, -304, -277)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(84, -304, -266), Point3(86, -304, -258), Point3(87, -304, -262)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(86, -304, -258), Point3(88, -304, -244), Point3(89, -304, -251)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(240, -304, -182), Point3(248, -304, -200), Point3(246, -304, -191)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(248, -304, -200), Point3(256, -304, -222), Point3(254, -304, -211)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(256, -304, -222), Point3(262, -304, -238), Point3(261, -304, -230)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-244, -304, -4), Point3(-222, -304, -10), Point3(-231, -304, -7)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-222, -304, -10), Point3(-200, -304, -2), Point3(-209, -304, -6)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-222, -304, 6), Point3(-200, -304, -2), Point3(-209, -304, 2)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-244, -304, 0), Point3(-222, -304, 6), Point3(-231, -304, 3)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(174, -304, -112), Point3(196, -304, -126), Point3(187, -304, -119)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(196, -304, -126), Point3(206, -304, -134), Point3(203, -304, -130)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(206, -304, -134), Point3(218, -304, -144), Point3(214, -304, -139)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(228, -304, -156), Point3(238, -304, -178), Point3(235, -304, -167)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-244, -304, 302), Point3(-222, -304, 292), Point3(-231, -304, 297)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-252, -304, 306), Point3(-244, -304, 302), Point3(-246, -304, 304)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-266, -304, 312), Point3(-252, -304, 306), Point3(-257, -304, 309)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-288, -304, 322), Point3(-266, -304, 312), Point3(-275, -304, 317)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-300, -304, 328), Point3(-288, -304, 322), Point3(-292, -304, 325)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-310, -304, 334), Point3(-300, -304, 328), Point3(-303, -304, 331)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-332, -304, 346), Point3(-310, -304, 334), Point3(-319, -304, 340)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(266, -304, -244), Point3(284, -304, -266), Point3(277, -304, -255)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Box(Point3(-387, -304, 364), Point3(22, 0, 0)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-376, -304, 364), Point3(-354, -304, 356), Point3(-363, -304, 360)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-354, -304, 356), Point3(-338, -304, 350), Point3(-344, -304, 353)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-130, -304, 20), Point3(-112, -304, 24), Point3(-119, -304, 22)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Triangle(Point3(-142, -304, 240), Point3(-134, -304, 228), Point3(-136, -304, 234)), 246, 250, 255, 58), 9, 15, 2), // Snow-304
    Path(Paint(Box(Point3(-13, -288, -252), Point3(22, 0, 0)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-2, -288, -252), Point3(12, -288, -266), Point3(7, -288, -259)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-398, -288, 380), Point3(-376, -288, 376), Point3(-385, -288, 378)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-376, -288, 376), Point3(-368, -288, 372), Point3(-370, -288, 374)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-368, -288, 372), Point3(-354, -288, 366), Point3(-359, -288, 369)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-354, -288, 366), Point3(-332, -288, 356), Point3(-341, -288, 361)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-332, -288, 356), Point3(-322, -288, 350), Point3(-325, -288, 353)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-322, -288, 350), Point3(-310, -288, 342), Point3(-314, -288, 346)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-310, -288, 342), Point3(-288, -288, 330), Point3(-297, -288, 336)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(56, -288, -288), Point3(64, -288, -270), Point3(62, -288, -279)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-14, -288, -200), Point3(-2, -288, -186), Point3(-6, -288, -193)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-24, -288, -212), Point3(-14, -288, -200), Point3(-17, -288, -206)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-34, -288, -222), Point3(-24, -288, -212), Point3(-27, -288, -217)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-34, -288, -222), Point3(-30, -288, -244), Point3(-30, -288, -233)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-30, -288, -244), Point3(-24, -288, -252), Point3(-25, -288, -248)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(42, -288, -364), Point3(60, -288, -354), Point3(53, -288, -359)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(64, -288, -352), Point3(86, -288, -346), Point3(77, -288, -349)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(184, -288, -112), Point3(196, -288, -120), Point3(192, -288, -116)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(196, -288, -120), Point3(214, -288, -134), Point3(207, -288, -127)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(240, -288, -168), Point3(246, -288, -178), Point3(245, -288, -173)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(246, -288, -178), Point3(254, -288, -200), Point3(252, -288, -189)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(254, -288, -200), Point3(262, -288, -216), Point3(260, -288, -208)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(20, -288, -292), Point3(42, -288, -310), Point3(33, -288, -301)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(42, -288, -310), Point3(56, -288, -288), Point3(51, -288, -299)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(284, -288, -252), Point3(296, -288, -266), Point3(292, -288, -259)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(278, -288, -244), Point3(284, -288, -252), Point3(283, -288, -248)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(264, -288, -222), Point3(278, -288, -244), Point3(273, -288, -233)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-284, -288, 328), Point3(-266, -288, 320), Point3(-273, -288, 324)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-266, -288, 320), Point3(-244, -288, 310), Point3(-253, -288, 315)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(86, -288, -346), Point3(108, -288, -344), Point3(99, -288, -345)), 246, 250, 255, 58), 10, 16, 2), // Snow-288
    Path(Paint(Triangle(Point3(-10, -272, -200), Point3(-2, -272, -190), Point3(-4, -272, -195)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(262, -272, -200), Point3(274, -272, -222), Point3(270, -272, -211)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(222, -272, -134), Point3(240, -272, -156), Point3(233, -272, -145)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(196, -272, -112), Point3(218, -272, -130), Point3(209, -272, -121)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-376, -272, 386), Point3(-354, -272, 376), Point3(-363, -272, 381)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(174, -272, -106), Point3(196, -272, -112), Point3(187, -272, -109)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-28, -272, -222), Point3(-26, -272, -244), Point3(-25, -272, -233)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-332, -272, 364), Point3(-310, -272, 350), Point3(-319, -272, 357)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(24, -272, -244), Point3(42, -272, -264), Point3(35, -272, -254)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(288, -272, -244), Point3(306, -272, -262), Point3(299, -272, -253)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-308, -272, 350), Point3(-288, -272, 338), Point3(-296, -272, 344)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-348, -272, 372), Point3(-332, -272, 364), Point3(-338, -272, 368)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-16, -272, -244), Point3(-2, -272, -240), Point3(-7, -272, -242)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-2, -272, -240), Point3(20, -272, -242), Point3(11, -272, -241)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-288, -272, 338), Point3(-268, -272, 328), Point3(-276, -272, 333)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(274, -272, -222), Point3(284, -272, -238), Point3(281, -272, -230)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-24, -272, -218), Point3(-10, -272, -200), Point3(-15, -272, -209)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-24, -272, -246), Point3(-16, -272, -244), Point3(-18, -272, -245)), 246, 250, 255, 58), 10, 16, 2), // Snow-272
    Path(Paint(Triangle(Point3(-2, -256, -194), Point3(12, -256, -178), Point3(7, -256, -186)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-8, -256, -200), Point3(-2, -256, -194), Point3(-3, -256, -197)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-22, -256, -222), Point3(-8, -256, -200), Point3(-13, -256, -211)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-22, -256, -222), Point3(-2, -256, -232), Point3(-10, -256, -227)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Box(Point3(9, -256, -232), Point3(22, 0, 0)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(218, -256, -124), Point3(230, -256, -134), Point3(226, -256, -129)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(204, -256, -112), Point3(218, -256, -124), Point3(213, -256, -118)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(196, -256, -106), Point3(204, -256, -112), Point3(202, -256, -109)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(262, -256, -184), Point3(272, -256, -200), Point3(269, -256, -192)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(272, -256, -200), Point3(284, -256, -222), Point3(280, -256, -211)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(284, -256, -222), Point3(300, -256, -244), Point3(294, -256, -233)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(300, -256, -244), Point3(306, -256, -250), Point3(305, -256, -247)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-296, -256, 350), Point3(-288, -256, 344), Point3(-290, -256, 347)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-310, -256, 358), Point3(-296, -256, 350), Point3(-301, -256, 354)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-332, -256, 372), Point3(-310, -256, 358), Point3(-319, -256, 365)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-354, -256, 384), Point3(-332, -256, 372), Point3(-341, -256, 378)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-156, -256, 272), Point3(-144, -256, 262), Point3(-148, -256, 267)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-144, -256, 262), Point3(-134, -256, 252), Point3(-137, -256, 257)), 246, 250, 255, 58), 10, 16, 2), // Snow-256
    Path(Paint(Triangle(Point3(-156, -240, 278), Point3(-136, -240, 262), Point3(-144, -240, 270)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(196, -240, -100), Point3(214, -240, -112), Point3(207, -240, -106)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(-320, -240, 372), Point3(-310, -240, 366), Point3(-313, -240, 369)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(-332, -240, 380), Point3(-320, -240, 372), Point3(-324, -240, 376)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(-134, -240, 260), Point3(-118, -240, 240), Point3(-124, -240, 250)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(174, -240, -102), Point3(196, -240, -100), Point3(187, -240, -101)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(-284, -240, 350), Point3(-266, -240, 340), Point3(-273, -240, 345)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(284, -240, -208), Point3(294, -240, -222), Point3(291, -240, -215)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(294, -240, -222), Point3(306, -240, -238), Point3(302, -240, -230)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(-6, -240, -222), Point3(-4, -240, -200), Point3(-3, -240, -211)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(-2, -240, -198), Point3(16, -240, -178), Point3(9, -240, -188)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(-310, -240, 366), Point3(-288, -240, 352), Point3(-297, -240, 359)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Box(Point3(9, -240, -224), Point3(22, 0, 0)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(280, -240, -200), Point3(284, -240, -208), Point3(284, -240, -204)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(310, -240, -244), Point3(326, -240, -266), Point3(320, -240, -255)), 246, 250, 255, 58), 11, 17, 2), // Snow-240
    Path(Paint(Triangle(Point3(-332, -224, 388), Point3(-310, -224, 374), Point3(-319, -224, 381)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(174, -224, -98), Point3(196, -224, -92), Point3(187, -224, -95)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(196, -224, -92), Point3(218, -224, -108), Point3(209, -224, -100)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(222, -224, -112), Point3(240, -224, -128), Point3(233, -224, -120)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(-308, -224, 372), Point3(-288, -224, 360), Point3(-296, -224, 366)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(320, -224, -244), Point3(328, -224, -256), Point3(326, -224, -250)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(306, -224, -226), Point3(320, -224, -244), Point3(315, -224, -235)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(288, -224, -200), Point3(304, -224, -222), Point3(298, -224, -211)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(-130, -224, 262), Point3(-112, -224, 242), Point3(-119, -224, 252)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(8, -224, -200), Point3(20, -224, -210), Point3(16, -224, -205)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(-156, -224, 284), Point3(-134, -224, 266), Point3(-143, -224, 275)), 246, 250, 255, 58), 11, 17, 2), // Snow-224
    Path(Paint(Triangle(Point3(-146, -208, 284), Point3(-134, -208, 274), Point3(-138, -208, 279)), 246, 250, 255, 58), 11, 17, 2), // Snow-208
    Path(Paint(Triangle(Point3(-134, -208, 274), Point3(-122, -208, 262), Point3(-126, -208, 268)), 246, 250, 255, 58), 11, 17, 2), // Snow-208
    Path(Paint(Triangle(Point3(230, -208, -112), Point3(240, -208, -120), Point3(237, -208, -116)), 246, 250, 255, 58), 11, 17, 2), // Snow-208
    Path(Paint(Triangle(Point3(218, -208, -102), Point3(230, -208, -112), Point3(226, -208, -107)), 246, 250, 255, 58), 11, 17, 2), // Snow-208
    Path(Paint(Triangle(Point3(202, -208, -90), Point3(218, -208, -102), Point3(212, -208, -96)), 246, 250, 255, 58), 11, 17, 2), // Snow-208
    Path(Paint(Triangle(Point3(298, -208, -200), Point3(306, -208, -212), Point3(304, -208, -206)), 246, 250, 255, 58), 11, 17, 2), // Snow-208
    Path(Paint(Triangle(Point3(306, -208, -212), Point3(312, -208, -222), Point3(311, -208, -217)), 246, 250, 255, 58), 11, 17, 2), // Snow-208
    Path(Paint(Triangle(Point3(312, -208, -222), Point3(328, -208, -242), Point3(322, -208, -232)), 246, 250, 255, 58), 11, 17, 2), // Snow-208
    Path(Paint(Triangle(Point3(328, -208, -244), Point3(342, -208, -266), Point3(337, -208, -255)), 246, 250, 255, 58), 11, 17, 2), // Snow-208
    Path(Paint(Triangle(Point3(308, -192, -200), Point3(322, -192, -222), Point3(317, -192, -211)), 246, 250, 255, 58), 12, 18, 2), // Snow-192
    Path(Paint(Triangle(Point3(336, -192, -244), Point3(348, -192, -266), Point3(344, -192, -255)), 246, 250, 255, 58), 12, 18, 2), // Snow-192
    Path(Paint(Triangle(Point3(328, -192, -230), Point3(336, -192, -244), Point3(334, -192, -237)), 246, 250, 255, 58), 12, 18, 2), // Snow-192
    Path(Paint(Triangle(Point3(322, -192, -222), Point3(328, -192, -230), Point3(327, -192, -226)), 246, 250, 255, 58), 12, 18, 2), // Snow-192
    Path(Paint(Triangle(Point3(196, -192, -84), Point3(212, -192, -90), Point3(206, -192, -87)), 246, 250, 255, 58), 12, 18, 2), // Snow-192
    Path(Paint(Triangle(Point3(222, -176, -90), Point3(240, -176, -104), Point3(233, -176, -97)), 246, 250, 255, 58), 12, 18, 2), // Snow-176
    Path(Paint(Triangle(Point3(330, -176, -222), Point3(342, -176, -244), Point3(338, -176, -233)), 246, 250, 255, 58), 12, 18, 2), // Snow-176
    Path(Paint(Triangle(Point3(306, -176, -186), Point3(316, -176, -200), Point3(313, -176, -193)), 246, 250, 255, 58), 12, 18, 2), // Snow-176
    Path(Paint(Triangle(Point3(316, -176, -200), Point3(328, -176, -218), Point3(324, -176, -209)), 246, 250, 255, 58), 12, 18, 2), // Snow-176
    Path(Paint(Triangle(Point3(196, -176, -82), Point3(218, -176, -86), Point3(209, -176, -84)), 246, 250, 255, 58), 12, 18, 2), // Snow-176
    Path(Paint(Triangle(Point3(328, -160, -204), Point3(338, -160, -222), Point3(335, -160, -213)), 246, 250, 255, 58), 12, 18, 2), // Snow-160
    Path(Paint(Triangle(Point3(196, -160, -78), Point3(218, -160, -80), Point3(209, -160, -79)), 246, 250, 255, 58), 12, 18, 2), // Snow-160
    Path(Paint(Triangle(Point3(218, -160, -80), Point3(232, -160, -90), Point3(227, -160, -85)), 246, 250, 255, 58), 12, 18, 2), // Snow-160
    Path(Paint(Triangle(Point3(344, -144, -222), Point3(350, -144, -232), Point3(349, -144, -227)), 246, 250, 255, 58), 13, 19, 2), // Snow-144
    Path(Paint(Triangle(Point3(196, -144, -76), Point3(218, -144, -72), Point3(209, -144, -74)), 246, 250, 255, 58), 13, 19, 2), // Snow-144
    Path(Paint(Triangle(Point3(196, -128, -72), Point3(212, -128, -68), Point3(206, -128, -70)), 246, 250, 255, 58), 13, 19, 2), // Snow-128
    Path(Paint(Triangle(Point3(224, -128, -68), Point3(240, -128, -80), Point3(234, -128, -74)), 246, 250, 255, 58), 13, 19, 2), // Snow-128
    Path(Paint(Triangle(Point3(200, -112, -68), Point3(218, -112, -60), Point3(211, -112, -64)), 246, 250, 255, 58), 13, 19, 2), // Snow-112
    Path(Paint(Triangle(Point3(164, -72, -60), Point3(176, -60, -60), Point3(172, -66, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, -60, -60), Point3(186, -64, -60), Point3(183, -62, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -64, -60), Point3(196, -60, -60), Point3(193, -62, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, -70, -60), Point3(264, -56, -60), Point3(260, -63, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, -56, -60), Point3(274, -44, -60), Point3(271, -50, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, -44, -60), Point3(284, -34, -60), Point3(281, -39, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, -34, -60), Point3(296, -24, -60), Point3(292, -29, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
  ]
}

fn land_9() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(296, -24, -60), Point3(308, -20, -60), Point3(304, -22, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, -20, -60), Point3(318, -12, -60), Point3(315, -16, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, -12, -60), Point3(328, -8, -60), Point3(325, -10, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, -8, -60), Point3(340, -4, -60), Point3(336, -6, -60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, -4, -60), Point3(352, 0, -58), Point3(348, -2, -59)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 0, -58), Point3(362, 4, -58), Point3(359, 2, -58)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 4, -58), Point3(372, 6, -58), Point3(369, 5, -58)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -44, -52), Point3(196, -38, -52), Point3(193, -41, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, -38, -52), Point3(208, -60, -52), Point3(204, -49, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, -68, -52), Point3(252, -56, -52), Point3(248, -62, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, -56, -52), Point3(264, -44, -52), Point3(260, -50, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, -44, -52), Point3(274, -32, -52), Point3(271, -38, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, -32, -52), Point3(284, -24, -52), Point3(281, -28, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, -24, -52), Point3(296, -20, -52), Point3(292, -22, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, -20, -52), Point3(308, -14, -52), Point3(304, -17, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, -14, -52), Point3(318, -8, -52), Point3(315, -11, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, -8, -52), Point3(328, -4, -52), Point3(325, -6, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, -4, -52), Point3(340, 0, -52), Point3(336, -2, -52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 0, -52), Point3(352, 4, -50), Point3(348, 2, -51)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 4, -50), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 4, -50), Point3(372, 8, -50), Point3(369, 6, -50)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, -74, -44), Point3(186, -40, -44), Point3(183, -57, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -40, -44), Point3(196, -36, -44), Point3(193, -38, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, -36, -44), Point3(208, -52, -44), Point3(204, -44, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, -52, -44), Point3(220, -48, -44), Point3(216, -50, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, -48, -44), Point3(230, -52, -42), Point3(227, -50, -43)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, -52, -42), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, -52, -42), Point3(252, -40, -42), Point3(248, -46, -42)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, -40, -42), Point3(264, -32, -44), Point3(260, -36, -43)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, -32, -44), Point3(274, -24, -44), Point3(271, -28, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, -24, -44), Point3(284, -20, -44), Point3(281, -22, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, -20, -44), Point3(296, -14, -44), Point3(292, -17, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, -14, -44), Point3(308, -10, -44), Point3(304, -12, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, -10, -44), Point3(318, -4, -44), Point3(315, -7, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, -4, -44), Point3(328, -2, -44), Point3(325, -3, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, -2, -44), Point3(340, 2, -44), Point3(336, 0, -44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 2, -44), Point3(352, 4, -42), Point3(348, 3, -43)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 4, -42), Point3(362, 8, -42), Point3(359, 6, -42)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 8, -42), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -48, -36), Point3(196, -44, -36), Point3(193, -46, -36)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, -44, -36), Point3(208, -28, -36), Point3(204, -36, -36)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, -28, -36), Point3(220, -26, -34), Point3(216, -27, -35)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, -26, -34), Point3(230, -36, -34), Point3(227, -31, -34)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, -36, -34), Point3(240, -40, -32), Point3(237, -38, -33)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, -40, -32), Point3(252, -28, -32), Point3(248, -34, -32)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, -28, -32), Point3(264, -24, -34), Point3(260, -26, -33)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, -24, -34), Point3(274, -18, -34), Point3(271, -21, -34)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, -18, -34), Point3(284, -14, -36), Point3(281, -16, -35)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, -14, -36), Point3(296, -10, -36), Point3(292, -12, -36)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, -10, -36), Point3(308, -6, -36), Point3(304, -8, -36)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, -6, -36), Point3(318, -2, -36), Point3(315, -4, -36)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, -2, -36), Point3(328, 0, -36), Point3(325, -1, -36)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 0, -36), Point3(340, 4, -36), Point3(336, 2, -36)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 4, -36), Point3(352, 6, -34), Point3(348, 5, -35)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 6, -34), Point3(362, 8, -32), Point3(359, 7, -33)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 8, -32), Point3(372, 8, -34), Point3(369, 8, -33)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -62, -28), Point3(196, -34, -28), Point3(193, -48, -28)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, -34, -28), Point3(208, -20, -28), Point3(204, -27, -28)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, -20, -28), Point3(220, -20, -26), Point3(216, -20, -27)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, -20, -26), Point3(230, -24, -24), Point3(227, -22, -25)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, -24, -24), Point3(240, -20, -24), Point3(237, -22, -24)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, -20, -24), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, -20, -24), Point3(264, -16, -24), Point3(260, -18, -24)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, -16, -24), Point3(274, -12, -24), Point3(271, -14, -24)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, -12, -24), Point3(284, -8, -26), Point3(281, -10, -25)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, -8, -26), Point3(296, -4, -28), Point3(292, -6, -27)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, -4, -28), Point3(308, -2, -28), Point3(304, -3, -28)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, -2, -28), Point3(318, 0, -28), Point3(315, -1, -28)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 0, -28), Point3(328, 4, -28), Point3(325, 2, -28)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 4, -28), Point3(340, 6, -26), Point3(336, 5, -27)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 6, -26), Point3(352, 8, -24), Point3(348, 7, -25)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 8, -24), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 8, -24), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -64, -18), Point3(196, -32, -18), Point3(193, -48, -18)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, -32, -18), Point3(208, -20, -18), Point3(204, -26, -18)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, -20, -18), Point3(220, -20, -16), Point3(216, -20, -17)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, -10, -14), Point3(252, -12, -14), Point3(248, -11, -14)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, -12, -14), Point3(264, -8, -14), Point3(260, -10, -14)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, -8, -14), Point3(274, -8, -16), Point3(271, -8, -15)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, -8, -16), Point3(284, -4, -16), Point3(281, -6, -16)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, -4, -16), Point3(296, -2, -18), Point3(292, -3, -17)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, -2, -18), Point3(308, 0, -20), Point3(304, -1, -19)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 0, -20), Point3(318, 4, -18), Point3(315, 2, -19)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 4, -18), Point3(328, 6, -16), Point3(325, 5, -17)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 6, -16), Point3(340, 8, -16), Point3(336, 7, -16)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 8, -16), Point3(352, 8, -14), Point3(348, 8, -15)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 8, -14), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 8, -14), Point3(372, 10, -14), Point3(369, 9, -14)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, -70, -8), Point3(186, -58, -8), Point3(183, -64, -8)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -58, -8), Point3(196, -32, -8), Point3(193, -45, -8)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, -32, -8), Point3(208, -24, -8), Point3(204, -28, -8)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, -8, -4), Point3(264, -4, -4), Point3(260, -6, -4)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, -4, -4), Point3(274, -2, -6), Point3(271, -3, -5)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, -2, -6), Point3(284, 0, -8), Point3(281, -1, -7)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 0, -8), Point3(296, 2, -8), Point3(292, 1, -8)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 2, -8), Point3(308, 4, -8), Point3(304, 3, -8)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 4, -8), Point3(318, 6, -8), Point3(315, 5, -8)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 6, -8), Point3(328, 8, -8), Point3(325, 7, -8)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 8, -8), Point3(340, 8, -6), Point3(336, 8, -7)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 8, -6), Point3(352, 8, -4), Point3(348, 8, -5)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 8, -4), Point3(362, 10, -4), Point3(359, 9, -4)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, -4), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, -72, 4), Point3(164, -64, 4), Point3(160, -68, 4)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, -64, 4), Point3(176, -52, 2), Point3(172, -58, 3)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, -52, 2), Point3(186, -42, 0), Point3(183, -47, 1)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -42, 0), Point3(196, -30, 0), Point3(193, -36, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, -30, 0), Point3(208, -14, 0), Point3(204, -22, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 2, 4), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 2, 4), Point3(284, 4, 4), Point3(281, 3, 4)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 4, 4), Point3(296, 4, 0), Point3(292, 4, 2)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 4, 0), Point3(308, 6, 0), Point3(304, 5, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 6, 0), Point3(318, 8, 0), Point3(315, 7, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 8, 0), Point3(328, 8, 4), Point3(325, 8, 2)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 8, 4), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 8, 4), Point3(352, 10, 6), Point3(348, 9, 5)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 6), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 6), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, -68, 16), Point3(152, -56, 14), Point3(149, -62, 15)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, -56, 14), Point3(164, -44, 12), Point3(160, -50, 13)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, -44, 12), Point3(176, -36, 12), Point3(172, -40, 12)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, -36, 12), Point3(186, -28, 10), Point3(183, -32, 11)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -28, 10), Point3(196, -18, 10), Point3(193, -23, 10)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, -18, 10), Point3(208, -8, 12), Point3(204, -13, 11)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, -8, 12), Point3(220, -4, 12), Point3(216, -6, 12)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, -4, 12), Point3(230, -2, 12), Point3(227, -3, 12)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 4, 14), Point3(274, 4, 12), Point3(271, 4, 13)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 4, 12), Point3(284, 6, 12), Point3(281, 5, 12)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 6, 12), Point3(296, 8, 12), Point3(292, 7, 12)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 8, 12), Point3(308, 8, 10), Point3(304, 8, 11)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 8, 10), Point3(318, 8, 12), Point3(315, 8, 11)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 8, 12), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 8, 12), Point3(340, 10, 14), Point3(336, 9, 13)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 14), Point3(352, 10, 16), Point3(348, 10, 15)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 16), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 16), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, -64, 24), Point3(142, -50, 24), Point3(139, -57, 24)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, -50, 24), Point3(152, -38, 24), Point3(149, -44, 24)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, -38, 24), Point3(164, -30, 22), Point3(160, -34, 23)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, -30, 22), Point3(176, -20, 20), Point3(172, -25, 21)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, -20, 20), Point3(186, -14, 20), Point3(183, -17, 20)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -14, 20), Point3(196, -8, 20), Point3(193, -11, 20)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, -8, 20), Point3(208, -4, 20), Point3(204, -6, 20)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, -4, 20), Point3(220, 0, 20), Point3(216, -2, 20)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 0, 20), Point3(230, 4, 22), Point3(227, 2, 21)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 6, 24), Point3(274, 8, 22), Point3(271, 7, 23)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 8, 22), Point3(284, 8, 20), Point3(281, 8, 21)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 8, 20), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 8, 20), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 8, 20), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 8, 20), Point3(328, 10, 20), Point3(325, 9, 20)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 20), Point3(340, 10, 24), Point3(336, 10, 22)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 24), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 24), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 24), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, -64, 32), Point3(132, -48, 34), Point3(128, -56, 33)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, -48, 34), Point3(142, -36, 34), Point3(139, -42, 34)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, -36, 34), Point3(152, -24, 32), Point3(149, -30, 33)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, -24, 32), Point3(164, -16, 32), Point3(160, -20, 32)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, -16, 32), Point3(176, -10, 30), Point3(172, -13, 31)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, -10, 30), Point3(186, -4, 28), Point3(183, -7, 29)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, -4, 28), Point3(196, 0, 28), Point3(193, -2, 28)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 0, 28), Point3(208, 2, 28), Point3(204, 1, 28)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 2, 28), Point3(220, 4, 28), Point3(216, 3, 28)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 4, 28), Point3(230, 4, 30), Point3(227, 4, 29)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 12, 32), Point3(284, 10, 30), Point3(281, 11, 31)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 10, 30), Point3(296, 8, 28), Point3(292, 9, 29)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 8, 28), Point3(308, 10, 28), Point3(304, 9, 28)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 28), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 28), Point3(328, 10, 30), Point3(325, 10, 29)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 30), Point3(340, 10, 32), Point3(336, 10, 31)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 32), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 32), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 32), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, -66, 40), Point3(120, -50, 40), Point3(116, -58, 40)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, -50, 40), Point3(132, -32, 44), Point3(128, -41, 42)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, -32, 44), Point3(142, -20, 44), Point3(139, -26, 44)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, -20, 44), Point3(152, -12, 42), Point3(149, -16, 43)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, -12, 42), Point3(164, -6, 40), Point3(160, -9, 41)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, -6, 40), Point3(176, 0, 40), Point3(172, -3, 40)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 0, 40), Point3(186, 4, 38), Point3(183, 2, 39)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 4, 38), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 4, 38), Point3(208, 6, 38), Point3(204, 5, 38)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 6, 38), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 6, 38), Point3(230, 8, 38), Point3(227, 7, 38)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, 8, 38), Point3(240, 10, 40), Point3(237, 9, 39)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 12, 40), Point3(296, 10, 38), Point3(292, 11, 39)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 38), Point3(308, 10, 36), Point3(304, 10, 37)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 10, 36), Point3(318, 10, 38), Point3(315, 10, 37)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 38), Point3(328, 10, 40), Point3(325, 10, 39)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 40), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 40), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 40), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 40), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, -72, 48), Point3(108, -56, 48), Point3(105, -64, 48)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, -56, 48), Point3(120, -36, 50), Point3(116, -46, 49)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, -36, 50), Point3(132, -22, 52), Point3(128, -29, 51)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, -22, 52), Point3(142, -12, 52), Point3(139, -17, 52)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, -12, 52), Point3(152, -4, 50), Point3(149, -8, 51)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, -4, 50), Point3(164, 0, 48), Point3(160, -2, 49)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 0, 48), Point3(176, 4, 48), Point3(172, 2, 48)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 4, 48), Point3(186, 8, 48), Point3(183, 6, 48)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 8, 48), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 8, 48), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 8, 48), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 8, 48), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, 8, 48), Point3(240, 12, 48), Point3(237, 10, 48)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 16, 48), Point3(296, 12, 46), Point3(292, 14, 47)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 12, 46), Point3(308, 10, 46), Point3(304, 11, 46)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 10, 46), Point3(318, 10, 48), Point3(315, 10, 47)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 48), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 48), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 48), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 48), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 48), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, -74, 56), Point3(98, -60, 56), Point3(95, -67, 56)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, -60, 56), Point3(108, -42, 56), Point3(105, -51, 56)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, -42, 56), Point3(120, -28, 58), Point3(116, -35, 57)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, -28, 58), Point3(132, -12, 60), Point3(128, -20, 59)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, -12, 60), Point3(142, -4, 60), Point3(139, -8, 60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, -4, 60), Point3(152, 4, 60), Point3(149, 0, 60)), 108, 164, 70, 36), 0, 6, 2), // Meadow
  ]
}

fn land_10() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(152, 4, 60), Point3(164, 8, 56), Point3(160, 6, 58)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 8, 56), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 8, 56), Point3(186, 10, 56), Point3(183, 9, 56)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 56), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 56), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 56), Point3(220, 10, 58), Point3(216, 10, 57)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 58), Point3(230, 10, 56), Point3(227, 10, 57)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, 10, 56), Point3(240, 12, 56), Point3(237, 11, 56)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 12, 56), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 16, 56), Point3(308, 10, 56), Point3(304, 13, 56)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 56), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 56), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 56), Point3(340, 10, 58), Point3(336, 10, 57)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 58), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 58), Point3(362, 10, 56), Point3(359, 10, 57)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 56), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, -76, 66), Point3(88, -62, 64), Point3(84, -69, 65)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, -62, 64), Point3(98, -48, 64), Point3(95, -55, 64)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, -48, 64), Point3(108, -30, 66), Point3(105, -39, 65)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, -30, 66), Point3(120, -16, 68), Point3(116, -23, 67)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, -16, 68), Point3(132, -6, 68), Point3(128, -11, 68)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, -6, 68), Point3(142, 2, 68), Point3(139, -2, 68)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, 2, 68), Point3(152, 6, 68), Point3(149, 4, 68)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 6, 68), Point3(164, 8, 66), Point3(160, 7, 67)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 8, 66), Point3(176, 10, 64), Point3(172, 9, 65)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 64), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 64), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 64), Point3(208, 10, 68), Point3(204, 10, 66)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 68), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 68), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 68), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 68), Point3(252, 12, 66), Point3(248, 11, 67)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 16, 64), Point3(308, 12, 64), Point3(304, 14, 64)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 12, 64), Point3(318, 10, 66), Point3(315, 11, 65)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 66), Point3(328, 10, 68), Point3(325, 10, 67)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 68), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 68), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 68), Point3(362, 10, 66), Point3(359, 10, 67)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 66), Point3(372, 10, 64), Point3(369, 10, 65)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, -76, 76), Point3(76, -62, 76), Point3(72, -69, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, -62, 76), Point3(88, -48, 76), Point3(84, -55, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, -48, 76), Point3(98, -34, 74), Point3(95, -41, 75)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, -34, 74), Point3(108, -20, 74), Point3(105, -27, 74)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, -20, 74), Point3(120, -8, 76), Point3(116, -14, 75)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, -8, 76), Point3(132, 0, 76), Point3(128, -4, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, 0, 76), Point3(142, 6, 76), Point3(139, 3, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, 6, 76), Point3(152, 8, 76), Point3(149, 7, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 8, 76), Point3(164, 10, 76), Point3(160, 9, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 76), Point3(176, 10, 74), Point3(172, 10, 75)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 74), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 74), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 74), Point3(208, 10, 76), Point3(204, 10, 75)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 76), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 76), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 76), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 76), Point3(252, 12, 76), Point3(248, 11, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 12, 76), Point3(264, 16, 76), Point3(260, 14, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 18, 76), Point3(318, 12, 76), Point3(315, 15, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 12, 76), Point3(328, 10, 76), Point3(325, 11, 76)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 76), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 76), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 76), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 76), Point3(372, 10, 74), Point3(369, 10, 75)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, -64, 84), Point3(76, -48, 84), Point3(72, -56, 84)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, -48, 84), Point3(88, -36, 84), Point3(84, -42, 84)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, -36, 84), Point3(98, -24, 84), Point3(95, -30, 84)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, -24, 84), Point3(108, -12, 84), Point3(105, -18, 84)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, -12, 84), Point3(120, -2, 84), Point3(116, -7, 84)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, -2, 84), Point3(132, 4, 84), Point3(128, 1, 84)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, 4, 84), Point3(142, 8, 86), Point3(139, 6, 85)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, 8, 86), Point3(152, 10, 84), Point3(149, 9, 85)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 84), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 84), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 84), Point3(186, 10, 82), Point3(183, 10, 83)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 82), Point3(196, 10, 84), Point3(193, 10, 83)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 84), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 84), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 84), Point3(230, 10, 86), Point3(227, 10, 85)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 86), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 86), Point3(252, 10, 84), Point3(248, 10, 85)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 84), Point3(264, 12, 84), Point3(260, 11, 84)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 12, 84), Point3(274, 20, 84), Point3(271, 16, 84)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 86), Point3(340, 10, 88), Point3(336, 10, 87)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 88), Point3(352, 10, 86), Point3(348, 10, 87)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 86), Point3(362, 10, 84), Point3(359, 10, 85)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 84), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, -68, 92), Point3(64, -52, 94), Point3(61, -60, 93)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, -52, 94), Point3(76, -36, 94), Point3(72, -44, 94)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, -36, 94), Point3(88, -24, 94), Point3(84, -30, 94)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, -24, 94), Point3(98, -12, 92), Point3(95, -18, 93)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, -12, 92), Point3(108, -4, 92), Point3(105, -8, 92)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, -4, 92), Point3(120, 4, 92), Point3(116, 0, 92)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 4, 92), Point3(132, 8, 92), Point3(128, 6, 92)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, 8, 92), Point3(142, 10, 94), Point3(139, 9, 93)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 94), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 94), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 94), Point3(176, 10, 92), Point3(172, 10, 93)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 92), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 92), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 92), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 92), Point3(220, 10, 94), Point3(216, 10, 93)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 94), Point3(230, 10, 96), Point3(227, 10, 95)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 96), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 96), Point3(252, 10, 94), Point3(248, 10, 95)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 94), Point3(264, 12, 94), Point3(260, 11, 94)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 12, 94), Point3(274, 20, 92), Point3(271, 16, 93)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 96), Point3(352, 10, 94), Point3(348, 10, 95)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 94), Point3(362, 10, 92), Point3(359, 10, 93)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 92), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, -68, 102), Point3(54, -56, 102), Point3(51, -62, 102)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, -56, 102), Point3(64, -40, 104), Point3(61, -48, 103)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, -40, 104), Point3(76, -24, 104), Point3(72, -32, 104)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, -24, 104), Point3(88, -12, 104), Point3(84, -18, 104)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, -12, 104), Point3(98, -4, 102), Point3(95, -8, 103)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, -4, 102), Point3(108, 2, 100), Point3(105, -1, 101)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 2, 100), Point3(120, 8, 100), Point3(116, 5, 100)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 8, 100), Point3(132, 10, 102), Point3(128, 9, 101)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, 10, 102), Point3(142, 10, 104), Point3(139, 10, 103)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 104), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 104), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 104), Point3(176, 10, 100), Point3(172, 10, 102)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 100), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 100), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 100), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 100), Point3(220, 10, 102), Point3(216, 10, 101)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 102), Point3(230, 10, 104), Point3(227, 10, 103)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 104), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 104), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 104), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 104), Point3(274, 16, 102), Point3(271, 13, 103)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 16, 102), Point3(284, 20, 104), Point3(281, 18, 103)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 104), Point3(362, 10, 102), Point3(359, 10, 103)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 102), Point3(372, 10, 100), Point3(369, 10, 101)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -72, 112), Point3(44, -56, 112), Point3(40, -64, 112)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, -56, 112), Point3(54, -44, 112), Point3(51, -50, 112)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, -44, 112), Point3(64, -28, 112), Point3(61, -36, 112)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, -28, 112), Point3(76, -14, 112), Point3(72, -21, 112)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, -14, 112), Point3(88, -4, 112), Point3(84, -9, 112)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, -4, 112), Point3(98, 2, 112), Point3(95, -1, 112)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, 2, 112), Point3(108, 6, 110), Point3(105, 4, 111)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 6, 110), Point3(120, 8, 110), Point3(116, 7, 110)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 8, 110), Point3(132, 10, 112), Point3(128, 9, 111)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 112), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 112), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 112), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 112), Point3(176, 10, 110), Point3(172, 10, 111)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 110), Point3(186, 10, 108), Point3(183, 10, 109)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 108), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 108), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 108), Point3(220, 10, 112), Point3(216, 10, 110)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 112), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 112), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 112), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 112), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 112), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 112), Point3(284, 20, 112), Point3(281, 15, 112)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 112), Point3(362, 10, 110), Point3(359, 10, 111)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 110), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -60, 120), Point3(44, -46, 120), Point3(40, -53, 120)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, -46, 120), Point3(54, -32, 120), Point3(51, -39, 120)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, -32, 120), Point3(64, -16, 122), Point3(61, -24, 121)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, -16, 122), Point3(76, -6, 122), Point3(72, -11, 122)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, -6, 122), Point3(88, 2, 122), Point3(84, -2, 122)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 2, 122), Point3(98, 6, 120), Point3(95, 4, 121)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, 6, 120), Point3(108, 8, 120), Point3(105, 7, 120)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 8, 120), Point3(120, 10, 120), Point3(116, 9, 120)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 120), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 120), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 120), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 120), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 120), Point3(176, 10, 118), Point3(172, 10, 119)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 118), Point3(186, 10, 116), Point3(183, 10, 117)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 116), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 116), Point3(208, 10, 118), Point3(204, 10, 117)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 118), Point3(220, 10, 120), Point3(216, 10, 119)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 120), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, 10, 120), Point3(240, 10, 122), Point3(237, 10, 121)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 122), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 122), Point3(264, 10, 120), Point3(260, 10, 121)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 120), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 120), Point3(284, 16, 120), Point3(281, 13, 120)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 120), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 120), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -68, 132), Point3(32, -52, 130), Point3(28, -60, 131)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -52, 130), Point3(44, -36, 130), Point3(40, -44, 130)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, -36, 130), Point3(54, -20, 130), Point3(51, -28, 130)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, -20, 130), Point3(64, -8, 132), Point3(61, -14, 131)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, -8, 132), Point3(76, 0, 132), Point3(72, -4, 132)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, 0, 132), Point3(88, 6, 130), Point3(84, 3, 131)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 6, 130), Point3(98, 8, 128), Point3(95, 7, 129)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, 8, 128), Point3(108, 10, 128), Point3(105, 9, 128)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 128), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 128), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 128), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 128), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 128), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 128), Point3(176, 10, 126), Point3(172, 10, 127)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 126), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 126), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 126), Point3(208, 10, 128), Point3(204, 10, 127)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 128), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 128), Point3(230, 10, 130), Point3(227, 10, 129)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 130), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 130), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 130), Point3(264, 10, 128), Point3(260, 10, 129)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 128), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 128), Point3(284, 12, 128), Point3(281, 11, 128)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 128), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 128), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -76, 140), Point3(20, -58, 140), Point3(17, -67, 140)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -58, 140), Point3(32, -40, 140), Point3(28, -49, 140)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -40, 140), Point3(44, -26, 140), Point3(40, -33, 140)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, -26, 140), Point3(54, -12, 140), Point3(51, -19, 140)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, -12, 140), Point3(64, -2, 140), Point3(61, -7, 140)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, -2, 140), Point3(76, 4, 140), Point3(72, 1, 140)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, 4, 140), Point3(88, 8, 140), Point3(84, 6, 140)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 8, 140), Point3(98, 10, 138), Point3(95, 9, 139)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, 10, 138), Point3(108, 10, 136), Point3(105, 10, 137)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 136), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 136), Point3(132, 10, 138), Point3(128, 10, 137)), 108, 164, 70, 36), 0, 6, 2), // Meadow
  ]
}

fn land_11() -> List(Path) {
  [
    Path(Paint(Box(Point3(137, 10, 138), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, 10, 138), Point3(152, 10, 136), Point3(149, 10, 137)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 136), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 136), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 136), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 136), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 136), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 136), Point3(220, 10, 138), Point3(216, 10, 137)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 138), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 138), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 138), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 138), Point3(264, 10, 136), Point3(260, 10, 137)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 136), Point3(274, 10, 138), Point3(271, 10, 137)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 138), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 136), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -68, 148), Point3(20, -48, 148), Point3(17, -58, 148)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -48, 148), Point3(32, -32, 148), Point3(28, -40, 148)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -32, 148), Point3(44, -18, 148), Point3(40, -25, 148)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, -18, 148), Point3(54, -4, 148), Point3(51, -11, 148)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, -4, 148), Point3(64, 4, 148), Point3(61, 0, 148)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 4, 148), Point3(76, 8, 148), Point3(72, 6, 148)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, 8, 148), Point3(88, 10, 148), Point3(84, 9, 148)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 10, 148), Point3(98, 10, 146), Point3(95, 10, 147)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 146), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 146), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 146), Point3(132, 10, 148), Point3(128, 10, 147)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 148), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, 10, 148), Point3(152, 10, 146), Point3(149, 10, 147)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 146), Point3(164, 10, 144), Point3(160, 10, 145)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 144), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 144), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 144), Point3(196, 10, 146), Point3(193, 10, 145)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 146), Point3(208, 10, 148), Point3(204, 10, 147)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 148), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 148), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, 10, 148), Point3(240, 10, 146), Point3(237, 10, 147)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 146), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 146), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 146), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -78, 156), Point3(10, -56, 158), Point3(7, -67, 157)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -56, 158), Point3(20, -40, 158), Point3(17, -48, 158)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -40, 158), Point3(32, -24, 158), Point3(28, -32, 158)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -24, 158), Point3(44, -12, 156), Point3(40, -18, 157)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, -12, 156), Point3(54, 0, 156), Point3(51, -6, 156)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 0, 156), Point3(64, 8, 156), Point3(61, 4, 156)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 8, 156), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, 8, 156), Point3(88, 10, 156), Point3(84, 9, 156)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 156), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 156), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 156), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 156), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 156), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 156), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 156), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 156), Point3(176, 10, 154), Point3(172, 10, 155)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 154), Point3(186, 10, 156), Point3(183, 10, 155)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 156), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 156), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 156), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 156), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, 10, 156), Point3(240, 10, 154), Point3(237, 10, 155)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 154), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 154), Point3(264, 10, 156), Point3(260, 10, 155)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -70, 164), Point3(10, -48, 166), Point3(7, -59, 165)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -48, 166), Point3(20, -32, 166), Point3(17, -40, 166)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -32, 166), Point3(32, -18, 166), Point3(28, -25, 166)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -18, 166), Point3(44, -6, 166), Point3(40, -12, 166)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, -6, 166), Point3(54, 4, 166), Point3(51, -1, 166)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 4, 166), Point3(64, 8, 166), Point3(61, 6, 166)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 166), Point3(76, 10, 164), Point3(72, 9, 165)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 164), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 164), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 164), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 164), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 164), Point3(132, 10, 166), Point3(128, 10, 165)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 166), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 166), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 166), Point3(164, 10, 164), Point3(160, 10, 165)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 164), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 164), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 164), Point3(196, 10, 166), Point3(193, 10, 165)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 166), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 166), Point3(220, 10, 164), Point3(216, 10, 165)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 164), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 164), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 164), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 164), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -60, 172), Point3(10, -42, 174), Point3(7, -51, 173)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -42, 174), Point3(20, -24, 176), Point3(17, -33, 175)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -24, 176), Point3(32, -12, 176), Point3(28, -18, 176)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -12, 176), Point3(44, -2, 176), Point3(40, -7, 176)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, -2, 176), Point3(54, 4, 176), Point3(51, 1, 176)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 4, 176), Point3(64, 8, 176), Point3(61, 6, 176)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 176), Point3(76, 10, 174), Point3(72, 9, 175)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 174), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 10, 174), Point3(98, 10, 172), Point3(95, 10, 173)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, 10, 172), Point3(108, 10, 174), Point3(105, 10, 173)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 174), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 174), Point3(132, 10, 176), Point3(128, 10, 175)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 176), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 176), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 176), Point3(164, 10, 174), Point3(160, 10, 175)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 174), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 174), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 174), Point3(196, 10, 176), Point3(193, 10, 175)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 176), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 176), Point3(220, 10, 174), Point3(216, 10, 175)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 174), Point3(230, 10, 172), Point3(227, 10, 173)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 172), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 172), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 172), Point3(264, 10, 174), Point3(260, 10, 173)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -72, 182), Point3(0, -52, 180), Point3(-4, -62, 181)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -52, 180), Point3(10, -36, 182), Point3(7, -44, 181)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -36, 182), Point3(20, -20, 184), Point3(17, -28, 183)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -20, 184), Point3(32, -8, 184), Point3(28, -14, 184)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -8, 184), Point3(44, 0, 184), Point3(40, -4, 184)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 0, 184), Point3(54, 6, 184), Point3(51, 3, 184)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 6, 184), Point3(64, 8, 184), Point3(61, 7, 184)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 184), Point3(76, 10, 184), Point3(72, 9, 184)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 184), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 184), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 184), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 184), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 184), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 184), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 184), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 184), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 184), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 184), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 184), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 184), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 184), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 184), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, 10, 184), Point3(240, 10, 182), Point3(237, 10, 183)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 182), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 182), Point3(264, 10, 184), Point3(260, 10, 183)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -64, 190), Point3(0, -44, 190), Point3(-4, -54, 190)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -44, 190), Point3(10, -28, 190), Point3(7, -36, 190)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -28, 190), Point3(20, -16, 192), Point3(17, -22, 191)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -16, 192), Point3(32, -4, 192), Point3(28, -10, 192)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -4, 192), Point3(44, 0, 192), Point3(40, -2, 192)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 0, 192), Point3(54, 4, 194), Point3(51, 2, 193)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 4, 194), Point3(64, 8, 192), Point3(61, 6, 193)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 192), Point3(76, 10, 192), Point3(72, 9, 192)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 192), Point3(274, 10, 194), Point3(271, 10, 193)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 194), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 10, 194), Point3(296, 10, 192), Point3(292, 10, 193)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 192), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 192), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 192), Point3(372, 10, 190), Point3(369, 10, 191)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -74, 200), Point3(-12, -54, 200), Point3(-16, -64, 200)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -54, 200), Point3(0, -36, 200), Point3(-4, -45, 200)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -36, 200), Point3(10, -24, 200), Point3(7, -30, 200)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -24, 200), Point3(20, -12, 200), Point3(17, -18, 200)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -12, 200), Point3(32, -4, 200), Point3(28, -8, 200)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -4, 200), Point3(44, 2, 202), Point3(40, -1, 201)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 2, 202), Point3(54, 4, 204), Point3(51, 3, 203)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 4, 204), Point3(64, 8, 202), Point3(61, 6, 203)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 202), Point3(76, 10, 202), Point3(72, 9, 202)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, 10, 202), Point3(88, 10, 200), Point3(84, 10, 201)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 200), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 200), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 200), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 200), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 200), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 200), Point3(220, 10, 202), Point3(216, 10, 201)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 202), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 202), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 202), Point3(252, 10, 200), Point3(248, 10, 201)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 200), Point3(264, 10, 202), Point3(260, 10, 201)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 202), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 202), Point3(284, 10, 204), Point3(281, 10, 203)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 10, 204), Point3(296, 10, 202), Point3(292, 10, 203)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 202), Point3(308, 10, 200), Point3(304, 10, 201)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 200), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 200), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 200), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -64, 212), Point3(-12, -46, 210), Point3(-16, -55, 211)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -46, 210), Point3(0, -32, 208), Point3(-4, -39, 209)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -32, 208), Point3(10, -20, 208), Point3(7, -26, 208)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -20, 208), Point3(20, -8, 208), Point3(17, -14, 208)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -8, 208), Point3(32, -4, 210), Point3(28, -6, 209)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -4, 210), Point3(44, 2, 212), Point3(40, -1, 211)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 2, 212), Point3(54, 6, 212), Point3(51, 4, 212)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 6, 212), Point3(64, 8, 212), Point3(61, 7, 212)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 212), Point3(76, 10, 210), Point3(72, 9, 211)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 210), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 210), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 210), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 210), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
  ]
}

fn land_12() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(120, 10, 210), Point3(132, 10, 208), Point3(128, 10, 209)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 208), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 208), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 208), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 208), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 208), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 208), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 208), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 208), Point3(220, 10, 210), Point3(216, 10, 209)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 210), Point3(230, 10, 212), Point3(227, 10, 211)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 212), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 212), Point3(252, 10, 210), Point3(248, 10, 211)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 210), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 210), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 210), Point3(284, 10, 212), Point3(281, 10, 211)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 212), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 212), Point3(308, 10, 210), Point3(304, 10, 211)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 10, 210), Point3(318, 10, 208), Point3(315, 10, 209)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 208), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 208), Point3(340, 10, 210), Point3(336, 10, 209)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 210), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 210), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 210), Point3(372, 10, 208), Point3(369, 10, 209)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -74, 220), Point3(-24, -54, 220), Point3(-27, -64, 220)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -54, 220), Point3(-12, -40, 220), Point3(-16, -47, 220)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -40, 220), Point3(0, -24, 220), Point3(-4, -32, 220)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -24, 220), Point3(10, -16, 218), Point3(7, -20, 219)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -16, 218), Point3(20, -8, 218), Point3(17, -12, 218)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -8, 218), Point3(32, -2, 220), Point3(28, -5, 219)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, -2, 220), Point3(44, 2, 220), Point3(40, 0, 220)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 2, 220), Point3(54, 6, 220), Point3(51, 4, 220)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 6, 220), Point3(64, 8, 220), Point3(61, 7, 220)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 220), Point3(76, 10, 220), Point3(72, 9, 220)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 220), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 220), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 220), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 220), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 220), Point3(132, 10, 218), Point3(128, 10, 219)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 218), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 218), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 218), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 218), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 218), Point3(186, 10, 216), Point3(183, 10, 217)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 216), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 216), Point3(208, 10, 218), Point3(204, 10, 217)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 218), Point3(220, 10, 220), Point3(216, 10, 219)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 220), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 220), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 220), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 220), Point3(264, 10, 218), Point3(260, 10, 219)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 218), Point3(274, 10, 220), Point3(271, 10, 219)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 220), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 220), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 220), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 10, 220), Point3(318, 10, 218), Point3(315, 10, 219)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 218), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 218), Point3(340, 10, 220), Point3(336, 10, 219)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 220), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 220), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 220), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -64, 230), Point3(-24, -44, 232), Point3(-27, -54, 231)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -44, 232), Point3(-12, -32, 230), Point3(-16, -38, 231)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -32, 230), Point3(0, -20, 228), Point3(-4, -26, 229)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -20, 228), Point3(10, -12, 228), Point3(7, -16, 228)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -12, 228), Point3(20, -6, 228), Point3(17, -9, 228)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -6, 228), Point3(32, 0, 228), Point3(28, -3, 228)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 0, 228), Point3(44, 4, 228), Point3(40, 2, 228)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 4, 228), Point3(54, 6, 228), Point3(51, 5, 228)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 6, 228), Point3(64, 8, 228), Point3(61, 7, 228)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 228), Point3(76, 10, 228), Point3(72, 9, 228)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 228), Point3(186, 10, 226), Point3(183, 10, 227)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 226), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 226), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 226), Point3(220, 10, 228), Point3(216, 10, 227)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 228), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 228), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -72, 238), Point3(-34, -54, 240), Point3(-37, -63, 239)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -54, 240), Point3(-24, -38, 240), Point3(-27, -46, 240)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -38, 240), Point3(-12, -26, 240), Point3(-16, -32, 240)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -26, 240), Point3(0, -18, 238), Point3(-4, -22, 239)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -18, 238), Point3(10, -12, 236), Point3(7, -15, 237)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -12, 236), Point3(20, -4, 236), Point3(17, -8, 236)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -4, 236), Point3(32, 0, 238), Point3(28, -2, 237)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 0, 238), Point3(44, 4, 238), Point3(40, 2, 238)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 4, 238), Point3(54, 8, 238), Point3(51, 6, 238)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 8, 238), Point3(64, 8, 236), Point3(61, 8, 237)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 236), Point3(76, 10, 236), Point3(72, 9, 236)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, 10, 236), Point3(88, 10, 238), Point3(84, 10, 237)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 10, 238), Point3(98, 10, 240), Point3(95, 10, 239)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 240), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 240), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 240), Point3(132, 10, 238), Point3(128, 10, 239)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 238), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 238), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 238), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 238), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 238), Point3(186, 10, 236), Point3(183, 10, 237)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 236), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 236), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 236), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 236), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 236), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 236), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 236), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 236), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 236), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 236), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 236), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 236), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 236), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 236), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 236), Point3(352, 10, 238), Point3(348, 10, 237)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 238), Point3(362, 10, 240), Point3(359, 10, 239)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 240), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -62, 248), Point3(-34, -44, 248), Point3(-37, -53, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -44, 248), Point3(-24, -32, 248), Point3(-27, -38, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -32, 248), Point3(-12, -22, 248), Point3(-16, -27, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -22, 248), Point3(0, -16, 248), Point3(-4, -19, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -16, 248), Point3(10, -8, 248), Point3(7, -12, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -8, 248), Point3(20, -4, 248), Point3(17, -6, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -4, 248), Point3(32, 0, 248), Point3(28, -2, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 0, 248), Point3(44, 4, 248), Point3(40, 2, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 4, 248), Point3(54, 8, 248), Point3(51, 6, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 8, 248), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 248), Point3(76, 10, 248), Point3(72, 9, 248)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 248), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 248), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 248), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 248), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 248), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 248), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 248), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 248), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 248), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 248), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 248), Point3(196, 10, 246), Point3(193, 10, 247)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 246), Point3(208, 10, 244), Point3(204, 10, 245)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 244), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 244), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 244), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 244), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 244), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 244), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 244), Point3(284, 10, 246), Point3(281, 10, 245)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 10, 246), Point3(296, 10, 244), Point3(292, 10, 245)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 244), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 244), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 244), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 244), Point3(340, 10, 246), Point3(336, 10, 245)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 246), Point3(352, 10, 248), Point3(348, 10, 247)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 248), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 248), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -72, 256), Point3(-44, -54, 256), Point3(-48, -63, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -54, 256), Point3(-34, -38, 256), Point3(-37, -46, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -38, 256), Point3(-24, -28, 256), Point3(-27, -33, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -28, 256), Point3(-12, -20, 256), Point3(-16, -24, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -20, 256), Point3(0, -12, 256), Point3(-4, -16, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -12, 256), Point3(10, -8, 256), Point3(7, -10, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -8, 256), Point3(20, -2, 256), Point3(17, -5, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, -2, 256), Point3(32, 2, 256), Point3(28, 0, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 2, 256), Point3(44, 4, 256), Point3(40, 3, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 4, 256), Point3(54, 8, 256), Point3(51, 6, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 8, 256), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 256), Point3(76, 10, 256), Point3(72, 9, 256)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 256), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 256), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 256), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 256), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 256), Point3(132, 10, 258), Point3(128, 10, 257)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 258), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, 10, 258), Point3(152, 10, 256), Point3(149, 10, 257)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 256), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 256), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 256), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 256), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 256), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 256), Point3(220, 10, 254), Point3(216, 10, 255)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 254), Point3(230, 10, 252), Point3(227, 10, 253)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 252), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 252), Point3(252, 10, 254), Point3(248, 10, 253)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 254), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 254), Point3(274, 10, 256), Point3(271, 10, 255)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 256), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 10, 256), Point3(296, 10, 254), Point3(292, 10, 255)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 254), Point3(308, 10, 252), Point3(304, 10, 253)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 252), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 252), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 252), Point3(340, 10, 256), Point3(336, 10, 254)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 256), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 256), Point3(362, 10, 258), Point3(359, 10, 257)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 258), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -60, 264), Point3(-44, -44, 264), Point3(-48, -52, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -44, 264), Point3(-34, -32, 264), Point3(-37, -38, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -32, 264), Point3(-24, -24, 264), Point3(-27, -28, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -24, 264), Point3(-12, -16, 264), Point3(-16, -20, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -16, 264), Point3(0, -10, 264), Point3(-4, -13, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -10, 264), Point3(10, -4, 264), Point3(7, -7, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -4, 264), Point3(20, 0, 264), Point3(17, -2, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, 0, 264), Point3(32, 4, 264), Point3(28, 2, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
  ]
}

fn land_13() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(32, 4, 264), Point3(44, 6, 264), Point3(40, 5, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 6, 264), Point3(54, 8, 264), Point3(51, 7, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 8, 264), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 8, 264), Point3(76, 10, 264), Point3(72, 9, 264)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 264), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 264), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 264), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 10, 264), Point3(120, 10, 266), Point3(116, 10, 265)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 266), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 266), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 266), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 266), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 266), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 266), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 266), Point3(196, 10, 264), Point3(193, 10, 265)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 264), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 264), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 264), Point3(230, 10, 262), Point3(227, 10, 263)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 262), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 262), Point3(252, 10, 264), Point3(248, 10, 263)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 264), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 264), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 264), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 264), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 264), Point3(308, 10, 262), Point3(304, 10, 263)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 262), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 262), Point3(328, 10, 264), Point3(325, 10, 263)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 264), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 264), Point3(352, 10, 266), Point3(348, 10, 265)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 266), Point3(362, 10, 268), Point3(359, 10, 267)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 268), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -68, 272), Point3(-56, -52, 272), Point3(-60, -60, 272)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -52, 272), Point3(-44, -38, 272), Point3(-48, -45, 272)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -38, 272), Point3(-34, -28, 272), Point3(-37, -33, 272)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -28, 272), Point3(-24, -20, 272), Point3(-27, -24, 272)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -20, 272), Point3(-12, -12, 272), Point3(-16, -16, 272)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -12, 272), Point3(0, -8, 272), Point3(-4, -10, 272)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -8, 272), Point3(10, -2, 274), Point3(7, -5, 273)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, -2, 274), Point3(20, 2, 274), Point3(17, 0, 274)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, 2, 274), Point3(32, 4, 274), Point3(28, 3, 274)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 4, 274), Point3(44, 8, 274), Point3(40, 6, 274)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 8, 274), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 8, 274), Point3(64, 10, 274), Point3(61, 9, 274)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 10, 274), Point3(76, 10, 272), Point3(72, 10, 273)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 272), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 272), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, 10, 272), Point3(108, 10, 274), Point3(105, 10, 273)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 274), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 274), Point3(132, 10, 276), Point3(128, 10, 275)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, 10, 276), Point3(142, 10, 274), Point3(139, 10, 275)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 274), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 274), Point3(164, 10, 272), Point3(160, 10, 273)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 272), Point3(176, 10, 274), Point3(172, 10, 273)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 274), Point3(186, 10, 276), Point3(183, 10, 275)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 276), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 276), Point3(208, 10, 274), Point3(204, 10, 275)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 274), Point3(220, 10, 272), Point3(216, 10, 273)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 272), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 272), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 272), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 272), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 272), Point3(274, 10, 274), Point3(271, 10, 273)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 274), Point3(284, 10, 272), Point3(281, 10, 273)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 272), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 272), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 272), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 272), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 272), Point3(340, 10, 274), Point3(336, 10, 273)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 274), Point3(352, 10, 276), Point3(348, 10, 275)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 276), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 276), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -76, 280), Point3(-68, -56, 280), Point3(-71, -66, 280)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -56, 280), Point3(-56, -42, 282), Point3(-60, -49, 281)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -42, 282), Point3(-44, -32, 282), Point3(-48, -37, 282)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -32, 282), Point3(-34, -24, 282), Point3(-37, -28, 282)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -24, 282), Point3(-24, -16, 282), Point3(-27, -20, 282)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -16, 282), Point3(-12, -10, 282), Point3(-16, -13, 282)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -10, 282), Point3(0, -4, 284), Point3(-4, -7, 283)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -4, 284), Point3(10, 0, 284), Point3(7, -2, 284)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 0, 284), Point3(20, 4, 284), Point3(17, 2, 284)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, 4, 284), Point3(32, 6, 284), Point3(28, 5, 284)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 6, 284), Point3(44, 8, 282), Point3(40, 7, 283)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 8, 282), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 8, 282), Point3(64, 10, 282), Point3(61, 9, 282)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 10, 282), Point3(76, 10, 280), Point3(72, 10, 281)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 280), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 280), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, 10, 280), Point3(108, 10, 282), Point3(105, 10, 281)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 10, 282), Point3(120, 10, 284), Point3(116, 10, 283)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 284), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, 10, 284), Point3(142, 10, 282), Point3(139, 10, 283)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 282), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 282), Point3(164, 10, 280), Point3(160, 10, 281)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 280), Point3(176, 10, 282), Point3(172, 10, 281)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 282), Point3(186, 10, 284), Point3(183, 10, 283)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 284), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 284), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 284), Point3(220, 10, 282), Point3(216, 10, 283)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 282), Point3(230, 10, 280), Point3(227, 10, 281)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 280), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 280), Point3(252, 10, 282), Point3(248, 10, 281)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 282), Point3(264, 10, 284), Point3(260, 10, 283)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 284), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 284), Point3(284, 10, 282), Point3(281, 10, 283)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 10, 282), Point3(296, 10, 280), Point3(292, 10, 281)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 280), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 280), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 280), Point3(328, 10, 282), Point3(325, 10, 281)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 282), Point3(340, 10, 284), Point3(336, 10, 283)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 284), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 284), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 284), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -64, 288), Point3(-68, -48, 292), Point3(-71, -56, 290)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -48, 292), Point3(-56, -36, 292), Point3(-60, -42, 292)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -36, 292), Point3(-44, -26, 292), Point3(-48, -31, 292)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -26, 292), Point3(-34, -20, 292), Point3(-37, -23, 292)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -20, 292), Point3(-24, -12, 292), Point3(-27, -16, 292)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -12, 292), Point3(-12, -8, 292), Point3(-16, -10, 292)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -8, 292), Point3(0, -2, 292), Point3(-4, -5, 292)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, -2, 292), Point3(10, 2, 292), Point3(7, 0, 292)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 2, 292), Point3(20, 4, 292), Point3(17, 3, 292)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, 4, 292), Point3(32, 8, 292), Point3(28, 6, 292)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 8, 292), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 8, 292), Point3(54, 8, 290), Point3(51, 8, 291)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 8, 290), Point3(64, 10, 290), Point3(61, 9, 290)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 290), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 290), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 290), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 290), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 10, 290), Point3(120, 10, 292), Point3(116, 10, 291)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 292), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 292), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, 10, 292), Point3(152, 10, 290), Point3(149, 10, 291)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 290), Point3(164, 10, 288), Point3(160, 10, 289)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 288), Point3(176, 10, 290), Point3(172, 10, 289)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 290), Point3(186, 10, 292), Point3(183, 10, 291)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 292), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 292), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 292), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 292), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 292), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 292), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 292), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 292), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 292), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 10, 292), Point3(296, 10, 290), Point3(292, 10, 291)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 290), Point3(308, 10, 288), Point3(304, 10, 289)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 10, 288), Point3(318, 10, 290), Point3(315, 10, 289)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 290), Point3(328, 10, 292), Point3(325, 10, 291)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 292), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 292), Point3(352, 10, 294), Point3(348, 10, 293)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 294), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 294), Point3(372, 10, 292), Point3(369, 10, 293)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -68, 298), Point3(-78, -54, 298), Point3(-81, -61, 298)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -54, 298), Point3(-68, -40, 300), Point3(-71, -47, 299)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -40, 300), Point3(-56, -30, 300), Point3(-60, -35, 300)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -30, 300), Point3(-44, -20, 302), Point3(-48, -25, 301)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -20, 302), Point3(-34, -14, 302), Point3(-37, -17, 302)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -14, 302), Point3(-24, -8, 300), Point3(-27, -11, 301)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -8, 300), Point3(-12, -4, 300), Point3(-16, -6, 300)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, -4, 300), Point3(0, 0, 300), Point3(-4, -2, 300)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, 0, 300), Point3(10, 4, 300), Point3(7, 2, 300)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 4, 300), Point3(20, 6, 300), Point3(17, 5, 300)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, 6, 300), Point3(32, 8, 300), Point3(28, 7, 300)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 8, 300), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 8, 300), Point3(54, 10, 300), Point3(51, 9, 300)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 300), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 300), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, 10, 300), Point3(88, 10, 298), Point3(84, 10, 299)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 298), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 298), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 10, 298), Point3(120, 10, 300), Point3(116, 10, 299)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 300), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 300), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 300), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 300), Point3(164, 10, 298), Point3(160, 10, 299)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 298), Point3(176, 10, 300), Point3(172, 10, 299)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 300), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 300), Point3(196, 10, 302), Point3(193, 10, 301)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 302), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 302), Point3(220, 10, 300), Point3(216, 10, 301)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 300), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 300), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 300), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 300), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 300), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 300), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 300), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 300), Point3(308, 10, 298), Point3(304, 10, 299)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 10, 298), Point3(318, 10, 300), Point3(315, 10, 299)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 300), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 300), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 300), Point3(352, 10, 302), Point3(348, 10, 301)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 302), Point3(362, 10, 304), Point3(359, 10, 303)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 304), Point3(372, 10, 302), Point3(369, 10, 303)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -72, 308), Point3(-88, -56, 308), Point3(-92, -64, 308)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -56, 308), Point3(-78, -44, 308), Point3(-81, -50, 308)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -44, 308), Point3(-68, -32, 308), Point3(-71, -38, 308)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -32, 308), Point3(-56, -24, 310), Point3(-60, -28, 309)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -24, 310), Point3(-44, -16, 312), Point3(-48, -20, 311)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -16, 312), Point3(-34, -12, 312), Point3(-37, -14, 312)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -12, 312), Point3(-24, -6, 310), Point3(-27, -9, 311)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -6, 310), Point3(-12, 0, 310), Point3(-16, -3, 310)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, 0, 310), Point3(0, 2, 308), Point3(-4, 1, 309)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, 2, 308), Point3(10, 4, 308), Point3(7, 3, 308)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 4, 308), Point3(20, 8, 308), Point3(17, 6, 308)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 8, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 8, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 8, 308), Point3(54, 10, 308), Point3(51, 9, 308)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 308), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 308), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 308), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 308), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 308), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
  ]
}

fn land_14() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(176, 10, 308), Point3(186, 10, 310), Point3(183, 10, 309)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 310), Point3(196, 10, 312), Point3(193, 10, 311)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 312), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 312), Point3(220, 10, 310), Point3(216, 10, 311)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 310), Point3(230, 10, 308), Point3(227, 10, 309)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 308), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 308), Point3(252, 10, 310), Point3(248, 10, 309)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 310), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 310), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 310), Point3(284, 10, 308), Point3(281, 10, 309)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 308), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 308), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 308), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 308), Point3(352, 10, 310), Point3(348, 10, 309)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 310), Point3(362, 10, 312), Point3(359, 10, 311)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 312), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -60, 316), Point3(-88, -48, 316), Point3(-92, -54, 316)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -48, 316), Point3(-78, -36, 316), Point3(-81, -42, 316)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -36, 316), Point3(-68, -28, 318), Point3(-71, -32, 317)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -28, 318), Point3(-56, -20, 320), Point3(-60, -24, 319)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -20, 320), Point3(-44, -12, 320), Point3(-48, -16, 320)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -12, 320), Point3(-34, -8, 320), Point3(-37, -10, 320)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -8, 320), Point3(-24, -4, 320), Point3(-27, -6, 320)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, -4, 320), Point3(-12, 0, 320), Point3(-16, -2, 320)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, 0, 320), Point3(0, 4, 318), Point3(-4, 2, 319)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, 4, 318), Point3(10, 6, 316), Point3(7, 5, 317)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 6, 316), Point3(20, 8, 316), Point3(17, 7, 316)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 8, 316), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 8, 316), Point3(44, 10, 318), Point3(40, 9, 317)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 10, 318), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 10, 318), Point3(64, 10, 320), Point3(61, 10, 319)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 10, 320), Point3(76, 10, 318), Point3(72, 10, 319)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(76, 10, 318), Point3(88, 10, 316), Point3(84, 10, 317)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 316), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 316), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 316), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 316), Point3(132, 10, 318), Point3(128, 10, 317)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 318), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 318), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 318), Point3(164, 10, 316), Point3(160, 10, 317)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 316), Point3(176, 10, 318), Point3(172, 10, 317)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 318), Point3(186, 10, 320), Point3(183, 10, 319)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 320), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 320), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 320), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 320), Point3(230, 10, 318), Point3(227, 10, 319)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 318), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 318), Point3(252, 10, 320), Point3(248, 10, 319)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 320), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 320), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 320), Point3(284, 10, 318), Point3(281, 10, 319)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 10, 318), Point3(296, 10, 316), Point3(292, 10, 317)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 316), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 316), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 316), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 316), Point3(340, 10, 318), Point3(336, 10, 317)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(340, 10, 318), Point3(352, 10, 320), Point3(348, 10, 319)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 320), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 320), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -48, 324), Point3(-88, -38, 324), Point3(-92, -43, 324)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -38, 324), Point3(-78, -30, 324), Point3(-81, -34, 324)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -30, 324), Point3(-68, -24, 326), Point3(-71, -27, 325)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -24, 326), Point3(-56, -16, 328), Point3(-60, -20, 327)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -16, 328), Point3(-44, -8, 328), Point3(-48, -12, 328)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -8, 328), Point3(-34, -4, 328), Point3(-37, -6, 328)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, -4, 328), Point3(-24, 0, 328), Point3(-27, -2, 328)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, 0, 328), Point3(-12, 4, 328), Point3(-16, 2, 328)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, 4, 328), Point3(0, 6, 328), Point3(-4, 5, 328)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, 6, 328), Point3(10, 8, 326), Point3(7, 7, 327)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 8, 326), Point3(20, 8, 324), Point3(17, 8, 325)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, 8, 324), Point3(32, 8, 326), Point3(28, 8, 325)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 8, 326), Point3(44, 10, 326), Point3(40, 9, 326)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 10, 326), Point3(54, 10, 328), Point3(51, 10, 327)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 10, 328), Point3(98, 10, 326), Point3(95, 10, 327)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 326), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 10, 326), Point3(120, 10, 328), Point3(116, 10, 327)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 328), Point3(284, 10, 326), Point3(281, 10, 327)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 326), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 326), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 326), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 326), Point3(328, 10, 328), Point3(325, 10, 327)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 328), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 328), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -36, 336), Point3(-88, -32, 334), Point3(-92, -34, 335)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -32, 334), Point3(-78, -24, 334), Point3(-81, -28, 334)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -24, 334), Point3(-68, -16, 336), Point3(-71, -20, 335)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -16, 336), Point3(-56, -12, 336), Point3(-60, -14, 336)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -12, 336), Point3(-44, -4, 338), Point3(-48, -8, 337)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -4, 338), Point3(-34, 0, 340), Point3(-37, -2, 339)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, 0, 340), Point3(-24, 4, 340), Point3(-27, 2, 340)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, 4, 340), Point3(-12, 4, 338), Point3(-16, 4, 339)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, 4, 338), Point3(0, 8, 336), Point3(-4, 6, 337)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(5, 8, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(15, 8, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, 8, 336), Point3(32, 10, 334), Point3(28, 9, 335)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 10, 334), Point3(44, 10, 336), Point3(40, 10, 335)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 336), Point3(196, 10, 338), Point3(193, 10, 337)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 338), Point3(208, 10, 336), Point3(204, 10, 337)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 336), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 336), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 336), Point3(362, 10, 338), Point3(359, 10, 337)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 338), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -30, 344), Point3(-88, -24, 344), Point3(-92, -27, 344)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -24, 344), Point3(-78, -18, 344), Point3(-81, -21, 344)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -18, 344), Point3(-68, -12, 344), Point3(-71, -15, 344)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -12, 344), Point3(-56, -6, 346), Point3(-60, -9, 345)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -6, 346), Point3(-44, -2, 348), Point3(-48, -4, 347)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, -2, 348), Point3(-34, 2, 348), Point3(-37, 0, 348)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, 2, 348), Point3(-24, 4, 348), Point3(-27, 3, 348)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, 4, 348), Point3(-12, 8, 348), Point3(-16, 6, 348)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-6, 8, 348), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, 8, 348), Point3(10, 8, 344), Point3(7, 8, 346)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 8, 344), Point3(20, 10, 344), Point3(17, 9, 344)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 10, 344), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 10, 344), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 10, 344), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 344), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 344), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 344), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 344), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 344), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 10, 344), Point3(120, 10, 346), Point3(116, 10, 345)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 346), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 346), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 346), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 346), Point3(164, 10, 344), Point3(160, 10, 345)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 344), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 344), Point3(186, 10, 346), Point3(183, 10, 345)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 346), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 346), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 346), Point3(220, 10, 344), Point3(216, 10, 345)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 344), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 344), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 344), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 344), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 344), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 344), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 344), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 344), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 10, 344), Point3(318, 10, 346), Point3(315, 10, 345)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 346), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 346), Point3(340, 10, 348), Point3(336, 10, 347)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 348), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 348), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 348), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -24, 352), Point3(-88, -16, 352), Point3(-92, -20, 352)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -16, 352), Point3(-78, -12, 354), Point3(-81, -14, 353)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -12, 354), Point3(-68, -8, 356), Point3(-71, -10, 355)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -8, 356), Point3(-56, -2, 356), Point3(-60, -5, 356)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, -2, 356), Point3(-44, 2, 356), Point3(-48, 0, 356)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, 2, 356), Point3(-34, 4, 358), Point3(-37, 3, 357)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, 4, 358), Point3(-24, 8, 358), Point3(-27, 6, 358)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, 8, 358), Point3(-12, 8, 356), Point3(-16, 8, 357)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-6, 8, 356), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, 8, 356), Point3(10, 10, 356), Point3(7, 9, 356)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 10, 356), Point3(20, 10, 352), Point3(17, 10, 354)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 10, 352), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 10, 352), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 10, 352), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 352), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 352), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 352), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 10, 352), Point3(98, 10, 354), Point3(95, 10, 353)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 354), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 10, 354), Point3(120, 10, 356), Point3(116, 10, 355)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 356), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(132, 10, 356), Point3(142, 10, 354), Point3(139, 10, 355)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 354), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 354), Point3(164, 10, 352), Point3(160, 10, 353)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 352), Point3(176, 10, 354), Point3(172, 10, 353)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 354), Point3(186, 10, 356), Point3(183, 10, 355)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 356), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 356), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 356), Point3(220, 10, 354), Point3(216, 10, 355)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 354), Point3(230, 10, 352), Point3(227, 10, 353)), 108, 164, 70, 36), 0, 6, 2), // Meadow
  ]
}

fn land_15() -> List(Path) {
  [
    Path(Paint(Box(Point3(235, 10, 352), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 352), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 352), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 352), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 352), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 352), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 352), Point3(308, 10, 354), Point3(304, 10, 353)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 10, 354), Point3(318, 10, 356), Point3(315, 10, 355)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 356), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 356), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 356), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 356), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 356), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -16, 364), Point3(-88, -12, 364), Point3(-92, -14, 364)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -12, 364), Point3(-78, -8, 364), Point3(-81, -10, 364)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -8, 364), Point3(-68, -4, 364), Point3(-71, -6, 364)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, -4, 364), Point3(-56, 0, 364), Point3(-60, -2, 364)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, 0, 364), Point3(-44, 4, 366), Point3(-48, 2, 365)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, 4, 366), Point3(-34, 6, 366), Point3(-37, 5, 366)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, 6, 366), Point3(-24, 8, 368), Point3(-27, 7, 367)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, 8, 368), Point3(-12, 8, 366), Point3(-16, 8, 367)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, 8, 366), Point3(0, 10, 364), Point3(-4, 9, 365)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(5, 10, 364), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 10, 364), Point3(20, 10, 362), Point3(17, 10, 363)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, 10, 362), Point3(32, 10, 360), Point3(28, 10, 361)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 10, 360), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 10, 360), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 360), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 10, 360), Point3(76, 10, 362), Point3(72, 10, 361)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 362), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 362), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(98, 10, 362), Point3(108, 10, 364), Point3(105, 10, 363)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 364), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 364), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 364), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(142, 10, 364), Point3(152, 10, 362), Point3(149, 10, 363)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 362), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 362), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 362), Point3(186, 10, 364), Point3(183, 10, 363)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 364), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 364), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 364), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 364), Point3(230, 10, 362), Point3(227, 10, 363)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, 10, 362), Point3(240, 10, 360), Point3(237, 10, 361)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 360), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 360), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 360), Point3(274, 10, 362), Point3(271, 10, 361)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 362), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 362), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 362), Point3(308, 10, 364), Point3(304, 10, 363)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 364), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 364), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 364), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 364), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 364), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 364), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -10, 372), Point3(-88, -6, 372), Point3(-92, -8, 372)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -6, 372), Point3(-78, -4, 372), Point3(-81, -5, 372)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, -4, 372), Point3(-68, 0, 372), Point3(-71, -2, 372)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, 0, 372), Point3(-56, 4, 374), Point3(-60, 2, 373)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, 4, 374), Point3(-44, 6, 374), Point3(-48, 5, 374)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, 6, 374), Point3(-34, 8, 376), Point3(-37, 7, 375)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-29, 8, 376), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, 8, 376), Point3(-12, 8, 374), Point3(-16, 8, 375)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, 8, 374), Point3(0, 10, 374), Point3(-4, 9, 374)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, 10, 374), Point3(10, 10, 372), Point3(7, 10, 373)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(15, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(20, 10, 372), Point3(32, 10, 370), Point3(28, 10, 371)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 10, 370), Point3(44, 10, 368), Point3(40, 10, 369)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 10, 368), Point3(54, 10, 370), Point3(51, 10, 369)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 10, 370), Point3(64, 10, 372), Point3(61, 10, 371)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 372), Point3(196, 10, 374), Point3(193, 10, 373)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 374), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 374), Point3(220, 10, 372), Point3(216, 10, 373)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(230, 10, 372), Point3(240, 10, 370), Point3(237, 10, 371)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 370), Point3(252, 10, 368), Point3(248, 10, 369)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 368), Point3(264, 10, 370), Point3(260, 10, 369)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 370), Point3(274, 10, 372), Point3(271, 10, 371)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 372), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 372), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -6, 380), Point3(-88, -2, 380), Point3(-92, -4, 380)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, -2, 380), Point3(-78, 0, 380), Point3(-81, -1, 380)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, 0, 380), Point3(-68, 4, 380), Point3(-71, 2, 380)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, 4, 380), Point3(-56, 6, 382), Point3(-60, 5, 381)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, 6, 382), Point3(-44, 8, 382), Point3(-48, 7, 382)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, 8, 382), Point3(-34, 8, 384), Point3(-37, 8, 383)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-29, 8, 384), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, 8, 384), Point3(-12, 10, 382), Point3(-16, 9, 383)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-6, 10, 382), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(0, 10, 382), Point3(10, 10, 380), Point3(7, 10, 381)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(15, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(176, 10, 380), Point3(186, 10, 382), Point3(183, 10, 381)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 382), Point3(196, 10, 384), Point3(193, 10, 383)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 384), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 384), Point3(220, 10, 382), Point3(216, 10, 383)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 382), Point3(230, 10, 380), Point3(227, 10, 381)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(240, 10, 380), Point3(252, 10, 378), Point3(248, 10, 379)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 378), Point3(264, 10, 380), Point3(260, 10, 379)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 380), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 380), Point3(340, 10, 382), Point3(336, 10, 381)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 382), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 382), Point3(362, 10, 380), Point3(359, 10, 381)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 380), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -2, 388), Point3(-88, 0, 390), Point3(-92, -1, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, 0, 390), Point3(-78, 4, 388), Point3(-81, 2, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-73, 4, 388), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, 4, 388), Point3(-56, 8, 390), Point3(-60, 6, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-50, 8, 390), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-39, 8, 390), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, 8, 390), Point3(-24, 10, 390), Point3(-27, 9, 390)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-18, 10, 390), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-12, 10, 390), Point3(0, 10, 388), Point3(-4, 10, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(5, 10, 388), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(15, 10, 388), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 10, 388), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 10, 388), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 10, 388), Point3(54, 10, 390), Point3(51, 10, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 10, 390), Point3(64, 10, 392), Point3(61, 10, 391)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 392), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 392), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 10, 392), Point3(98, 10, 390), Point3(95, 10, 391)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 390), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 390), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 390), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 390), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 390), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 390), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(164, 10, 390), Point3(176, 10, 392), Point3(172, 10, 391)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 392), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 392), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 392), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 392), Point3(220, 10, 390), Point3(216, 10, 391)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 390), Point3(230, 10, 388), Point3(227, 10, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 388), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 388), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 388), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 388), Point3(274, 10, 390), Point3(271, 10, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 390), Point3(284, 10, 392), Point3(281, 10, 391)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 392), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(296, 10, 392), Point3(308, 10, 390), Point3(304, 10, 391)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(308, 10, 390), Point3(318, 10, 388), Point3(315, 10, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 388), Point3(328, 10, 390), Point3(325, 10, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 390), Point3(340, 10, 392), Point3(336, 10, 391)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 392), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 392), Point3(362, 10, 390), Point3(359, 10, 391)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 390), Point3(372, 10, 388), Point3(369, 10, 389)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, 2, 398), Point3(-88, 4, 398), Point3(-92, 3, 398)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, 4, 398), Point3(-78, 4, 396), Point3(-81, 4, 397)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, 4, 396), Point3(-68, 8, 396), Point3(-71, 6, 396)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-62, 8, 396), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, 8, 396), Point3(-44, 8, 398), Point3(-48, 8, 397)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, 8, 398), Point3(-34, 10, 398), Point3(-37, 9, 398)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-34, 10, 398), Point3(-24, 10, 400), Point3(-27, 10, 399)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, 10, 400), Point3(-12, 10, 398), Point3(-16, 10, 399)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-6, 10, 398), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(5, 10, 398), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(10, 10, 398), Point3(20, 10, 396), Point3(17, 10, 397)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 10, 396), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(32, 10, 396), Point3(44, 10, 398), Point3(40, 10, 397)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 10, 398), Point3(54, 10, 400), Point3(51, 10, 399)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 400), Point3(230, 10, 396), Point3(227, 10, 398)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 396), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 396), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 396), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 396), Point3(274, 10, 400), Point3(271, 10, 398)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
  ]
}

fn land_16() -> List(Path) {
  [
    Path(Paint(Box(Point3(290, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 400), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 400), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, 4, 408), Point3(-88, 6, 406), Point3(-92, 5, 407)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, 6, 406), Point3(-78, 8, 404), Point3(-81, 7, 405)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-73, 8, 404), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-62, 8, 404), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, 8, 404), Point3(-44, 10, 406), Point3(-48, 9, 405)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, 10, 406), Point3(-34, 10, 408), Point3(-37, 10, 407)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-29, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-18, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-6, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(5, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(15, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 10, 408), Point3(64, 10, 410), Point3(61, 10, 409)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 410), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 410), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 10, 410), Point3(98, 10, 408), Point3(95, 10, 409)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 10, 408), Point3(120, 10, 410), Point3(116, 10, 409)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 410), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 410), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 410), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 410), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 410), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 410), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 410), Point3(196, 10, 408), Point3(193, 10, 409)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 408), Point3(230, 10, 404), Point3(227, 10, 406)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 404), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 404), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 404), Point3(264, 10, 406), Point3(260, 10, 405)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 406), Point3(274, 10, 408), Point3(271, 10, 407)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(279, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 408), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 408), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, 6, 416), Point3(-88, 8, 414), Point3(-92, 7, 415)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, 8, 414), Point3(-78, 8, 412), Point3(-81, 8, 413)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-73, 8, 412), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, 8, 412), Point3(-56, 10, 414), Point3(-60, 9, 413)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-56, 10, 414), Point3(-44, 10, 416), Point3(-48, 10, 415)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-39, 10, 416), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-29, 10, 416), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-18, 10, 416), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-6, 10, 416), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(5, 10, 416), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(15, 10, 416), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 10, 416), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 10, 416), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(44, 10, 416), Point3(54, 10, 418), Point3(51, 10, 417)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 418), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(64, 10, 418), Point3(76, 10, 420), Point3(72, 10, 419)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 420), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(88, 10, 420), Point3(98, 10, 418), Point3(95, 10, 419)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 418), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(108, 10, 418), Point3(120, 10, 420), Point3(116, 10, 419)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 420), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 420), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 420), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 420), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 420), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 420), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 420), Point3(196, 10, 418), Point3(193, 10, 419)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 418), Point3(208, 10, 416), Point3(204, 10, 417)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 416), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 416), Point3(230, 10, 414), Point3(227, 10, 415)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 414), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 414), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(252, 10, 414), Point3(264, 10, 416), Point3(260, 10, 415)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 416), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 416), Point3(284, 10, 418), Point3(281, 10, 417)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 418), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 418), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 418), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 418), Point3(328, 10, 416), Point3(325, 10, 417)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 416), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 416), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(352, 10, 416), Point3(362, 10, 418), Point3(359, 10, 417)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(367, 10, 418), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-94, 8, 424), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, 8, 424), Point3(-78, 8, 422), Point3(-81, 8, 423)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-78, 8, 422), Point3(-68, 10, 424), Point3(-71, 9, 423)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-62, 10, 424), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-50, 10, 424), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-39, 10, 424), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-29, 10, 424), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-24, 10, 424), Point3(-12, 10, 426), Point3(-16, 10, 425)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-6, 10, 426), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(5, 10, 426), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(15, 10, 426), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 10, 426), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 10, 426), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 10, 426), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(54, 10, 426), Point3(64, 10, 428), Point3(61, 10, 427)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 428), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 428), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 428), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 428), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 428), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(126, 10, 428), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 428), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 428), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(158, 10, 428), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 428), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 428), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(186, 10, 428), Point3(196, 10, 426), Point3(193, 10, 427)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(196, 10, 426), Point3(208, 10, 424), Point3(204, 10, 425)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(214, 10, 424), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(225, 10, 424), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 424), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 424), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 424), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(269, 10, 424), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 424), Point3(284, 10, 426), Point3(281, 10, 425)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(284, 10, 426), Point3(296, 10, 428), Point3(292, 10, 427)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 428), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 428), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(318, 10, 428), Point3(328, 10, 426), Point3(325, 10, 427)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(334, 10, 426), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 426), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 426), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 426), Point3(372, 10, 428), Point3(369, 10, 427)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-94, 8, 432), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-88, 8, 432), Point3(-78, 10, 432), Point3(-81, 9, 432)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-73, 10, 432), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-68, 10, 432), Point3(-56, 10, 434), Point3(-60, 10, 433)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-50, 10, 434), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-44, 10, 434), Point3(-34, 10, 436), Point3(-37, 10, 435)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-29, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-18, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(-6, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(5, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(15, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(26, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(38, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(49, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(59, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(70, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(82, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(93, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(103, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(114, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(120, 10, 436), Point3(132, 10, 438), Point3(128, 10, 437)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(137, 10, 438), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(147, 10, 438), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(152, 10, 438), Point3(164, 10, 436), Point3(160, 10, 437)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(170, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(181, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(191, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(202, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(208, 10, 436), Point3(220, 10, 434), Point3(216, 10, 435)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(220, 10, 434), Point3(230, 10, 432), Point3(227, 10, 433)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(235, 10, 432), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(246, 10, 432), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(258, 10, 432), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(264, 10, 432), Point3(274, 10, 434), Point3(271, 10, 433)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(274, 10, 434), Point3(284, 10, 436), Point3(281, 10, 435)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(290, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(302, 10, 436), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(313, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(323, 10, 436), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(328, 10, 436), Point3(340, 10, 434), Point3(336, 10, 435)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(346, 10, 434), Point3(12, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Box(Point3(357, 10, 434), Point3(10, 0, 0)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(362, 10, 434), Point3(372, 10, 436), Point3(369, 10, 435)), 108, 164, 70, 36), 0, 6, 2), // Meadow
    Path(Paint(Triangle(Point3(-100, -64, 312), Point3(-100, -48, 324), Point3(-98, -56, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-100, -48, 324), Point3(-100, -36, 336), Point3(-98, -42, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-100, -36, 336), Point3(-100, -26, 348), Point3(-98, -31, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-100, -26, 348), Point3(-100, -18, 360), Point3(-98, -22, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-100, -18, 360), Point3(-100, -10, 372), Point3(-98, -14, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-100, -10, 372), Point3(-100, -4, 384), Point3(-98, -7, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-100, -4, 384), Point3(-100, 0, 396), Point3(-98, -2, 390)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-100, 0, 396), Point3(-98, 4, 408), Point3(-97, 2, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-100, 8, 420), Point3(-98, 4, 408), Point3(-97, 6, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-100, 8, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-86, -62, 300), Point3(-84, -76, 288), Point3(-83, -69, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-86, -62, 300), Point3(-86, -48, 312), Point3(-84, -55, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-88, -36, 324), Point3(-86, -48, 312), Point3(-85, -42, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-88, -36, 324), Point3(-86, -28, 336), Point3(-85, -32, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-86, -28, 336), Point3(-86, -20, 348), Point3(-84, -24, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-88, -12, 360), Point3(-86, -20, 348), Point3(-85, -16, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-88, -12, 360), Point3(-88, -6, 372), Point3(-86, -9, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-88, -6, 372), Point3(-88, 0, 384), Point3(-86, -3, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-88, 0, 384), Point3(-88, 4, 396), Point3(-86, 2, 390)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-88, 4, 396), Point3(-88, 6, 408), Point3(-86, 5, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-88, 6, 408), Point3(-88, 8, 420), Point3(-86, 7, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-88, 8, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-72, -70, 276), Point3(-72, -56, 288), Point3(-70, -63, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-72, -56, 288), Point3(-72, -44, 300), Point3(-70, -50, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-72, -44, 300), Point3(-72, -36, 312), Point3(-70, -40, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-72, -36, 312), Point3(-72, -28, 324), Point3(-70, -32, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-72, -28, 324), Point3(-72, -20, 336), Point3(-70, -24, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-72, -20, 336), Point3(-72, -12, 348), Point3(-70, -16, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-74, -8, 360), Point3(-72, -12, 348), Point3(-71, -10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-76, -2, 372), Point3(-74, -8, 360), Point3(-73, -5, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-76, -2, 372), Point3(-76, 2, 384), Point3(-74, 0, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-76, 2, 384), Point3(-76, 4, 396), Point3(-74, 3, 390)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-76, 4, 396), Point3(-76, 8, 408), Point3(-74, 6, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-76, 8, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-76, 8, 420), Point3(-76, 10, 432), Point3(-74, 9, 426)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-60, -64, 264), Point3(-60, -52, 276), Point3(-58, -58, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-60, -52, 276), Point3(-60, -42, 288), Point3(-58, -47, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-60, -42, 288), Point3(-60, -34, 300), Point3(-58, -38, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-60, -34, 300), Point3(-60, -28, 312), Point3(-58, -31, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-60, -28, 312), Point3(-60, -20, 324), Point3(-58, -24, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
  ]
}

fn land_17() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(-60, -20, 324), Point3(-60, -12, 336), Point3(-58, -16, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-60, -12, 336), Point3(-60, -8, 348), Point3(-58, -10, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-60, -8, 348), Point3(-60, -2, 360), Point3(-58, -5, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-60, -2, 360), Point3(-60, 2, 372), Point3(-58, 0, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-62, 4, 384), Point3(-60, 2, 372), Point3(-59, 3, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-62, 4, 384), Point3(-62, 8, 396), Point3(-60, 6, 390)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-64, 8, 408), Point3(-62, 8, 396), Point3(-61, 8, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-64, 8, 408), Point3(-64, 10, 420), Point3(-62, 9, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-64, 10, 420), Point3(-62, 10, 432), Point3(-61, 10, 426)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -78, 240), Point3(-48, -62, 252), Point3(-46, -70, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -62, 252), Point3(-48, -48, 264), Point3(-46, -55, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -48, 264), Point3(-48, -36, 276), Point3(-46, -42, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -36, 276), Point3(-48, -32, 288), Point3(-46, -34, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -32, 288), Point3(-48, -24, 300), Point3(-46, -28, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -24, 300), Point3(-48, -20, 312), Point3(-46, -22, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -20, 312), Point3(-48, -12, 324), Point3(-46, -16, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -12, 324), Point3(-48, -8, 336), Point3(-46, -10, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -8, 336), Point3(-48, -2, 348), Point3(-46, -5, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, -2, 348), Point3(-48, 2, 360), Point3(-46, 0, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, 2, 360), Point3(-48, 4, 372), Point3(-46, 3, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, 4, 372), Point3(-48, 8, 384), Point3(-46, 6, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-48, 8, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-48, 8, 396), Point3(-48, 10, 408), Point3(-46, 9, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-48, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-48, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-38, -72, 228), Point3(-36, -56, 240), Point3(-35, -64, 234)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, -56, 240), Point3(-36, -44, 252), Point3(-34, -50, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, -44, 252), Point3(-34, -32, 264), Point3(-33, -38, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-34, -32, 264), Point3(-34, -26, 276), Point3(-32, -29, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, -20, 288), Point3(-34, -26, 276), Point3(-33, -23, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, -20, 288), Point3(-36, -16, 300), Point3(-34, -18, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, -16, 300), Point3(-36, -12, 312), Point3(-34, -14, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, -12, 312), Point3(-36, -8, 324), Point3(-34, -10, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, -8, 324), Point3(-36, -4, 336), Point3(-34, -6, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, -4, 336), Point3(-36, 2, 348), Point3(-34, -1, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, 2, 348), Point3(-36, 4, 360), Point3(-34, 3, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, 4, 360), Point3(-36, 8, 372), Point3(-34, 6, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-36, 8, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-36, 8, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-36, 8, 396), Point3(-36, 10, 408), Point3(-34, 9, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-36, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-36, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, -72, 204), Point3(-24, -64, 216), Point3(-22, -68, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, -64, 216), Point3(-24, -52, 228), Point3(-22, -58, 222)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, -52, 228), Point3(-24, -38, 240), Point3(-22, -45, 234)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, -38, 240), Point3(-22, -28, 252), Point3(-21, -33, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-22, -28, 252), Point3(-20, -22, 264), Point3(-19, -25, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-20, -22, 264), Point3(-20, -16, 276), Point3(-18, -19, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-20, -16, 276), Point3(-20, -12, 288), Point3(-18, -14, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-22, -8, 300), Point3(-20, -12, 288), Point3(-19, -10, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, -4, 312), Point3(-22, -8, 300), Point3(-21, -6, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, -4, 312), Point3(-24, 0, 324), Point3(-22, -2, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, 0, 324), Point3(-24, 2, 336), Point3(-22, 1, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, 2, 336), Point3(-24, 4, 348), Point3(-22, 3, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, 4, 348), Point3(-22, 8, 360), Point3(-21, 6, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-22, 8, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-22, 8, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-24, 10, 396), Point3(-22, 8, 384), Point3(-21, 9, 390)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-24, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-24, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-24, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-8, -64, 180), Point3(-8, -56, 192), Point3(-6, -60, 186)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-10, -48, 204), Point3(-8, -56, 192), Point3(-7, -52, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-12, -40, 216), Point3(-10, -48, 204), Point3(-9, -44, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-12, -40, 216), Point3(-12, -32, 228), Point3(-10, -36, 222)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-12, -32, 228), Point3(-10, -24, 240), Point3(-9, -28, 234)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-10, -24, 240), Point3(-8, -20, 252), Point3(-7, -22, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-8, -20, 252), Point3(-8, -14, 264), Point3(-6, -17, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-8, -14, 264), Point3(-8, -8, 276), Point3(-6, -11, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-8, -8, 276), Point3(-8, -4, 288), Point3(-6, -6, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-8, -4, 288), Point3(-8, -2, 300), Point3(-6, -3, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-8, -2, 300), Point3(-8, 0, 312), Point3(-6, -1, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-8, 0, 312), Point3(-8, 4, 324), Point3(-6, 2, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-10, 4, 336), Point3(-8, 4, 324), Point3(-7, 4, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-10, 4, 336), Point3(-8, 8, 348), Point3(-7, 6, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-8, 8, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-8, 8, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-10, 10, 384), Point3(-8, 8, 372), Point3(-7, 9, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-12, 10, 396), Point3(-10, 10, 384), Point3(-9, 10, 390)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-12, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(-12, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(-12, 10, 420), Point3(-10, 10, 432), Point3(-9, 10, 426)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -70, 156), Point3(4, -56, 168), Point3(6, -63, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -56, 168), Point3(4, -44, 180), Point3(6, -50, 174)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -44, 180), Point3(4, -34, 192), Point3(6, -39, 186)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -34, 192), Point3(4, -28, 204), Point3(6, -31, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -28, 204), Point3(4, -22, 216), Point3(6, -25, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -22, 216), Point3(4, -18, 228), Point3(6, -20, 222)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -18, 228), Point3(4, -16, 240), Point3(6, -17, 234)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -16, 240), Point3(4, -12, 252), Point3(6, -14, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -12, 252), Point3(4, -8, 264), Point3(6, -10, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -8, 264), Point3(4, -4, 276), Point3(6, -6, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, -4, 276), Point3(4, 0, 288), Point3(6, -2, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, 0, 288), Point3(4, 2, 300), Point3(6, 1, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, 2, 300), Point3(4, 4, 312), Point3(6, 3, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, 4, 312), Point3(4, 6, 324), Point3(6, 5, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, 6, 324), Point3(4, 8, 336), Point3(6, 7, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(4, 8, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(4, 8, 348), Point3(4, 10, 360), Point3(6, 9, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(4, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(4, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(2, 10, 396), Point3(4, 10, 384), Point3(5, 10, 390)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(0, 10, 408), Point3(2, 10, 396), Point3(3, 10, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(0, 10, 408), Point3(2, 10, 420), Point3(3, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(2, 10, 420), Point3(4, 10, 432), Point3(5, 10, 426)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -76, 132), Point3(16, -60, 144), Point3(18, -68, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -60, 144), Point3(16, -50, 156), Point3(18, -55, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -50, 156), Point3(16, -36, 168), Point3(18, -43, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -36, 168), Point3(16, -28, 180), Point3(18, -32, 174)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -28, 180), Point3(16, -20, 192), Point3(18, -24, 186)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -20, 192), Point3(16, -14, 204), Point3(18, -17, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -14, 204), Point3(16, -10, 216), Point3(18, -12, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -10, 216), Point3(16, -8, 228), Point3(18, -9, 222)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(16, -8, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -8, 240), Point3(16, -4, 252), Point3(18, -6, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -4, 252), Point3(16, -2, 264), Point3(18, -3, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, -2, 264), Point3(16, 0, 276), Point3(18, -1, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, 0, 276), Point3(16, 4, 288), Point3(18, 2, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(16, 4, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, 4, 300), Point3(18, 8, 312), Point3(19, 6, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(18, 8, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(18, 8, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(18, 8, 336), Point3(18, 10, 348), Point3(20, 9, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(16, 10, 360), Point3(18, 10, 348), Point3(19, 10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(16, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(16, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(16, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(16, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(16, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(16, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, -68, 120), Point3(30, -52, 132), Point3(31, -60, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(30, -52, 132), Point3(30, -40, 144), Point3(32, -46, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(30, -40, 144), Point3(30, -28, 156), Point3(32, -34, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, -20, 168), Point3(30, -28, 156), Point3(31, -24, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, -20, 168), Point3(28, -12, 180), Point3(30, -16, 174)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, -12, 180), Point3(28, -8, 192), Point3(30, -10, 186)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, -8, 192), Point3(30, -4, 204), Point3(31, -6, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(30, -4, 204), Point3(32, -4, 216), Point3(33, -4, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(32, -4, 216), Point3(32, 0, 228), Point3(34, -2, 222)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(32, 0, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(30, 0, 252), Point3(32, 0, 240), Point3(33, 0, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, 2, 264), Point3(30, 0, 252), Point3(31, 1, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, 2, 264), Point3(28, 4, 276), Point3(30, 3, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, 4, 276), Point3(28, 6, 288), Point3(30, 5, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, 6, 288), Point3(28, 8, 300), Point3(30, 7, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, 8, 300), Point3(30, 8, 312), Point3(31, 8, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(30, 8, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(30, 8, 324), Point3(30, 10, 336), Point3(32, 9, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(30, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, 10, 360), Point3(30, 10, 348), Point3(31, 10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(28, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(28, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(28, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(28, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(28, 10, 408), Point3(30, 10, 420), Point3(31, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(30, 10, 420), Point3(32, 10, 432), Point3(33, 10, 426)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(40, -64, 108), Point3(42, -48, 120), Point3(43, -56, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(42, -48, 120), Point3(44, -32, 132), Point3(45, -40, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(44, -32, 132), Point3(44, -20, 144), Point3(46, -26, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(44, -20, 144), Point3(44, -12, 156), Point3(46, -16, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(42, -6, 168), Point3(44, -12, 156), Point3(45, -9, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(42, -6, 168), Point3(42, 0, 180), Point3(44, -3, 174)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(42, 0, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(42, 0, 192), Point3(44, 2, 204), Point3(45, 1, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(44, 2, 204), Point3(44, 4, 216), Point3(46, 3, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(44, 4, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(44, 4, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(44, 4, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(40, 6, 264), Point3(44, 4, 252), Point3(44, 5, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(40, 6, 264), Point3(40, 8, 276), Point3(42, 7, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(40, 8, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(40, 8, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(40, 8, 300), Point3(44, 10, 312), Point3(44, 9, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(44, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(44, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(42, 10, 348), Point3(44, 10, 336), Point3(45, 10, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(40, 10, 360), Point3(42, 10, 348), Point3(43, 10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(40, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(40, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(40, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(40, 10, 396), Point3(42, 10, 408), Point3(43, 10, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(42, 10, 408), Point3(44, 10, 420), Point3(45, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(44, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(56, -62, 96), Point3(56, -46, 108), Point3(58, -54, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(56, -46, 108), Point3(56, -28, 120), Point3(58, -37, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(56, -28, 120), Point3(58, -14, 132), Point3(59, -21, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(58, -14, 132), Point3(58, -4, 144), Point3(60, -9, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(56, 2, 156), Point3(58, -4, 144), Point3(59, -1, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(56, 2, 156), Point3(56, 4, 168), Point3(58, 3, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(56, 4, 168), Point3(56, 6, 180), Point3(58, 5, 174)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(54, 4, 192), Point3(56, 6, 180), Point3(57, 5, 186)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(54, 4, 192), Point3(56, 6, 204), Point3(57, 5, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(56, 6, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(56, 6, 216), Point3(56, 8, 228), Point3(58, 7, 222)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(56, 8, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(56, 8, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(54, 8, 264), Point3(56, 8, 252), Point3(57, 8, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(54, 8, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(54, 8, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(54, 8, 288), Point3(56, 10, 300), Point3(57, 9, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(56, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(56, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(56, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(56, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(54, 10, 360), Point3(56, 10, 348), Point3(57, 10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(54, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(54, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(54, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(54, 10, 396), Point3(56, 10, 408), Point3(57, 10, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(56, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(56, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, -76, 72), Point3(68, -60, 84), Point3(70, -68, 78)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, -60, 84), Point3(68, -44, 96), Point3(70, -52, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, -44, 96), Point3(68, -28, 108), Point3(70, -36, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, -28, 108), Point3(70, -12, 120), Point3(71, -20, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(70, -12, 120), Point3(72, -2, 132), Point3(73, -7, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(72, -2, 132), Point3(72, 4, 144), Point3(74, 1, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(72, 4, 144), Point3(72, 8, 156), Point3(74, 6, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(70, 10, 168), Point3(72, 8, 156), Point3(73, 9, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, 8, 180), Point3(70, 10, 168), Point3(71, 9, 174)), 72, 112, 48, 12), 0, 5, 2), // Sod
  ]
}

fn land_18() -> List(Path) {
  [
    Path(Paint(Box(Point3(68, 8, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 8, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 8, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, 8, 216), Point3(70, 8, 228), Point3(71, 8, 222)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, 8, 240), Point3(70, 8, 228), Point3(71, 8, 234)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 8, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, 8, 252), Point3(68, 10, 264), Point3(70, 9, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, 10, 300), Point3(70, 10, 312), Point3(71, 10, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(70, 10, 312), Point3(72, 10, 324), Point3(73, 10, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(72, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(70, 10, 348), Point3(72, 10, 336), Point3(73, 10, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(68, 10, 360), Point3(70, 10, 348), Point3(71, 10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(68, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(84, -74, 60), Point3(84, -58, 72), Point3(86, -66, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(82, -42, 84), Point3(84, -58, 72), Point3(85, -50, 78)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(82, -42, 84), Point3(82, -26, 96), Point3(84, -34, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(82, -26, 96), Point3(84, -12, 108), Point3(85, -19, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(84, -12, 108), Point3(84, -2, 120), Point3(86, -7, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(84, -2, 120), Point3(84, 4, 132), Point3(86, 1, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(84, 4, 132), Point3(84, 8, 144), Point3(86, 6, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(84, 8, 144), Point3(84, 10, 156), Point3(86, 9, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(84, 10, 162), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(82, 10, 180), Point3(84, 10, 168), Point3(85, 10, 174)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(82, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(82, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(82, 10, 204), Point3(84, 10, 216), Point3(85, 10, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(84, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(84, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(82, 10, 252), Point3(84, 10, 240), Point3(85, 10, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(80, 10, 264), Point3(82, 10, 252), Point3(83, 10, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(80, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(80, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(80, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(80, 10, 300), Point3(82, 10, 312), Point3(83, 10, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(82, 10, 312), Point3(84, 10, 324), Point3(85, 10, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(84, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(84, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(84, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(84, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(84, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(84, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(82, 10, 408), Point3(84, 10, 396), Point3(85, 10, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(82, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(82, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(96, -72, 48), Point3(96, -56, 60), Point3(98, -64, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(96, -56, 60), Point3(96, -40, 72), Point3(98, -48, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(96, -40, 72), Point3(96, -24, 84), Point3(98, -32, 78)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(96, -24, 84), Point3(96, -12, 96), Point3(98, -18, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(96, -12, 96), Point3(96, 0, 108), Point3(98, -6, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(96, 0, 108), Point3(96, 6, 120), Point3(98, 3, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(96, 6, 120), Point3(98, 8, 132), Point3(99, 7, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(98, 8, 132), Point3(98, 10, 144), Point3(100, 9, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(96, 10, 156), Point3(98, 10, 144), Point3(99, 10, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 162), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(94, 10, 264), Point3(96, 10, 252), Point3(97, 10, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(92, 10, 276), Point3(94, 10, 264), Point3(95, 10, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(92, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(92, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(92, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(92, 10, 312), Point3(94, 10, 324), Point3(95, 10, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(94, 10, 324), Point3(96, 10, 336), Point3(97, 10, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(96, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(108, -72, 36), Point3(110, -52, 48), Point3(111, -62, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(108, -38, 60), Point3(110, -52, 48), Point3(111, -45, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(108, -38, 60), Point3(108, -24, 72), Point3(110, -31, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(108, -24, 72), Point3(108, -12, 84), Point3(110, -18, 78)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(108, -12, 84), Point3(108, -2, 96), Point3(110, -7, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(108, -2, 96), Point3(108, 4, 108), Point3(110, 1, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(108, 4, 108), Point3(108, 8, 120), Point3(110, 6, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(108, 8, 120), Point3(110, 10, 132), Point3(111, 9, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(110, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(110, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(108, 10, 168), Point3(110, 10, 156), Point3(111, 10, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(106, 10, 276), Point3(108, 10, 264), Point3(109, 10, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(104, 10, 288), Point3(106, 10, 276), Point3(107, 10, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(104, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(104, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(104, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(104, 10, 324), Point3(106, 10, 336), Point3(107, 10, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(106, 10, 336), Point3(108, 10, 348), Point3(109, 10, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(108, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(120, -78, 24), Point3(122, -56, 36), Point3(123, -67, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(122, -56, 36), Point3(122, -36, 48), Point3(124, -46, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(122, -36, 48), Point3(122, -22, 60), Point3(124, -29, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(120, -12, 72), Point3(122, -22, 60), Point3(123, -17, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(120, -12, 72), Point3(120, -2, 84), Point3(122, -7, 78)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(120, -2, 84), Point3(120, 4, 96), Point3(122, 1, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(120, 4, 96), Point3(120, 8, 108), Point3(122, 6, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(120, 8, 108), Point3(122, 10, 120), Point3(123, 9, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(122, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(122, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(122, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(120, 10, 168), Point3(122, 10, 156), Point3(123, 10, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(118, 10, 288), Point3(120, 10, 276), Point3(121, 10, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(118, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(118, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(118, 10, 312), Point3(120, 10, 324), Point3(121, 10, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(120, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(136, -60, 24), Point3(136, -40, 36), Point3(138, -50, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(136, -40, 36), Point3(136, -20, 48), Point3(138, -30, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(136, -20, 48), Point3(136, -8, 60), Point3(138, -14, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(136, -8, 60), Point3(136, 0, 72), Point3(138, -4, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(134, 6, 84), Point3(136, 0, 72), Point3(137, 3, 78)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(134, 6, 84), Point3(134, 8, 96), Point3(136, 7, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(134, 8, 96), Point3(134, 10, 108), Point3(136, 9, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(134, 10, 108), Point3(136, 10, 120), Point3(137, 10, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(136, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(136, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(134, 10, 156), Point3(136, 10, 144), Point3(137, 10, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(132, 10, 168), Point3(134, 10, 156), Point3(135, 10, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(132, 10, 348), Point3(134, 10, 360), Point3(135, 10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(134, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(134, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(132, 10, 396), Point3(134, 10, 384), Point3(135, 10, 390)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(132, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(148, -64, 12), Point3(148, -44, 24), Point3(150, -54, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(148, -44, 24), Point3(148, -24, 36), Point3(150, -34, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(148, -24, 36), Point3(148, -8, 48), Point3(150, -16, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(148, -8, 48), Point3(148, 0, 60), Point3(150, -4, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(148, 0, 60), Point3(148, 8, 72), Point3(150, 4, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 8, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(148, 8, 84), Point3(148, 10, 96), Point3(150, 9, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 102), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 114), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(146, 10, 168), Point3(148, 10, 156), Point3(149, 10, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(144, 10, 180), Point3(146, 10, 168), Point3(147, 10, 174)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(144, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(144, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(144, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(144, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(144, 10, 228), Point3(146, 10, 240), Point3(147, 10, 234)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(146, 10, 240), Point3(148, 10, 252), Point3(149, 10, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(146, 10, 264), Point3(148, 10, 252), Point3(149, 10, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(146, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(144, 10, 288), Point3(146, 10, 276), Point3(147, 10, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(144, 10, 288), Point3(146, 10, 300), Point3(147, 10, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(146, 10, 300), Point3(148, 10, 312), Point3(149, 10, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(148, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
  ]
}

fn land_19() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(160, -72, 0), Point3(160, -50, 12), Point3(162, -61, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(160, -50, 12), Point3(160, -30, 24), Point3(162, -40, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(160, -30, 24), Point3(160, -12, 36), Point3(162, -21, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(160, -12, 36), Point3(160, 0, 48), Point3(162, -6, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(160, 0, 48), Point3(162, 8, 60), Point3(163, 4, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(162, 8, 60), Point3(162, 10, 72), Point3(164, 9, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(162, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(160, 10, 96), Point3(162, 10, 84), Point3(163, 10, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 102), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 114), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(158, 10, 168), Point3(160, 10, 156), Point3(161, 10, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(158, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(156, 10, 192), Point3(158, 10, 180), Point3(159, 10, 186)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(156, 10, 192), Point3(158, 10, 204), Point3(159, 10, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(158, 10, 204), Point3(160, 10, 216), Point3(161, 10, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(160, 10, 312), Point3(162, 10, 324), Point3(163, 10, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(160, 10, 336), Point3(162, 10, 324), Point3(163, 10, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(160, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, -56, 0), Point3(172, -36, 12), Point3(174, -46, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, -36, 12), Point3(172, -20, 24), Point3(174, -28, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, -20, 24), Point3(172, -4, 36), Point3(174, -12, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, -4, 36), Point3(174, 4, 48), Point3(175, 0, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(174, 4, 48), Point3(174, 10, 60), Point3(176, 7, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(174, 10, 60), Point3(176, 10, 72), Point3(177, 10, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(174, 10, 84), Point3(176, 10, 72), Point3(177, 10, 78)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, 10, 96), Point3(174, 10, 84), Point3(175, 10, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 102), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 114), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 162), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, 10, 216), Point3(176, 10, 228), Point3(176, 10, 222)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(176, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(176, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(174, 10, 264), Point3(176, 10, 252), Point3(177, 10, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, 10, 276), Point3(174, 10, 264), Point3(175, 10, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, 10, 288), Point3(174, 10, 300), Point3(175, 10, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(174, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(174, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, 10, 336), Point3(174, 10, 324), Point3(175, 10, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(172, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(172, 10, 372), Point3(174, 10, 384), Point3(175, 10, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(174, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(174, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(174, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(174, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, -70, -60), Point3(184, -46, -48), Point3(186, -58, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, -50, -36), Point3(184, -46, -48), Point3(186, -48, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, -70, -24), Point3(184, -50, -36), Point3(186, -60, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, -70, -24), Point3(184, -64, -12), Point3(186, -67, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, -64, -12), Point3(184, -44, 0), Point3(186, -54, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, -44, 0), Point3(186, -24, 12), Point3(187, -34, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(186, -24, 12), Point3(186, -8, 24), Point3(188, -16, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, 0, 36), Point3(186, -8, 24), Point3(187, -4, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, 0, 36), Point3(184, 8, 48), Point3(186, 4, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, 8, 48), Point3(186, 10, 60), Point3(187, 9, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(186, 10, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(186, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, 10, 96), Point3(186, 10, 84), Point3(187, 10, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(184, 10, 102), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(184, 10, 114), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(184, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(184, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(184, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(184, 10, 162), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(184, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(184, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(184, 10, 192), Point3(186, 10, 204), Point3(187, 10, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(186, 10, 204), Point3(188, 10, 216), Point3(189, 10, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(188, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(186, 10, 432), Point3(188, 10, 420), Point3(189, 10, 426)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(196, -60, -60), Point3(196, -36, -48), Point3(198, -48, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(196, -42, -36), Point3(196, -36, -48), Point3(198, -39, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(196, -42, -36), Point3(196, -34, -24), Point3(198, -38, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(196, -34, -24), Point3(196, -32, -12), Point3(198, -33, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(196, -32, -12), Point3(198, -28, 0), Point3(199, -30, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(198, -28, 0), Point3(200, -14, 12), Point3(201, -21, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(198, -4, 24), Point3(200, -14, 12), Point3(201, -9, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(198, -4, 24), Point3(198, 4, 36), Point3(200, 0, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(198, 4, 36), Point3(198, 8, 48), Point3(200, 6, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(198, 8, 48), Point3(198, 10, 60), Point3(200, 9, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(198, 10, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(198, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(198, 10, 90), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(198, 10, 102), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(198, 10, 114), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(198, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(198, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(196, 10, 156), Point3(198, 10, 144), Point3(199, 10, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(196, 10, 162), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(196, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(196, 10, 180), Point3(198, 10, 192), Point3(199, 10, 186)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(198, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(198, 10, 204), Point3(200, 10, 216), Point3(201, 10, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(200, 10, 228), Point3(202, 10, 240), Point3(203, 10, 234)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(202, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(202, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(200, 10, 276), Point3(202, 10, 264), Point3(203, 10, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(200, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(208, -56, -48), Point3(208, -28, -36), Point3(210, -42, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(208, -28, -36), Point3(208, -20, -24), Point3(210, -24, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(208, -20, -24), Point3(210, -22, -12), Point3(211, -21, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(210, -22, -12), Point3(212, -12, 0), Point3(213, -17, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(212, -12, 0), Point3(212, -8, 12), Point3(214, -10, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(212, -8, 12), Point3(212, 0, 24), Point3(214, -4, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(212, 0, 24), Point3(212, 4, 36), Point3(214, 2, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(212, 4, 36), Point3(212, 8, 48), Point3(214, 6, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(212, 8, 48), Point3(212, 10, 60), Point3(214, 9, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 90), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 102), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 114), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(210, 10, 156), Point3(212, 10, 144), Point3(213, 10, 150)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(210, 10, 162), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(210, 10, 168), Point3(212, 10, 180), Point3(213, 10, 174)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(212, 10, 264), Point3(214, 10, 276), Point3(215, 10, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(214, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(212, 10, 300), Point3(214, 10, 288), Point3(215, 10, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(212, 10, 324), Point3(214, 10, 336), Point3(215, 10, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(214, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(214, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(212, 10, 372), Point3(214, 10, 360), Point3(215, 10, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(212, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(224, -72, -48), Point3(224, -32, -36), Point3(226, -52, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(222, -22, -24), Point3(224, -32, -36), Point3(225, -27, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(224, 4, 24), Point3(224, 6, 36), Point3(226, 5, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(224, 6, 36), Point3(224, 8, 48), Point3(226, 7, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(224, 8, 48), Point3(224, 10, 60), Point3(226, 9, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 90), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(224, 10, 96), Point3(226, 10, 108), Point3(227, 10, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(226, 10, 108), Point3(228, 10, 120), Point3(229, 10, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(226, 10, 132), Point3(228, 10, 120), Point3(229, 10, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(224, 10, 144), Point3(226, 10, 132), Point3(227, 10, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 162), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(224, 10, 276), Point3(226, 10, 288), Point3(227, 10, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(224, 10, 300), Point3(226, 10, 288), Point3(227, 10, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
  ]
}

fn land_20() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(224, 10, 312), Point3(226, 10, 324), Point3(227, 10, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(226, 10, 324), Point3(228, 10, 336), Point3(229, 10, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(228, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(226, 10, 360), Point3(228, 10, 348), Point3(229, 10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(224, 10, 372), Point3(226, 10, 360), Point3(227, 10, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(224, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(236, -44, -36), Point3(238, -68, -48), Point3(239, -56, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(236, -44, -36), Point3(236, -20, -24), Point3(238, -32, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(236, 8, 36), Point3(236, 10, 48), Point3(238, 9, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 54), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(236, 10, 60), Point3(238, 10, 72), Point3(239, 10, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(238, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(238, 10, 84), Point3(240, 10, 96), Point3(241, 10, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(240, 10, 102), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(240, 10, 114), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(238, 10, 132), Point3(240, 10, 120), Point3(241, 10, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(236, 10, 144), Point3(238, 10, 132), Point3(239, 10, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 162), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(236, 10, 324), Point3(238, 10, 336), Point3(239, 10, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(238, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(238, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(236, 10, 372), Point3(238, 10, 360), Point3(239, 10, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(236, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(236, 10, 408), Point3(238, 10, 420), Point3(239, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(238, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(252, -70, -60), Point3(252, -50, -48), Point3(254, -60, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(252, -50, -48), Point3(252, -32, -36), Point3(254, -41, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(252, -32, -36), Point3(252, -20, -24), Point3(254, -26, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(250, -10, -12), Point3(252, -20, -24), Point3(253, -15, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(248, 0, 0), Point3(250, -10, -12), Point3(251, -5, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(252, 12, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(252, 10, 84), Point3(252, 12, 72), Point3(254, 11, 78)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(252, 10, 90), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(252, 10, 102), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(252, 10, 114), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(250, 10, 132), Point3(252, 10, 120), Point3(253, 10, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(248, 10, 144), Point3(250, 10, 132), Point3(251, 10, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(248, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(248, 10, 162), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(248, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(248, 10, 186), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(248, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(248, 10, 204), Point3(250, 10, 216), Point3(251, 10, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(250, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(250, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(250, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(248, 10, 264), Point3(250, 10, 252), Point3(251, 10, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(248, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(248, 10, 276), Point3(250, 10, 288), Point3(251, 10, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(250, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(248, 10, 312), Point3(250, 10, 300), Point3(251, 10, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(248, 10, 312), Point3(250, 10, 324), Point3(251, 10, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(250, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(250, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(250, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(248, 10, 372), Point3(250, 10, 360), Point3(251, 10, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(248, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(248, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(248, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(248, 10, 408), Point3(252, 10, 420), Point3(252, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(252, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(264, -52, -60), Point3(264, -36, -48), Point3(266, -44, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(264, -36, -48), Point3(266, -24, -36), Point3(267, -30, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(264, -16, -24), Point3(266, -24, -36), Point3(267, -20, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(264, -16, -24), Point3(264, -8, -12), Point3(266, -12, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(264, -8, -12), Point3(264, 0, 0), Point3(266, -4, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(262, 4, 12), Point3(264, 0, 0), Point3(265, 2, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(262, 4, 12), Point3(262, 6, 24), Point3(264, 5, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(264, 12, 96), Point3(264, 14, 84), Point3(266, 13, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(264, 10, 108), Point3(264, 12, 96), Point3(266, 11, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(262, 10, 120), Point3(264, 10, 108), Point3(265, 10, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(262, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(260, 10, 144), Point3(262, 10, 132), Point3(263, 10, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(260, 10, 150), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(260, 10, 156), Point3(262, 10, 168), Point3(263, 10, 162)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(262, 10, 174), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(262, 10, 180), Point3(264, 10, 192), Point3(265, 10, 186)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(262, 10, 372), Point3(264, 10, 360), Point3(265, 10, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(260, 10, 384), Point3(262, 10, 372), Point3(263, 10, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(260, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(260, 10, 396), Point3(262, 10, 408), Point3(263, 10, 402)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(262, 10, 408), Point3(264, 10, 420), Point3(265, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(264, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(278, -40, -60), Point3(278, -26, -48), Point3(280, -33, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(278, -26, -48), Point3(280, -16, -36), Point3(281, -21, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(280, -16, -36), Point3(280, -10, -24), Point3(282, -13, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(278, -4, -12), Point3(280, -10, -24), Point3(281, -7, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 0, 0), Point3(278, -4, -12), Point3(279, -2, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 0, 0), Point3(276, 4, 12), Point3(278, 2, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 4, 12), Point3(276, 10, 24), Point3(278, 7, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 10, 24), Point3(276, 12, 36), Point3(278, 11, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 12, 108), Point3(276, 20, 96), Point3(278, 16, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 10, 120), Point3(276, 12, 108), Point3(278, 11, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(274, 10, 132), Point3(276, 10, 120), Point3(277, 10, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(274, 10, 132), Point3(276, 10, 144), Point3(277, 10, 138)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 10, 192), Point3(278, 10, 204), Point3(279, 10, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(278, 10, 204), Point3(280, 10, 216), Point3(281, 10, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(280, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(278, 10, 240), Point3(280, 10, 228), Point3(281, 10, 234)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 10, 252), Point3(278, 10, 240), Point3(279, 10, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 10, 276), Point3(278, 10, 288), Point3(279, 10, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(276, 10, 300), Point3(278, 10, 288), Point3(279, 10, 294)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(276, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(292, -28, -60), Point3(292, -20, -48), Point3(294, -24, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(292, -20, -48), Point3(292, -12, -36), Point3(294, -16, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(292, -12, -36), Point3(292, -6, -24), Point3(294, -9, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(290, 0, -12), Point3(292, -6, -24), Point3(293, -3, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(288, 4, 0), Point3(290, 0, -12), Point3(291, 2, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(288, 4, 0), Point3(288, 6, 12), Point3(290, 5, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(288, 6, 12), Point3(288, 8, 24), Point3(290, 7, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(288, 8, 24), Point3(290, 10, 36), Point3(291, 9, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(290, 10, 36), Point3(292, 16, 48), Point3(293, 13, 42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 16, 54), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(288, 12, 132), Point3(288, 20, 120), Point3(290, 16, 126)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(290, 10, 264), Point3(292, 10, 252), Point3(293, 10, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(290, 10, 264), Point3(292, 10, 276), Point3(293, 10, 270)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(290, 10, 324), Point3(292, 10, 312), Point3(293, 10, 318)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(290, 10, 324), Point3(292, 10, 336), Point3(293, 10, 330)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(292, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(290, 10, 360), Point3(292, 10, 348), Point3(293, 10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(288, 10, 372), Point3(290, 10, 360), Point3(291, 10, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(288, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(288, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(288, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(288, 10, 414), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(288, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(304, -20, -60), Point3(304, -12, -48), Point3(306, -16, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(304, -12, -48), Point3(304, -8, -36), Point3(306, -10, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(302, -2, -24), Point3(304, -8, -36), Point3(305, -5, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(302, -2, -24), Point3(302, 2, -12), Point3(304, 0, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(300, 4, 0), Point3(302, 2, -12), Point3(303, 3, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(300, 4, 0), Point3(300, 8, 12), Point3(302, 6, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(300, 8, 12), Point3(302, 8, 24), Point3(303, 8, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(302, 8, 24), Point3(304, 10, 36), Point3(305, 9, 30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 42), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(304, 10, 48), Point3(304, 12, 60), Point3(306, 11, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(304, 12, 60), Point3(306, 16, 72), Point3(307, 14, 66)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(304, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(302, 10, 372), Point3(304, 10, 360), Point3(305, 10, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(302, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(302, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(302, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(300, 10, 420), Point3(302, 10, 408), Point3(303, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(300, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(316, -14, -60), Point3(316, -8, -48), Point3(318, -11, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(316, -8, -48), Point3(316, -4, -36), Point3(318, -6, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(314, 0, -24), Point3(316, -4, -36), Point3(317, -2, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(314, 0, -24), Point3(314, 4, -12), Point3(316, 2, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(314, 4, -12), Point3(314, 8, 0), Point3(316, 6, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(314, 8, 6), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(314, 8, 12), Point3(316, 10, 24), Point3(317, 9, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 30), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 42), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
  ]
}

fn land_21() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(316, 10, 48), Point3(318, 10, 60), Point3(319, 10, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(318, 10, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(314, 10, 228), Point3(316, 10, 216), Point3(317, 10, 222)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(314, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(314, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(314, 10, 252), Point3(316, 10, 264), Point3(317, 10, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(316, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(314, 10, 420), Point3(316, 10, 408), Point3(317, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(312, 10, 432), Point3(314, 10, 420), Point3(315, 10, 426)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(328, -4, -48), Point3(330, -8, -60), Point3(331, -6, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(328, -4, -48), Point3(328, 0, -36), Point3(330, -2, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(328, 0, -36), Point3(328, 4, -24), Point3(330, 2, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(328, 4, -24), Point3(328, 6, -12), Point3(330, 5, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(328, 6, -12), Point3(328, 8, 0), Point3(330, 7, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 8, 6), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(328, 8, 12), Point3(328, 10, 24), Point3(330, 9, 18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 30), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 42), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(328, 10, 48), Point3(330, 10, 60), Point3(331, 10, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(330, 10, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(330, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(326, 10, 252), Point3(328, 10, 240), Point3(329, 10, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(326, 10, 252), Point3(328, 10, 264), Point3(329, 10, 258)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(328, 10, 372), Point3(330, 10, 384), Point3(331, 10, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(330, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(330, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(328, 10, 420), Point3(330, 10, 408), Point3(331, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(328, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(344, -2, -60), Point3(344, 0, -48), Point3(346, -1, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(342, 4, -36), Point3(344, 0, -48), Point3(345, 2, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(340, 6, -24), Point3(342, 4, -36), Point3(343, 5, -30)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(340, 6, -24), Point3(340, 8, -12), Point3(342, 7, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 8, -6), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(340, 8, 0), Point3(340, 10, 12), Point3(342, 9, 6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 18), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 30), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 42), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(340, 10, 48), Point3(342, 10, 60), Point3(343, 10, 54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(342, 10, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(342, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(340, 10, 96), Point3(342, 10, 84), Point3(343, 10, 90)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 198), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(340, 10, 204), Point3(342, 10, 216), Point3(343, 10, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(342, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(340, 10, 240), Point3(342, 10, 228), Point3(343, 10, 234)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(340, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(340, 10, 348), Point3(342, 10, 360), Point3(343, 10, 354)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(342, 10, 360), Point3(344, 10, 372), Point3(345, 10, 366)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(344, 10, 378), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(344, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(344, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(342, 10, 420), Point3(344, 10, 408), Point3(345, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(340, 10, 432), Point3(342, 10, 420), Point3(343, 10, 426)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(356, 2, -60), Point3(356, 4, -48), Point3(358, 3, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(356, 4, -48), Point3(356, 8, -36), Point3(358, 6, -42)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(356, 8, -30), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(354, 8, -12), Point3(356, 8, -24), Point3(357, 8, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(354, 8, -12), Point3(354, 10, 0), Point3(356, 9, -6)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 6), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 18), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 30), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 42), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 54), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 90), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(352, 10, 108), Point3(354, 10, 96), Point3(355, 10, 102)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(352, 10, 114), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(352, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(352, 10, 192), Point3(354, 10, 204), Point3(355, 10, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(354, 10, 204), Point3(356, 10, 216), Point3(357, 10, 210)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(356, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(356, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(354, 10, 252), Point3(356, 10, 240), Point3(357, 10, 246)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(354, 10, 276), Point3(356, 10, 288), Point3(357, 10, 282)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(356, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(354, 10, 312), Point3(356, 10, 300), Point3(357, 10, 306)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(354, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(354, 10, 336), Point3(356, 10, 348), Point3(357, 10, 342)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(356, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(356, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(356, 10, 372), Point3(358, 10, 384), Point3(359, 10, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(358, 10, 390), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(358, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(356, 10, 420), Point3(358, 10, 408), Point3(359, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(356, 10, 426), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(368, 4, -60), Point3(368, 8, -48), Point3(370, 6, -54)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 8, -42), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 8, -30), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(368, 8, -24), Point3(368, 10, -12), Point3(370, 9, -18)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, -6), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 6), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 18), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 30), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 42), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 54), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 66), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 78), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 90), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 102), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(366, 10, 120), Point3(368, 10, 108), Point3(369, 10, 114)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(366, 10, 126), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(366, 10, 138), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(366, 10, 192), Point3(368, 10, 204), Point3(369, 10, 198)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 210), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 222), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 234), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 246), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 258), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 270), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 282), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 294), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 306), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 318), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 330), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 342), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 354), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(368, 10, 366), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(368, 10, 372), Point3(370, 10, 384), Point3(371, 10, 378)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(370, 10, 384), Point3(372, 10, 396), Point3(373, 10, 390)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Box(Point3(372, 10, 402), Point3(0, 0, 12)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(370, 10, 420), Point3(372, 10, 408), Point3(373, 10, 414)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(368, 10, 432), Point3(370, 10, 420), Point3(371, 10, 426)), 72, 112, 48, 12), 0, 5, 2), // Sod
    Path(Paint(Triangle(Point3(116, 4, 114), Point3(116, 8, 116), Point3(118, 6, 115)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(116, 8, 116), Point3(118, 4, 118), Point3(119, 6, 117)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(248, 12, 68), Point3(252, 4, 64), Point3(252, 8, 66)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(244, 4, 72), Point3(248, 12, 68), Point3(248, 8, 70)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-4, 0, 320), Point3(-4, 4, 322), Point3(-2, 2, 321)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-6, -4, 318), Point3(-4, 4, 322), Point3(-3, 0, 320)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(244, 10, 340), Point3(246, 4, 338), Point3(247, 7, 339)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(240, 0, 336), Point3(244, 10, 340), Point3(244, 5, 338)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(96, 0, 252), Point3(98, 10, 254), Point3(99, 5, 253)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(98, 10, 254), Point3(102, 4, 258), Point3(102, 7, 256)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(364, 4, 388), Point3(368, 10, 388), Point3(368, 7, 388)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(368, 4, 392), Point3(368, 10, 388), Point3(370, 7, 390)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(314, 12, 72), Point3(318, 8, 72), Point3(318, 10, 72)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(314, 12, 72), Point3(316, 4, 74), Point3(317, 8, 73)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(348, 0, 204), Point3(348, 10, 200), Point3(350, 5, 202)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Box(Point3(348, 7, 200), Point3(0, 6, 0)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(354, 4, 132), Point3(356, 10, 132), Point3(357, 7, 132)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(356, 10, 132), Point3(360, 2, 132), Point3(360, 6, 132)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(322, 0, 266), Point3(324, 10, 268), Point3(325, 5, 267)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(320, 0, 272), Point3(324, 10, 268), Point3(324, 5, 270)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(34, 4, 430), Point3(34, 10, 428), Point3(36, 7, 429)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(34, 10, 428), Point3(36, 4, 424), Point3(37, 7, 426)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(340, 10, 324), Point3(344, 4, 326), Point3(344, 7, 325)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(340, 0, 328), Point3(340, 10, 324), Point3(342, 5, 326)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(88, 10, 282), Point3(92, 4, 278), Point3(92, 7, 280)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(88, 0, 284), Point3(88, 10, 282), Point3(90, 5, 283)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(96, 4, 402), Point3(96, 10, 406), Point3(98, 7, 404)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(96, 4, 404), Point3(96, 10, 406), Point3(98, 7, 405)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(262, 10, 100), Point3(264, 4, 98), Point3(265, 7, 99)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(260, 4, 98), Point3(262, 10, 100), Point3(263, 7, 99)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(392, 4, 296), Point3(396, 10, 294), Point3(396, 7, 295)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Box(Point3(396, 5, 294), Point3(0, 10, 0)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(402, 10, 110), Point3(404, 0, 110), Point3(405, 5, 110)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(402, 10, 110), Point3(404, 4, 112), Point3(405, 7, 111)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(64, -24, 116), Point3(68, -18, 116), Point3(68, -21, 116)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(66, -24, 112), Point3(68, -18, 116), Point3(69, -21, 114)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(42, -8, 172), Point3(44, -2, 174), Point3(45, -5, 173)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(44, -12, 176), Point3(44, -2, 174), Point3(46, -7, 175)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(262, 4, 332), Point3(262, 10, 328), Point3(264, 7, 330)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(262, 10, 328), Point3(266, 4, 332), Point3(266, 7, 330)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(410, 10, 440), Point3(416, 0, 440), Point3(415, 5, 440)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(410, 10, 440), Point3(412, 2, 440), Point3(413, 6, 440)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(4, -2, 286), Point3(8, -10, 282), Point3(8, -6, 284)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(0, -8, 284), Point3(4, -2, 286), Point3(4, -5, 285)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(172, 4, 120), Point3(176, 10, 124), Point3(176, 7, 122)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(224, 0, 88), Point3(224, 10, 92), Point3(226, 5, 90)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(220, 4, 92), Point3(224, 10, 92), Point3(224, 7, 92)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(24, 4, 364), Point3(26, 10, 364), Point3(27, 7, 364)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(26, 10, 364), Point3(28, 4, 360), Point3(29, 7, 362)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(384, 10, 288), Point3(386, 2, 292), Point3(387, 6, 290)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Box(Point3(384, 7, 288), Point3(0, 6, 0)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(2, 4, 426), Point3(2, 10, 424), Point3(4, 7, 425)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(0, 0, 420), Point3(2, 10, 424), Point3(3, 5, 422)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(56, 4, 314), Point3(56, 10, 310), Point3(58, 7, 312)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(50, 0, 310), Point3(56, 10, 310), Point3(55, 5, 310)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(32, -10, 226), Point3(36, 0, 222), Point3(36, -5, 224)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(36, 0, 222), Point3(38, -8, 220), Point3(39, -4, 221)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(260, 4, 430), Point3(264, 10, 428), Point3(264, 7, 429)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(260, 4, 432), Point3(264, 10, 428), Point3(264, 7, 430)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(320, 4, 56), Point3(324, 10, 54), Point3(324, 7, 55)), 124, 176, 78, 26), 0, 6, 1), // Grass
  ]
}

fn land_22() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(324, 4, 56), Point3(324, 10, 54), Point3(326, 7, 55)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(178, 4, 408), Point3(178, 10, 410), Point3(180, 7, 409)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(176, 4, 408), Point3(178, 10, 410), Point3(179, 7, 409)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(190, 4, 144), Point3(190, 10, 140), Point3(192, 7, 142)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(190, 10, 140), Point3(194, 0, 136), Point3(194, 5, 138)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(196, 4, 372), Point3(196, 10, 374), Point3(198, 7, 373)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(196, 4, 376), Point3(196, 10, 374), Point3(198, 7, 375)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(404, 10, 132), Point3(406, 4, 128), Point3(407, 7, 130)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(404, 10, 132), Point3(406, 2, 132), Point3(407, 6, 132)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(328, 4, 80), Point3(330, 10, 84), Point3(331, 7, 82)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(324, 4, 86), Point3(330, 10, 84), Point3(329, 7, 85)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(360, 0, 378), Point3(362, 10, 376), Point3(363, 5, 377)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(362, 10, 376), Point3(368, 4, 372), Point3(367, 7, 374)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(228, 4, 316), Point3(230, 10, 320), Point3(231, 7, 318)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(230, 10, 320), Point3(236, 4, 324), Point3(235, 7, 322)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(170, 4, 140), Point3(172, 10, 140), Point3(173, 7, 140)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(170, 4, 144), Point3(172, 10, 140), Point3(173, 7, 142)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(72, 10, 432), Point3(76, 4, 432), Point3(76, 7, 432)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(72, 10, 432), Point3(76, 2, 428), Point3(76, 6, 430)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-20, 2, 422), Point3(-20, 10, 418), Point3(-18, 6, 420)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-20, 10, 418), Point3(-18, 0, 416), Point3(-17, 5, 417)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(222, 10, 116), Point3(224, 0, 112), Point3(225, 5, 114)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(222, 10, 116), Point3(224, 4, 112), Point3(225, 7, 114)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(344, 4, 120), Point3(348, 10, 116), Point3(348, 7, 118)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(348, 10, 116), Point3(352, 4, 120), Point3(352, 7, 118)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-20, -62, 206), Point3(-14, -72, 210), Point3(-15, -67, 208)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-20, -62, 206), Point3(-16, -70, 204), Point3(-16, -66, 205)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(396, 4, 324), Point3(402, 10, 326), Point3(401, 7, 325)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(400, 4, 324), Point3(402, 10, 326), Point3(403, 7, 325)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(232, 2, 56), Point3(236, 10, 54), Point3(236, 6, 55)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(236, 10, 54), Point3(240, 0, 58), Point3(240, 5, 56)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(52, 2, 398), Point3(52, 10, 394), Point3(54, 6, 396)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(52, 10, 394), Point3(56, 2, 398), Point3(56, 6, 396)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(76, 10, 396), Point3(80, 4, 400), Point3(80, 7, 398)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(74, 2, 396), Point3(76, 10, 396), Point3(77, 6, 396)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(164, 2, 104), Point3(164, 10, 102), Point3(166, 6, 103)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(160, 4, 104), Point3(164, 10, 102), Point3(164, 7, 103)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(348, 4, 100), Point3(352, 10, 102), Point3(352, 7, 101)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(350, 4, 104), Point3(352, 10, 102), Point3(353, 7, 103)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(58, 2, 424), Point3(62, 10, 422), Point3(62, 6, 423)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(60, 4, 420), Point3(62, 10, 422), Point3(63, 7, 421)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(312, 10, 260), Point3(314, 2, 260), Point3(315, 6, 260)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Box(Point3(312, 7, 260), Point3(0, 6, 0)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Box(Point3(112, -7, 88), Point3(0, 6, 0)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(112, -4, 88), Point3(116, -12, 90), Point3(116, -8, 89)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(310, 10, 48), Point3(312, 4, 52), Point3(313, 7, 50)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(310, 10, 48), Point3(314, 4, 52), Point3(314, 7, 50)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(394, 4, 92), Point3(398, 10, 92), Point3(398, 7, 92)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(392, 4, 92), Point3(398, 10, 92), Point3(397, 7, 92)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(368, 10, 256), Point3(374, 4, 258), Point3(373, 7, 257)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(366, 0, 260), Point3(368, 10, 256), Point3(369, 5, 258)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-10, -64, 184), Point3(-4, -60, 182), Point3(-5, -62, 183)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-8, -66, 178), Point3(-4, -60, 182), Point3(-4, -63, 180)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(272, 16, 84), Point3(274, 20, 84), Point3(275, 18, 84)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(270, 12, 82), Point3(274, 20, 84), Point3(274, 16, 83)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(182, -4, 48), Point3(182, 6, 44), Point3(184, 1, 46)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(180, -4, 44), Point3(182, 6, 44), Point3(183, 1, 44)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-30, -12, 308), Point3(-28, -8, 308), Point3(-27, -10, 308)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Box(Point3(-28, -10, 308), Point3(0, 4, 0)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(52, 4, 200), Point3(58, -2, 204), Point3(57, 1, 202)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(52, -2, 202), Point3(52, 4, 200), Point3(54, 1, 201)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(204, 4, 384), Point3(206, 10, 384), Point3(207, 7, 384)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(200, 4, 380), Point3(206, 10, 384), Point3(205, 7, 382)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(324, 10, 298), Point3(328, 4, 302), Point3(328, 7, 300)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(324, 10, 298), Point3(328, 4, 300), Point3(328, 7, 299)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(4, 10, 376), Point3(8, 2, 380), Point3(8, 6, 378)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(104, 4, 392), Point3(108, 10, 392), Point3(108, 7, 392)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(104, 4, 394), Point3(108, 10, 392), Point3(108, 7, 393)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(124, -16, 64), Point3(128, -10, 68), Point3(128, -13, 66)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(128, -10, 68), Point3(132, -16, 68), Point3(132, -13, 68)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-8, 10, 380), Point3(-6, 0, 380), Point3(-5, 5, 380)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-8, 10, 380), Point3(-4, 4, 380), Point3(-4, 7, 380)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-30, -28, 276), Point3(-28, -20, 276), Point3(-27, -24, 276)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-28, -20, 276), Point3(-24, -26, 276), Point3(-24, -23, 276)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(400, 4, 196), Point3(400, 10, 198), Point3(402, 7, 197)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(396, 4, 200), Point3(400, 10, 198), Point3(400, 7, 199)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-8, -16, 282), Point3(-8, -8, 284), Point3(-6, -12, 283)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-10, -16, 280), Point3(-8, -8, 284), Point3(-7, -12, 282)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-8, -70, 176), Point3(-4, -64, 176), Point3(-4, -67, 176)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(-4, -64, 176), Point3(0, -68, 176), Point3(0, -66, 176)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(104, 4, 366), Point3(104, 10, 362), Point3(106, 7, 364)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(102, 0, 364), Point3(104, 10, 362), Point3(105, 5, 363)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(340, 10, 206), Point3(344, 4, 206), Point3(344, 7, 206)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(340, 10, 206), Point3(344, 4, 202), Point3(344, 7, 204)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(372, 10, 406), Point3(376, 2, 410), Point3(376, 6, 408)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(368, 0, 410), Point3(372, 10, 406), Point3(372, 5, 408)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(240, 12, 48), Point3(246, 2, 48), Point3(245, 7, 48)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(236, 6, 44), Point3(240, 12, 48), Point3(240, 9, 46)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(18, 4, 368), Point3(18, 10, 366), Point3(20, 7, 367)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(18, 10, 366), Point3(20, 0, 362), Point3(21, 5, 364)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(270, 10, 312), Point3(276, 4, 316), Point3(275, 7, 314)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(268, 4, 316), Point3(270, 10, 312), Point3(271, 7, 314)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(358, 10, 76), Point3(360, 0, 72), Point3(361, 5, 74)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(358, 10, 76), Point3(364, 0, 72), Point3(363, 5, 74)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(332, 4, 414), Point3(332, 10, 416), Point3(334, 7, 415)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(330, 4, 416), Point3(332, 10, 416), Point3(333, 7, 416)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(68, 10, 418), Point3(72, 2, 420), Point3(72, 6, 419)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(68, 4, 420), Point3(68, 10, 418), Point3(70, 7, 419)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(342, 10, 64), Point3(346, 4, 60), Point3(346, 7, 62)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(342, 10, 64), Point3(346, 4, 64), Point3(346, 7, 64)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Box(Point3(80, 5, 372), Point3(0, 10, 0)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(76, 2, 368), Point3(80, 10, 372), Point3(80, 6, 370)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(198, 10, 176), Point3(204, 4, 176), Point3(203, 7, 176)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(198, 10, 176), Point3(204, 2, 176), Point3(203, 6, 176)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(312, 2, 308), Point3(312, 10, 304), Point3(314, 6, 306)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(312, 10, 304), Point3(314, 4, 308), Point3(315, 7, 306)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(48, -4, 196), Point3(52, 4, 200), Point3(52, 0, 198)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(52, -4, 196), Point3(52, 4, 200), Point3(54, 0, 198)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(368, 10, 300), Point3(372, 4, 300), Point3(372, 7, 300)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(368, 4, 296), Point3(368, 10, 300), Point3(370, 7, 298)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(244, 0, 86), Point3(248, 10, 86), Point3(248, 5, 86)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(248, 4, 90), Point3(248, 10, 86), Point3(250, 7, 88)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(92, -20, 100), Point3(92, -12, 96), Point3(94, -16, 98)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(92, -12, 96), Point3(96, -20, 92), Point3(96, -16, 94)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(200, 10, 388), Point3(204, 2, 388), Point3(204, 6, 388)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(198, 2, 388), Point3(200, 10, 388), Point3(201, 6, 388)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(138, 4, 196), Point3(142, 10, 200), Point3(142, 7, 198)), 124, 176, 78, 26), 0, 6, 1), // Grass
    Path(Paint(Triangle(Point3(142, 4, 204), Point3(142, 10, 200), Point3(144, 7, 202)), 124, 176, 78, 26), 0, 6, 1), // Grass
  ]
}

fn land() -> List(Path) {
  list.flatten([
    land_0(),
    land_1(),
    land_2(),
    land_3(),
    land_4(),
    land_5(),
    land_6(),
    land_7(),
    land_8(),
    land_9(),
    land_10(),
    land_11(),
    land_12(),
    land_13(),
    land_14(),
    land_15(),
    land_16(),
    land_17(),
    land_18(),
    land_19(),
    land_20(),
    land_21(),
    land_22(),
  ])
}

fn water() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(358, 26, 148), Point3(366, 26, 168), Point3(364, 26, 158)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(354, 26, 184), Point3(366, 26, 168), Point3(362, 26, 176)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(332, 26, 182), Point3(354, 26, 184), Point3(345, 26, 183)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(318, 26, 178), Point3(332, 26, 182), Point3(327, 26, 180)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(304, 26, 182), Point3(318, 26, 178), Point3(313, 26, 180)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(282, 26, 184), Point3(304, 26, 182), Point3(295, 26, 183)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(270, 26, 168), Point3(282, 26, 184), Point3(278, 26, 176)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(270, 26, 168), Point3(278, 26, 148), Point3(276, 26, 158)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(278, 26, 148), Point3(294, 26, 138), Point3(288, 26, 143)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Box(Point3(294, 26, 131), Point3(0, 0, 14)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(294, 26, 124), Point3(298, 26, 100), Point3(298, 26, 112)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(298, 26, 100), Point3(318, 26, 90), Point3(310, 26, 95)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(318, 26, 90), Point3(336, 26, 104), Point3(329, 26, 97)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(336, 26, 104), Point3(342, 26, 124), Point3(341, 26, 114)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(342, 26, 124), Point3(346, 26, 136), Point3(346, 26, 130)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(346, 26, 136), Point3(358, 26, 148), Point3(354, 26, 142)), 72, 176, 188, 80), 6, 14, 2), // Shore
    Path(Paint(Triangle(Point3(342, 26, 148), Point3(348, 26, 160), Point3(347, 26, 154)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(340, 26, 170), Point3(348, 26, 160), Point3(346, 26, 165)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(326, 26, 168), Point3(340, 26, 170), Point3(335, 26, 169)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(318, 26, 166), Point3(326, 26, 168), Point3(324, 26, 167)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(310, 26, 170), Point3(318, 26, 166), Point3(316, 26, 168)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Box(Point3(303, 26, 170), Point3(14, 0, 0)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(288, 26, 160), Point3(296, 26, 170), Point3(294, 26, 165)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(288, 26, 160), Point3(292, 26, 148), Point3(292, 26, 154)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(292, 26, 148), Point3(302, 26, 142), Point3(299, 26, 145)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(302, 26, 142), Point3(304, 26, 134), Point3(305, 26, 138)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(304, 26, 134), Point3(306, 26, 118), Point3(307, 26, 126)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(306, 26, 118), Point3(318, 26, 112), Point3(314, 26, 115)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(332, 26, 148), Point3(334, 26, 154), Point3(335, 26, 151)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(330, 26, 160), Point3(334, 26, 154), Point3(334, 26, 157)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Box(Point3(326, 26, 160), Point3(8, 0, 0)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(318, 26, 158), Point3(322, 26, 160), Point3(322, 26, 159)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(314, 26, 160), Point3(318, 26, 158), Point3(318, 26, 159)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Box(Point3(310, 26, 160), Point3(8, 0, 0)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(302, 26, 154), Point3(306, 26, 160), Point3(306, 26, 157)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(302, 26, 154), Point3(304, 26, 148), Point3(305, 26, 151)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(304, 26, 148), Point3(310, 26, 144), Point3(309, 26, 146)), 72, 176, 188, 80), 10, 18, 1), // Current
    Path(Paint(Triangle(Point3(-24, -254, -226), Point3(2, -222, -206), Point3(-9, -238, -216)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(2, -222, -206), Point3(28, -192, -186), Point3(17, -207, -196)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(28, -192, -186), Point3(54, -164, -166), Point3(43, -178, -176)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(-16, -254, -234), Point3(10, -222, -214), Point3(-1, -238, -224)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(10, -222, -214), Point3(36, -192, -194), Point3(25, -207, -204)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(36, -192, -194), Point3(62, -164, -174), Point3(51, -178, -184)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(-24, -254, -226), Point3(-16, -254, -234), Point3(-18, -254, -230)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(54, -164, -166), Point3(62, -164, -174), Point3(60, -164, -170)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(126, -92, -104), Point3(134, -92, -112), Point3(132, -92, -108)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(188, -38, -42), Point3(196, -38, -50), Point3(194, -38, -46)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(242, 0, 20), Point3(250, 0, 16), Point3(248, 0, 18)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(286, 20, 88), Point3(294, 20, 84), Point3(292, 20, 86)), 72, 176, 188, 80), 8, 11, 2), // River0
    Path(Paint(Triangle(Point3(54, -164, -166), Point3(78, -138, -146), Point3(68, -151, -156)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(78, -138, -146), Point3(102, -114, -126), Point3(92, -126, -136)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(102, -114, -126), Point3(126, -92, -104), Point3(116, -103, -115)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(62, -164, -174), Point3(86, -138, -154), Point3(76, -151, -164)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(86, -138, -154), Point3(110, -114, -134), Point3(100, -126, -144)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(110, -114, -134), Point3(134, -92, -112), Point3(124, -103, -123)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(-24, -254, -226), Point3(-16, -254, -234), Point3(-18, -254, -230)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(54, -164, -166), Point3(62, -164, -174), Point3(60, -164, -170)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(126, -92, -104), Point3(134, -92, -112), Point3(132, -92, -108)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(188, -38, -42), Point3(196, -38, -50), Point3(194, -38, -46)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(242, 0, 20), Point3(250, 0, 16), Point3(248, 0, 18)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(286, 20, 88), Point3(294, 20, 84), Point3(292, 20, 86)), 72, 176, 188, 80), 10, 13, 2), // River1
    Path(Paint(Triangle(Point3(126, -92, -104), Point3(148, -72, -84), Point3(139, -82, -94)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(148, -72, -84), Point3(168, -54, -64), Point3(160, -63, -74)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(168, -54, -64), Point3(188, -38, -42), Point3(180, -46, -53)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(188, -38, -42), Point3(208, -24, -20), Point3(200, -31, -31)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(134, -92, -112), Point3(156, -72, -92), Point3(147, -82, -102)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(156, -72, -92), Point3(176, -54, -72), Point3(168, -63, -82)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(176, -54, -72), Point3(196, -38, -50), Point3(188, -46, -61)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(196, -38, -50), Point3(216, -24, -28), Point3(208, -31, -39)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(-24, -254, -226), Point3(-16, -254, -234), Point3(-18, -254, -230)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(54, -164, -166), Point3(62, -164, -174), Point3(60, -164, -170)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(126, -92, -104), Point3(134, -92, -112), Point3(132, -92, -108)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(188, -38, -42), Point3(196, -38, -50), Point3(194, -38, -46)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(242, 0, 20), Point3(250, 0, 16), Point3(248, 0, 18)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(286, 20, 88), Point3(294, 20, 84), Point3(292, 20, 86)), 72, 176, 188, 80), 13, 16, 2), // River2
    Path(Paint(Triangle(Point3(208, -24, -20), Point3(226, -10, 0), Point3(219, -17, -10)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(226, -10, 0), Point3(242, 0, 20), Point3(236, -5, 10)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(242, 0, 20), Point3(258, 8, 44), Point3(252, 4, 32)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(216, -24, -28), Point3(234, -10, -8), Point3(227, -17, -18)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(234, -10, -8), Point3(250, 0, 16), Point3(244, -5, 4)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(250, 0, 16), Point3(266, 8, 40), Point3(260, 4, 28)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(-24, -254, -226), Point3(-16, -254, -234), Point3(-18, -254, -230)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(54, -164, -166), Point3(62, -164, -174), Point3(60, -164, -170)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(126, -92, -104), Point3(134, -92, -112), Point3(132, -92, -108)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(188, -38, -42), Point3(196, -38, -50), Point3(194, -38, -46)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(242, 0, 20), Point3(250, 0, 16), Point3(248, 0, 18)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(286, 20, 88), Point3(294, 20, 84), Point3(292, 20, 86)), 72, 176, 188, 80), 16, 19, 2), // River3
    Path(Paint(Triangle(Point3(258, 8, 44), Point3(272, 16, 66), Point3(267, 12, 55)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(272, 16, 66), Point3(286, 20, 88), Point3(281, 18, 77)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(286, 20, 88), Point3(300, 24, 112), Point3(295, 22, 100)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(300, 24, 112), Point3(314, 24, 134), Point3(309, 24, 123)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(266, 8, 40), Point3(280, 16, 62), Point3(275, 12, 51)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(280, 16, 62), Point3(294, 20, 84), Point3(289, 18, 73)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(294, 20, 84), Point3(308, 24, 108), Point3(303, 22, 96)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(308, 24, 108), Point3(322, 24, 130), Point3(317, 24, 119)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(-24, -254, -226), Point3(-16, -254, -234), Point3(-18, -254, -230)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(54, -164, -166), Point3(62, -164, -174), Point3(60, -164, -170)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(126, -92, -104), Point3(134, -92, -112), Point3(132, -92, -108)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(188, -38, -42), Point3(196, -38, -50), Point3(194, -38, -46)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(242, 0, 20), Point3(250, 0, 16), Point3(248, 0, 18)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(286, 20, 88), Point3(294, 20, 84), Point3(292, 20, 86)), 72, 176, 188, 80), 19, 22, 2), // River4
    Path(Paint(Triangle(Point3(206, -372, -166), Point3(218, -324, -154), Point3(214, -348, -160)), 72, 176, 188, 80), 10, 13, 2), // Brook10
    Path(Paint(Triangle(Point3(218, -324, -154), Point3(232, -268, -140), Point3(227, -296, -147)), 72, 176, 188, 80), 10, 13, 2), // Brook10
    Path(Paint(Triangle(Point3(214, -372, -174), Point3(226, -324, -162), Point3(222, -348, -168)), 72, 176, 188, 80), 10, 13, 2), // Brook10
    Path(Paint(Triangle(Point3(226, -324, -162), Point3(240, -268, -148), Point3(235, -296, -155)), 72, 176, 188, 80), 10, 13, 2), // Brook10
    Path(Paint(Triangle(Point3(206, -372, -166), Point3(214, -372, -174), Point3(212, -372, -170)), 72, 176, 188, 80), 10, 13, 2), // Brook10
    Path(Paint(Triangle(Point3(244, -218, -128), Point3(252, -218, -136), Point3(250, -218, -132)), 72, 176, 188, 80), 10, 13, 2), // Brook10
    Path(Paint(Triangle(Point3(282, -80, -90), Point3(290, -80, -98), Point3(288, -80, -94)), 72, 176, 188, 80), 10, 13, 2), // Brook10
    Path(Paint(Triangle(Point3(320, -12, -52), Point3(328, -12, -60), Point3(326, -12, -56)), 72, 176, 188, 80), 10, 13, 2), // Brook10
    Path(Paint(Box(Point3(368, 4, -30), Point3(0, 0, 12)), 72, 176, 188, 80), 10, 13, 2), // Brook10
    Path(Paint(Triangle(Point3(232, -268, -140), Point3(244, -218, -128), Point3(240, -243, -134)), 72, 176, 188, 80), 12, 15, 2), // Brook11
    Path(Paint(Triangle(Point3(244, -218, -128), Point3(256, -172, -116), Point3(252, -195, -122)), 72, 176, 188, 80), 12, 15, 2), // Brook11
    Path(Paint(Triangle(Point3(240, -268, -148), Point3(252, -218, -136), Point3(248, -243, -142)), 72, 176, 188, 80), 12, 15, 2), // Brook11
    Path(Paint(Triangle(Point3(252, -218, -136), Point3(264, -172, -124), Point3(260, -195, -130)), 72, 176, 188, 80), 12, 15, 2), // Brook11
    Path(Paint(Triangle(Point3(206, -372, -166), Point3(214, -372, -174), Point3(212, -372, -170)), 72, 176, 188, 80), 12, 15, 2), // Brook11
    Path(Paint(Triangle(Point3(244, -218, -128), Point3(252, -218, -136), Point3(250, -218, -132)), 72, 176, 188, 80), 12, 15, 2), // Brook11
    Path(Paint(Triangle(Point3(282, -80, -90), Point3(290, -80, -98), Point3(288, -80, -94)), 72, 176, 188, 80), 12, 15, 2), // Brook11
    Path(Paint(Triangle(Point3(320, -12, -52), Point3(328, -12, -60), Point3(326, -12, -56)), 72, 176, 188, 80), 12, 15, 2), // Brook11
    Path(Paint(Box(Point3(368, 4, -30), Point3(0, 0, 12)), 72, 176, 188, 80), 12, 15, 2), // Brook11
    Path(Paint(Triangle(Point3(256, -172, -116), Point3(270, -126, -102), Point3(265, -149, -109)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(270, -126, -102), Point3(282, -80, -90), Point3(278, -103, -96)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(282, -80, -90), Point3(296, -44, -76), Point3(291, -62, -83)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(264, -172, -124), Point3(278, -126, -110), Point3(273, -149, -117)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(278, -126, -110), Point3(290, -80, -98), Point3(286, -103, -104)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(290, -80, -98), Point3(304, -44, -84), Point3(299, -62, -91)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(206, -372, -166), Point3(214, -372, -174), Point3(212, -372, -170)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(244, -218, -128), Point3(252, -218, -136), Point3(250, -218, -132)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(282, -80, -90), Point3(290, -80, -98), Point3(288, -80, -94)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(320, -12, -52), Point3(328, -12, -60), Point3(326, -12, -56)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Box(Point3(368, 4, -30), Point3(0, 0, 12)), 72, 176, 188, 80), 14, 17, 2), // Brook12
    Path(Paint(Triangle(Point3(296, -44, -76), Point3(308, -24, -64), Point3(304, -34, -70)), 72, 176, 188, 80), 16, 19, 2), // Brook13
    Path(Paint(Triangle(Point3(308, -24, -64), Point3(320, -12, -52), Point3(316, -18, -58)), 72, 176, 188, 80), 16, 19, 2), // Brook13
    Path(Paint(Triangle(Point3(304, -44, -84), Point3(316, -24, -72), Point3(312, -34, -78)), 72, 176, 188, 80), 16, 19, 2), // Brook13
    Path(Paint(Triangle(Point3(316, -24, -72), Point3(328, -12, -60), Point3(324, -18, -66)), 72, 176, 188, 80), 16, 19, 2), // Brook13
    Path(Paint(Triangle(Point3(206, -372, -166), Point3(214, -372, -174), Point3(212, -372, -170)), 72, 176, 188, 80), 16, 19, 2), // Brook13
    Path(Paint(Triangle(Point3(244, -218, -128), Point3(252, -218, -136), Point3(250, -218, -132)), 72, 176, 188, 80), 16, 19, 2), // Brook13
    Path(Paint(Triangle(Point3(282, -80, -90), Point3(290, -80, -98), Point3(288, -80, -94)), 72, 176, 188, 80), 16, 19, 2), // Brook13
    Path(Paint(Triangle(Point3(320, -12, -52), Point3(328, -12, -60), Point3(326, -12, -56)), 72, 176, 188, 80), 16, 19, 2), // Brook13
    Path(Paint(Box(Point3(368, 4, -30), Point3(0, 0, 12)), 72, 176, 188, 80), 16, 19, 2), // Brook13
    Path(Paint(Triangle(Point3(320, -12, -52), Point3(334, -4, -38), Point3(329, -8, -45)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(334, -4, -38), Point3(348, 4, -26), Point3(343, 0, -32)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(348, 4, -26), Point3(368, 4, -24), Point3(360, 4, -25)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(328, -12, -60), Point3(342, -4, -46), Point3(337, -8, -53)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(342, -4, -46), Point3(352, 4, -34), Point3(349, 0, -40)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(352, 4, -34), Point3(368, 4, -36), Point3(362, 4, -35)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(206, -372, -166), Point3(214, -372, -174), Point3(212, -372, -170)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(244, -218, -128), Point3(252, -218, -136), Point3(250, -218, -132)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(282, -80, -90), Point3(290, -80, -98), Point3(288, -80, -94)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(320, -12, -52), Point3(328, -12, -60), Point3(326, -12, -56)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Box(Point3(368, 4, -30), Point3(0, 0, 12)), 72, 176, 188, 80), 18, 21, 2), // Brook14
    Path(Paint(Triangle(Point3(-174, -404, 234), Point3(-162, -340, 246), Point3(-166, -372, 240)), 72, 176, 188, 80), 10, 13, 2), // Brook20
    Path(Paint(Triangle(Point3(-162, -340, 246), Point3(-148, -276, 260), Point3(-153, -308, 253)), 72, 176, 188, 80), 10, 13, 2), // Brook20
    Path(Paint(Triangle(Point3(-166, -404, 226), Point3(-154, -340, 238), Point3(-158, -372, 232)), 72, 176, 188, 80), 10, 13, 2), // Brook20
    Path(Paint(Triangle(Point3(-154, -340, 238), Point3(-140, -276, 252), Point3(-145, -308, 245)), 72, 176, 188, 80), 10, 13, 2), // Brook20
    Path(Paint(Triangle(Point3(-174, -404, 234), Point3(-166, -404, 226), Point3(-168, -404, 230)), 72, 176, 188, 80), 10, 13, 2), // Brook20
    Path(Paint(Triangle(Point3(-136, -220, 272), Point3(-128, -220, 264), Point3(-130, -220, 268)), 72, 176, 188, 80), 10, 13, 2), // Brook20
    Path(Paint(Triangle(Point3(-98, -68, 310), Point3(-90, -68, 302), Point3(-92, -68, 306)), 72, 176, 188, 80), 10, 13, 2), // Brook20
    Path(Paint(Triangle(Point3(-60, -12, 348), Point3(-52, -12, 340), Point3(-54, -12, 344)), 72, 176, 188, 80), 10, 13, 2), // Brook20
    Path(Paint(Triangle(Point3(-22, 6, 386), Point3(-14, 6, 378), Point3(-16, 6, 382)), 72, 176, 188, 80), 10, 13, 2), // Brook20
    Path(Paint(Triangle(Point3(-148, -276, 260), Point3(-136, -220, 272), Point3(-140, -248, 266)), 72, 176, 188, 80), 12, 15, 2), // Brook21
    Path(Paint(Triangle(Point3(-136, -220, 272), Point3(-124, -166, 284), Point3(-128, -193, 278)), 72, 176, 188, 80), 12, 15, 2), // Brook21
    Path(Paint(Triangle(Point3(-140, -276, 252), Point3(-128, -220, 264), Point3(-132, -248, 258)), 72, 176, 188, 80), 12, 15, 2), // Brook21
    Path(Paint(Triangle(Point3(-128, -220, 264), Point3(-116, -166, 276), Point3(-120, -193, 270)), 72, 176, 188, 80), 12, 15, 2), // Brook21
    Path(Paint(Triangle(Point3(-174, -404, 234), Point3(-166, -404, 226), Point3(-168, -404, 230)), 72, 176, 188, 80), 12, 15, 2), // Brook21
    Path(Paint(Triangle(Point3(-136, -220, 272), Point3(-128, -220, 264), Point3(-130, -220, 268)), 72, 176, 188, 80), 12, 15, 2), // Brook21
    Path(Paint(Triangle(Point3(-98, -68, 310), Point3(-90, -68, 302), Point3(-92, -68, 306)), 72, 176, 188, 80), 12, 15, 2), // Brook21
    Path(Paint(Triangle(Point3(-60, -12, 348), Point3(-52, -12, 340), Point3(-54, -12, 344)), 72, 176, 188, 80), 12, 15, 2), // Brook21
    Path(Paint(Triangle(Point3(-22, 6, 386), Point3(-14, 6, 378), Point3(-16, 6, 382)), 72, 176, 188, 80), 12, 15, 2), // Brook21
    Path(Paint(Triangle(Point3(-124, -166, 284), Point3(-110, -112, 298), Point3(-115, -139, 291)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-110, -112, 298), Point3(-98, -68, 310), Point3(-102, -90, 304)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-98, -68, 310), Point3(-84, -40, 324), Point3(-89, -54, 317)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-116, -166, 276), Point3(-102, -112, 290), Point3(-107, -139, 283)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-102, -112, 290), Point3(-90, -68, 302), Point3(-94, -90, 296)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-90, -68, 302), Point3(-76, -40, 316), Point3(-81, -54, 309)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-174, -404, 234), Point3(-166, -404, 226), Point3(-168, -404, 230)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-136, -220, 272), Point3(-128, -220, 264), Point3(-130, -220, 268)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-98, -68, 310), Point3(-90, -68, 302), Point3(-92, -68, 306)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-60, -12, 348), Point3(-52, -12, 340), Point3(-54, -12, 344)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-22, 6, 386), Point3(-14, 6, 378), Point3(-16, 6, 382)), 72, 176, 188, 80), 14, 17, 2), // Brook22
    Path(Paint(Triangle(Point3(-84, -40, 324), Point3(-72, -24, 336), Point3(-76, -32, 330)), 72, 176, 188, 80), 16, 19, 2), // Brook23
    Path(Paint(Triangle(Point3(-72, -24, 336), Point3(-60, -12, 348), Point3(-64, -18, 342)), 72, 176, 188, 80), 16, 19, 2), // Brook23
    Path(Paint(Triangle(Point3(-76, -40, 316), Point3(-64, -24, 328), Point3(-68, -32, 322)), 72, 176, 188, 80), 16, 19, 2), // Brook23
    Path(Paint(Triangle(Point3(-64, -24, 328), Point3(-52, -12, 340), Point3(-56, -18, 334)), 72, 176, 188, 80), 16, 19, 2), // Brook23
    Path(Paint(Triangle(Point3(-174, -404, 234), Point3(-166, -404, 226), Point3(-168, -404, 230)), 72, 176, 188, 80), 16, 19, 2), // Brook23
    Path(Paint(Triangle(Point3(-136, -220, 272), Point3(-128, -220, 264), Point3(-130, -220, 268)), 72, 176, 188, 80), 16, 19, 2), // Brook23
    Path(Paint(Triangle(Point3(-98, -68, 310), Point3(-90, -68, 302), Point3(-92, -68, 306)), 72, 176, 188, 80), 16, 19, 2), // Brook23
    Path(Paint(Triangle(Point3(-60, -12, 348), Point3(-52, -12, 340), Point3(-54, -12, 344)), 72, 176, 188, 80), 16, 19, 2), // Brook23
    Path(Paint(Triangle(Point3(-22, 6, 386), Point3(-14, 6, 378), Point3(-16, 6, 382)), 72, 176, 188, 80), 16, 19, 2), // Brook23
    Path(Paint(Triangle(Point3(-60, -12, 348), Point3(-46, -2, 362), Point3(-51, -7, 355)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-46, -2, 362), Point3(-34, 4, 374), Point3(-38, 1, 368)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-34, 4, 374), Point3(-22, 6, 386), Point3(-26, 5, 380)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-52, -12, 340), Point3(-38, -2, 354), Point3(-43, -7, 347)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-38, -2, 354), Point3(-26, 4, 366), Point3(-30, 1, 360)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-26, 4, 366), Point3(-14, 6, 378), Point3(-18, 5, 372)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-174, -404, 234), Point3(-166, -404, 226), Point3(-168, -404, 230)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-136, -220, 272), Point3(-128, -220, 264), Point3(-130, -220, 268)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-98, -68, 310), Point3(-90, -68, 302), Point3(-92, -68, 306)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-60, -12, 348), Point3(-52, -12, 340), Point3(-54, -12, 344)), 72, 176, 188, 80), 18, 21, 2), // Brook24
    Path(Paint(Triangle(Point3(-22, 6, 386), Point3(-14, 6, 378), Point3(-16, 6, 382)), 72, 176, 188, 80), 18, 21, 2), // Brook24
  ]
}

fn wild(sprout: Int) -> List(Path) {
  list.flatten([
    [
      Path(Paint(Box(Point3(94, -4, 172), Point3(6, 28, 6)), 102, 64, 32, 16), 10, 18, 2), // Trunk0
      Path(Paint(Box(Point3(166, -6, 142), Point3(8, 32, 8)), 102, 64, 32, 16), 10, 18, 2), // Trunk1
      Path(Paint(Box(Point3(252, -8, 162), Point3(8, 36, 8)), 102, 64, 32, 16), 10, 18, 2), // Trunk2
      Path(Paint(Box(Point3(308, -10, 202), Point3(8, 40, 8)), 102, 64, 32, 16), 10, 18, 2), // Trunk3
      Path(Paint(Box(Point3(58, -7, 222), Point3(6, 28, 6)), 102, 64, 32, 16), 10, 18, 2), // Trunk4
      Path(Paint(Box(Point3(338, -6, 242), Point3(8, 32, 8)), 102, 64, 32, 16), 10, 18, 2), // Trunk5
      Path(Paint(Box(Point3(214, -8, 100), Point3(8, 36, 8)), 102, 64, 32, 16), 10, 18, 2), // Trunk6
      Path(Paint(Box(Point3(142, -10, 118), Point3(8, 40, 8)), 102, 64, 32, 16), 10, 18, 2), // Trunk7
      Path(Paint(Box(Point3(358, -4, 172), Point3(6, 28, 6)), 102, 64, 32, 16), 10, 18, 2), // Trunk8
      Path(Paint(Box(Point3(82, -6, 258), Point3(8, 32, 8)), 102, 64, 32, 16), 10, 18, 2), // Trunk9
    ],
    crown(94, -18, 172, 20 + sprout * 6 / 100, 1, -1),
    crown(166, -22, 142, 24 + sprout * 6 / 100, -1, 1),
    crown(252, -26, 162, 28 + sprout * 6 / 100, 1, 1),
    crown(308, -30, 202, 20 + sprout * 6 / 100, -1, -1),
    crown(58, -21, 222, 24 + sprout * 6 / 100, 1, 1),
    crown(338, -22, 242, 28 + sprout * 6 / 100, -1, 1),
    crown(214, -26, 100, 20 + sprout * 6 / 100, 1, -1),
    crown(142, -30, 118, 24 + sprout * 6 / 100, -1, 1),
    crown(358, -18, 172, 28 + sprout * 6 / 100, 1, 1),
    crown(82, -22, 258, 20 + sprout * 6 / 100, -1, -1),
    pinetree(-88, 216, -200, 96 + sprout * 12 / 100),
    pinetree(-52, 152, -192, 104 + sprout * 12 / 100),
    pinetree(-52, 184, -156, 112 + sprout * 12 / 100),
    pinetree(-52, 216, -116, 96 + sprout * 12 / 100),
    pinetree(-16, 88, -196, 104 + sprout * 12 / 100),
    pinetree(-16, 120, -152, 112 + sprout * 12 / 100),
    pinetree(-16, 152, -114, 96 + sprout * 12 / 100),
    pinetree(-16, 184, -78, 104 + sprout * 12 / 100),
    shrub(270, 10, 214, 12 + sprout * 4 / 100),
    shrub(300, 10, 230, 12 + sprout * 4 / 100),
  ])
}

fn outpost() -> List(Path) {
  [
    Path(Paint(Box(Point3(134, -58, 250), Point3(0, 0, 84)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(190, -58, 208), Point3(112, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(246, -58, 250), Point3(0, 0, 84)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(190, -58, 292), Point3(112, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(190, 10, 288), Point3(0, 0, 8)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(218, 10, 292), Point3(56, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(246, 10, 250), Point3(0, 0, 84)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(190, 10, 208), Point3(112, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(134, 10, 250), Point3(0, 0, 84)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(154, 10, 292), Point3(40, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(174, 10, 288), Point3(0, 0, 8)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(182, 10, 284), Point3(16, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(134, -24, 208), Point3(0, 68, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(246, -24, 208), Point3(0, 68, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(182, -16, 292), Point3(16, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(174, -3, 292), Point3(0, 26, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(134, -24, 292), Point3(0, 68, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(246, -24, 292), Point3(0, 68, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(190, -3, 292), Point3(0, 26, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(246, -18, 264), Point3(0, 16, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(246, -26, 256), Point3(0, 0, 16)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(246, -10, 256), Point3(0, 0, 16)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(246, -18, 248), Point3(0, 16, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(190, -16, 288), Point3(0, 0, 8)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(182, -16, 284), Point3(16, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(174, -16, 288), Point3(0, 0, 8)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(174, -3, 284), Point3(0, 26, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(190, -3, 284), Point3(0, 26, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(241, -26, 248), Point3(10, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(236, -26, 256), Point3(0, 0, 16)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(241, -26, 264), Point3(10, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(241, -10, 264), Point3(10, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(236, -10, 256), Point3(0, 0, 16)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(241, -10, 248), Point3(10, 0, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(236, -18, 248), Point3(0, 16, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(236, -18, 264), Point3(0, 16, 0)), 112, 64, 34, 22), 16, 26, 2), // Cabin
    Path(Paint(Box(Point3(190, -80, 250), Point3(128, 0, 0)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Box(Point3(190, -58, 200), Point3(128, 0, 0)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Box(Point3(190, -58, 300), Point3(128, 0, 0)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(126, -80, 250), Point3(126, -58, 200), Point3(128, -69, 225)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(126, -80, 250), Point3(126, -58, 300), Point3(128, -69, 275)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(254, -80, 250), Point3(254, -58, 200), Point3(256, -69, 225)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(254, -80, 250), Point3(254, -58, 300), Point3(256, -69, 275)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(148, -80, 250), Point3(148, -58, 300), Point3(150, -69, 275)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(148, -80, 250), Point3(148, -58, 200), Point3(150, -69, 225)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(168, -80, 250), Point3(168, -58, 300), Point3(170, -69, 275)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(168, -80, 250), Point3(168, -58, 200), Point3(170, -69, 225)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(190, -80, 250), Point3(190, -58, 300), Point3(192, -69, 275)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(190, -80, 250), Point3(190, -58, 200), Point3(192, -69, 225)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(212, -80, 250), Point3(212, -58, 300), Point3(214, -69, 275)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(212, -80, 250), Point3(212, -58, 200), Point3(214, -69, 225)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(232, -80, 250), Point3(232, -58, 300), Point3(234, -69, 275)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Triangle(Point3(232, -80, 250), Point3(232, -58, 200), Point3(234, -69, 225)), 168, 124, 54, 24), 18, 28, 2), // CabinRoof
    Path(Paint(Box(Point3(156, 8, 290), Point3(36, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(216, 8, 290), Point3(52, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(244, 8, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(190, 8, 210), Point3(104, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(136, 8, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(156, -2, 290), Point3(36, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(216, -2, 290), Point3(52, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(244, -2, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(156, -12, 290), Point3(36, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(216, -12, 290), Point3(52, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(244, -12, 230), Point3(0, 0, 36)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(244, -12, 276), Point3(0, 0, 24)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(190, -12, 210), Point3(104, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(136, -12, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(190, -22, 290), Point3(104, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(244, -22, 230), Point3(0, 0, 36)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(244, -22, 276), Point3(0, 0, 24)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(190, -32, 290), Point3(104, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(244, -32, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(190, -32, 210), Point3(104, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(136, -32, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(190, -42, 290), Point3(104, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(244, -42, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(190, -52, 290), Point3(104, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(244, -52, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(190, -52, 210), Point3(104, 0, 0)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(136, -52, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 16, 26, 2), // Logs
    Path(Paint(Box(Point3(134, -24, 208), Point3(6, 64, 6)), 176, 98, 46, 32), 16, 26, 2), // Post134208
    Path(Paint(Box(Point3(246, -24, 208), Point3(6, 64, 6)), 176, 98, 46, 32), 16, 26, 2), // Post246208
    Path(Paint(Box(Point3(134, -24, 292), Point3(6, 64, 6)), 176, 98, 46, 32), 16, 26, 2), // Post134292
    Path(Paint(Box(Point3(246, -24, 292), Point3(6, 64, 6)), 176, 98, 46, 32), 16, 26, 2), // Post246292
    Path(Paint(Box(Point3(174, -3, 292), Point3(0, 26, 0)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(190, -3, 292), Point3(0, 26, 0)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(182, -16, 292), Point3(16, 0, 0)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(178, -3, 292), Point3(0, 22, 0)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(186, -3, 292), Point3(0, 22, 0)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(190, -6, 292), Point3(4, 0, 0)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(244, -18, 248), Point3(0, 16, 0)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(244, -18, 264), Point3(0, 16, 0)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(244, -26, 256), Point3(0, 0, 16)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(244, -10, 256), Point3(0, 0, 16)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(244, -18, 256), Point3(0, 0, 16)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(244, -18, 256), Point3(0, 16, 0)), 176, 98, 46, 32), 18, 28, 2), // Frames
    Path(Paint(Box(Point3(244, -64, 250), Point3(0, 0, 76)), 176, 98, 46, 32), 18, 28, 2), // Gable
    Path(Paint(Box(Point3(244, -68, 250), Point3(0, 0, 52)), 176, 98, 46, 32), 18, 28, 2), // Gable
    Path(Paint(Box(Point3(244, -76, 250), Point3(0, 0, 24)), 176, 98, 46, 32), 18, 28, 2), // Gable
    Path(Paint(Box(Point3(188, 6, 296), Point3(52, 0, 0)), 176, 98, 46, 32), 18, 28, 2), // Porch
    Path(Paint(Box(Point3(188, 6, 304), Point3(52, 0, 0)), 176, 98, 46, 32), 18, 28, 2), // Porch
    Path(Paint(Box(Point3(188, 6, 312), Point3(52, 0, 0)), 176, 98, 46, 32), 18, 28, 2), // Porch
    Path(Paint(Box(Point3(188, 6, 320), Point3(52, 0, 0)), 176, 98, 46, 32), 18, 28, 2), // Porch
    Path(Paint(Box(Point3(162, 6, 312), Point3(0, 0, 32)), 176, 98, 46, 32), 18, 28, 2), // Porch
    Path(Paint(Box(Point3(214, 6, 312), Point3(0, 0, 32)), 176, 98, 46, 32), 18, 28, 2), // Porch
    Path(Paint(Box(Point3(162, -8, 328), Point3(6, 28, 6)), 176, 98, 46, 32), 18, 28, 2), // PorchPostL
    Path(Paint(Box(Point3(214, -8, 328), Point3(6, 28, 6)), 176, 98, 46, 32), 18, 28, 2), // PorchPostR
    Path(Paint(Box(Point3(188, -22, 328), Point3(52, 0, 0)), 176, 98, 46, 32), 18, 28, 2), // PorchBeam
    Path(Paint(Box(Point3(188, 8, 338), Point3(40, 4, 12)), 112, 64, 34, 22), 18, 26, 2), // Step1
    Path(Paint(Box(Point3(188, 10, 350), Point3(48, 2, 12)), 112, 64, 34, 22), 18, 26, 2), // Step2
    Path(Paint(Box(Point3(160, -86, 250), Point3(14, 44, 14)), 92, 102, 118, 14), 20, 30, 2), // Chimney
    Path(Paint(Box(Point3(160, -72, 242), Point3(16, 0, 0)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(168, -72, 250), Point3(0, 0, 16)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(160, -72, 258), Point3(16, 0, 0)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(152, -72, 250), Point3(0, 0, 16)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(160, -82, 242), Point3(16, 0, 0)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(168, -82, 250), Point3(0, 0, 16)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(160, -82, 258), Point3(16, 0, 0)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(152, -82, 250), Point3(0, 0, 16)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(160, -92, 242), Point3(16, 0, 0)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(168, -92, 250), Point3(0, 0, 16)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(160, -92, 258), Point3(16, 0, 0)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(152, -92, 250), Point3(0, 0, 16)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(160, -102, 242), Point3(16, 0, 0)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(168, -102, 250), Point3(0, 0, 16)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(160, -102, 258), Point3(16, 0, 0)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(152, -102, 250), Point3(0, 0, 16)), 92, 102, 118, 14), 20, 30, 1), // ChimneyCourses
    Path(Paint(Box(Point3(148, 8, 294), Point3(16, 6, 8)), 92, 102, 118, 14), 16, 24, 2), // Plinth0
    Path(Paint(Box(Point3(176, 8, 294), Point3(16, 6, 8)), 92, 102, 118, 14), 16, 24, 2), // Plinth1
    Path(Paint(Box(Point3(208, 8, 294), Point3(16, 6, 8)), 92, 102, 118, 14), 16, 24, 2), // Plinth2
    Path(Paint(Box(Point3(232, 8, 294), Point3(16, 6, 8)), 92, 102, 118, 14), 16, 24, 2), // Plinth3
    Path(Paint(Box(Point3(182, -1, 285), Point3(12, 20, 4)), 72, 36, 18, 14), 20, 28, 2), // CabinDoor
    Path(Paint(Box(Point3(74, -166, 226), Point3(0, 0, 40)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(94, -166, 206), Point3(40, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(114, -166, 226), Point3(0, 0, 40)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(94, -166, 246), Point3(40, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(100, 10, 241), Point3(0, 0, 10)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(107, 10, 246), Point3(14, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(114, 10, 226), Point3(0, 0, 40)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(94, 10, 206), Point3(40, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(74, 10, 226), Point3(0, 0, 40)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(81, 10, 246), Point3(14, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(88, 10, 241), Point3(0, 0, 10)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(94, 10, 236), Point3(12, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(74, -78, 206), Point3(0, 176, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(114, -78, 206), Point3(0, 176, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(94, -12, 246), Point3(12, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(88, -1, 246), Point3(0, 22, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(74, -78, 246), Point3(0, 176, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(114, -78, 246), Point3(0, 176, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(100, -1, 246), Point3(0, 22, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(114, -110, 232), Point3(0, 16, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(114, -102, 226), Point3(0, 0, 12)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(114, -110, 220), Point3(0, 16, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(114, -118, 226), Point3(0, 0, 12)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(100, -12, 241), Point3(0, 0, 10)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(94, -12, 236), Point3(12, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(88, -12, 241), Point3(0, 0, 10)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(88, -1, 236), Point3(0, 22, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(100, -1, 236), Point3(0, 22, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(109, -118, 220), Point3(10, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(104, -118, 226), Point3(0, 0, 12)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(109, -118, 232), Point3(10, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(109, -102, 232), Point3(10, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(104, -102, 226), Point3(0, 0, 12)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(109, -102, 220), Point3(10, 0, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(104, -110, 220), Point3(0, 16, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(104, -110, 232), Point3(0, 16, 0)), 112, 64, 34, 22), 18, 30, 2), // Tower
    Path(Paint(Box(Point3(94, -186, 226), Point3(48, 0, 0)), 112, 64, 34, 22), 22, 32, 2), // TowerRoof
    Path(Paint(Box(Point3(94, -166, 202), Point3(48, 0, 0)), 112, 64, 34, 22), 22, 32, 2), // TowerRoof
    Path(Paint(Box(Point3(94, -166, 250), Point3(48, 0, 0)), 112, 64, 34, 22), 22, 32, 2), // TowerRoof
    Path(Paint(Triangle(Point3(70, -186, 226), Point3(70, -166, 202), Point3(72, -176, 214)), 112, 64, 34, 22), 22, 32, 2), // TowerRoof
    Path(Paint(Triangle(Point3(70, -186, 226), Point3(70, -166, 250), Point3(72, -176, 238)), 112, 64, 34, 22), 22, 32, 2), // TowerRoof
    Path(Paint(Triangle(Point3(118, -186, 226), Point3(118, -166, 202), Point3(120, -176, 214)), 112, 64, 34, 22), 22, 32, 2), // TowerRoof
    Path(Paint(Triangle(Point3(118, -186, 226), Point3(118, -166, 250), Point3(120, -176, 238)), 112, 64, 34, 22), 22, 32, 2), // TowerRoof
    Path(Paint(Box(Point3(94, -160, 226), Point3(50, 4, 50)), 176, 98, 46, 32), 22, 32, 2), // Gallery
    Path(Paint(Box(Point3(288, -10, 210), Point3(52, 40, 44)), 112, 64, 34, 22), 16, 26, 2), // Shed
    Path(Paint(Box(Point3(288, -44, 210), Point3(60, 0, 0)), 112, 64, 34, 22), 18, 28, 2), // ShedRoof
    Path(Paint(Box(Point3(288, -30, 184), Point3(60, 0, 0)), 112, 64, 34, 22), 18, 28, 2), // ShedRoof
    Path(Paint(Box(Point3(288, -30, 236), Point3(60, 0, 0)), 112, 64, 34, 22), 18, 28, 2), // ShedRoof
    Path(Paint(Triangle(Point3(258, -44, 210), Point3(258, -30, 184), Point3(260, -37, 197)), 112, 64, 34, 22), 18, 28, 2), // ShedRoof
    Path(Paint(Triangle(Point3(258, -44, 210), Point3(258, -30, 236), Point3(260, -37, 223)), 112, 64, 34, 22), 18, 28, 2), // ShedRoof
    Path(Paint(Triangle(Point3(318, -44, 210), Point3(318, -30, 184), Point3(320, -37, 197)), 112, 64, 34, 22), 18, 28, 2), // ShedRoof
    Path(Paint(Triangle(Point3(318, -44, 210), Point3(318, -30, 236), Point3(320, -37, 223)), 112, 64, 34, 22), 18, 28, 2), // ShedRoof
    Path(Paint(Box(Point3(254, 2, 296), Point3(16, 16, 16)), 112, 64, 34, 22), 18, 26, 2), // Crate0
    Path(Paint(Box(Point3(272, 4, 312), Point3(12, 12, 14)), 176, 98, 46, 32), 18, 26, 2), // Crate1
    Path(Paint(Box(Point3(82, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post0
    Path(Paint(Box(Point3(100, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post1
    Path(Paint(Box(Point3(118, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post2
    Path(Paint(Box(Point3(136, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post3
    Path(Paint(Box(Point3(154, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post4
    Path(Paint(Box(Point3(172, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post5
    Path(Paint(Box(Point3(190, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post6
    Path(Paint(Box(Point3(226, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post8
    Path(Paint(Box(Point3(244, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post9
    Path(Paint(Box(Point3(262, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post10
    Path(Paint(Box(Point3(280, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post11
    Path(Paint(Box(Point3(298, -4, 186), Point3(6, 28, 6)), 112, 64, 34, 22), 14, 22, 2), // Post12
    Path(Paint(Triangle(Point3(180, 8, 304), Point3(240, 8, 332), Point3(212, 8, 318)), 186, 142, 78, 28), 12, 20, 2), // Trail
    Path(Paint(Triangle(Point3(240, 8, 332), Point3(290, 8, 276), Point3(267, 8, 304)), 186, 142, 78, 28), 12, 20, 2), // Trail
    Path(Paint(Triangle(Point3(282, 22, 176), Point3(290, 8, 276), Point3(288, 15, 226)), 186, 142, 78, 28), 12, 20, 2), // Trail
    Path(Paint(Triangle(Point3(184, 8, 296), Point3(236, 8, 324), Point3(212, 8, 310)), 186, 142, 78, 28), 12, 20, 2), // Trail
    Path(Paint(Triangle(Point3(236, 8, 324), Point3(282, 8, 272), Point3(261, 8, 298)), 186, 142, 78, 28), 12, 20, 2), // Trail
    Path(Paint(Triangle(Point3(274, 22, 176), Point3(282, 8, 272), Point3(280, 15, 224)), 186, 142, 78, 28), 12, 20, 2), // Trail
    Path(Paint(Triangle(Point3(180, 8, 304), Point3(184, 8, 296), Point3(184, 8, 300)), 186, 142, 78, 28), 12, 20, 2), // Trail
    Path(Paint(Box(Point3(278, 22, 176), Point3(8, 0, 0)), 186, 142, 78, 28), 12, 20, 2), // Trail
    Path(Paint(Triangle(Point3(300, 28, 190), Point3(308, 28, 154), Point3(306, 28, 172)), 112, 64, 34, 22), 14, 22, 2), // Jetty
    Path(Paint(Box(Point3(318, 28, 172), Point3(0, 0, 36)), 112, 64, 34, 22), 14, 22, 2), // Jetty
    Path(Paint(Triangle(Point3(328, 28, 154), Point3(336, 28, 190), Point3(334, 28, 172)), 112, 64, 34, 22), 14, 22, 2), // Jetty
  ]
}

fn lights(sprout: Int) -> List(Path) {
  list.flatten([
    [
      Path(Paint(Sphere(Point3(214, -16, 328), 4, 6), 255, 176, 78, 250), 28, 36, 2), // Lantern
      Path(Paint(Box(Point3(239, -18, 256), Point3(2, 10, 10)), 255, 186, 96, 220), 26, 34, 2), // CabinGlass
      Path(Paint(Box(Point3(107, -110, 226), Point3(2, 8, 6)), 255, 186, 96, 220), 28, 36, 2), // TowerGlass
    ],
    column(226, 10, 312, 10 + sprout * 12 / 100, 4, 4, 255, 160, 64, 240, 24, 34),
  ])
}

fn sky(sprout: Int) -> List(Path) {
  list.flatten([
    [
      Path(Paint(Sphere(Point3(-110, -440, 30), 16, 10), 255, 244, 220, 280), 30, 42, 2), // Moon
      Path(Paint(Sphere(Point3(50, -400, -90), 2, 4), 255, 236, 204, 160), 34, 44, 1), // Star0
      Path(Paint(Sphere(Point3(-210, -380, 70), 2, 4), 255, 236, 204, 160), 34, 44, 1), // Star1
      Path(Paint(Sphere(Point3(130, -410, 110), 2, 4), 255, 236, 204, 160), 34, 44, 1), // Star2
      Path(Paint(Sphere(Point3(-30, -420, -150), 2, 4), 255, 236, 204, 160), 34, 44, 1), // Star3
    ],
    wisp(228, -8, 308, 16 + sprout * 30 / 100, 5),
  ])
}
",
  ),
]
