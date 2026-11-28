// A valley at dusk: mountains, a meadow, a river, a pond, and a village.
// Ridges, contour rings, rills, and path ribbons are strokes, because a face is never filled.
// Doors, windows, the belfry, the well, the river, and the pond are cut out of the solids.
// The shape slider grows the branches, the pines, the hedge, the garden, the reeds, and the hearth smoke.

fn draw(shape_slider: Int) -> List(Path) {
  list.flatten([
    land(),
    water(),
    wild(shape_slider),
    village(),
    lights(),
    sky(shape_slider),
  ])
}

fn foliage(x: Int, z: Int, base: Int, h: Int) -> List(Path) {
  [
    Path(Paint(Triangle(Point3(x, base, z), Point3(x + 48 * h / 100, base + 8 * h / 100, z), Point3(x + 9 * h / 100, base + 3 * h / 100, z + 4 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base, z), Point3(x + 15 * h / 100, base + 8 * h / 100, z + 46 * h / 100), Point3(x - 1 * h / 100, base + 3 * h / 100, z + 10 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base, z), Point3(x - 39 * h / 100, base + 8 * h / 100, z + 28 * h / 100), Point3(x - 9 * h / 100, base + 3 * h / 100, z + 2 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base, z), Point3(x - 39 * h / 100, base + 8 * h / 100, z - 28 * h / 100), Point3(x - 5 * h / 100, base + 3 * h / 100, z - 8 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base, z), Point3(x + 15 * h / 100, base + 8 * h / 100, z - 46 * h / 100), Point3(x + 6 * h / 100, base + 3 * h / 100, z - 7 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x + 28 * h / 100, base - 24 * h / 100, z + 20 * h / 100), Point3(x + 4 * h / 100, base - 29 * h / 100, z + 6 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x - 11 * h / 100, base - 24 * h / 100, z + 32 * h / 100), Point3(x - 4 * h / 100, base - 29 * h / 100, z + 5 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x - 34 * h / 100, base - 24 * h / 100, z), Point3(x - 6 * h / 100, base - 29 * h / 100, z - 3 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x - 11 * h / 100, base - 24 * h / 100, z - 32 * h / 100), Point3(x + 1 * h / 100, base - 29 * h / 100, z - 7 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 32 * h / 100, z), Point3(x + 28 * h / 100, base - 24 * h / 100, z - 20 * h / 100), Point3(x + 7 * h / 100, base - 29 * h / 100, z - 2 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x + 21 * h / 100, base - 54 * h / 100, z + 5 * h / 100), Point3(x + 3 * h / 100, base - 59 * h / 100, z + 3 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x + 1 * h / 100, base - 54 * h / 100, z + 22 * h / 100), Point3(x - 1 * h / 100, base - 59 * h / 100, z + 4 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x - 20 * h / 100, base - 54 * h / 100, z + 8 * h / 100), Point3(x - 4 * h / 100, base - 59 * h / 100, z)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x - 14 * h / 100, base - 54 * h / 100, z - 17 * h / 100), Point3(x - 1 * h / 100, base - 59 * h / 100, z - 4 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 62 * h / 100, z), Point3(x + 12 * h / 100, base - 54 * h / 100, z - 19 * h / 100), Point3(x + 4 * h / 100, base - 59 * h / 100, z - 3 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x + 8 * h / 100, base - 76 * h / 100, z + 9 * h / 100), Point3(x + 1 * h / 100, base - 81 * h / 100, z + 2 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x - 6 * h / 100, base - 76 * h / 100, z + 10 * h / 100), Point3(x - 2 * h / 100, base - 81 * h / 100, z + 1 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x - 12 * h / 100, base - 76 * h / 100, z - 3 * h / 100), Point3(x - 2 * h / 100, base - 81 * h / 100, z - 1 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x - 1 * h / 100, base - 76 * h / 100, z - 12 * h / 100), Point3(x + 1 * h / 100, base - 81 * h / 100, z - 2 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x + 11 * h / 100, base - 76 * h / 100, z - 4 * h / 100), Point3(x + 2 * h / 100, base - 81 * h / 100, z)), 36, 92, 58, 24), 8, 18, 2),
    Path(Paint(Triangle(Point3(x, base - 84 * h / 100, z), Point3(x, base - 100 * h / 100, z), Point3(x + 4 * h / 100, base - 92 * h / 100, z + 2 * h / 100)), 36, 92, 58, 24), 8, 18, 2),
  ]
}

fn crown(x: Int, attach: Int, z: Int, r: Int, sx: Int, sz: Int) -> List(Path) {
  [
    stroke(x, attach, z, x, attach - 76 * r / 100, z + 4 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x, attach - 18 * r / 100, z, x + 70 * r / 100 * sx, attach - 32 * r / 100, z + 24 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x, attach - 20 * r / 100, z, x - 62 * r / 100 * sx, attach - 36 * r / 100, z + 28 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x, attach - 22 * r / 100, z, x + 26 * r / 100 * sx, attach - 34 * r / 100, z - 66 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x, attach - 16 * r / 100, z, x - 24 * r / 100 * sx, attach - 28 * r / 100, z + 68 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x + 42 * r / 100 * sx, attach - 26 * r / 100, z + 14 * r / 100 * sz, x + 92 * r / 100 * sx, attach - 22 * r / 100, z + 46 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x - 37 * r / 100 * sx, attach - 30 * r / 100, z + 17 * r / 100 * sz, x - 84 * r / 100 * sx, attach - 24 * r / 100, z + 50 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x + 16 * r / 100 * sx, attach - 28 * r / 100, z - 40 * r / 100 * sz, x + 40 * r / 100 * sx, attach - 22 * r / 100, z - 88 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x - 14 * r / 100 * sx, attach - 22 * r / 100, z + 41 * r / 100 * sz, x - 6 * r / 100 * sx, attach - 16 * r / 100, z + 90 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x, attach - 50 * r / 100, z + 2 * r / 100 * sz, x + 48 * r / 100 * sx, attach - 64 * r / 100, z - 20 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x, attach - 52 * r / 100, z + 2 * r / 100 * sz, x - 44 * r / 100 * sx, attach - 68 * r / 100, z + 22 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
    stroke(x, attach - 70 * r / 100, z + 4 * r / 100 * sz, x + 10 * r / 100 * sx, attach - 96 * r / 100, z + 16 * r / 100 * sz, 48, 118, 62, 30, 8, 18),
  ]
}

fn shrub(x: Int, attach: Int, z: Int, r: Int) -> List(Path) {
  [
    stroke(x, attach, z, x + 80 * r / 100, attach - 28 * r / 100, z + 24 * r / 100, 64, 112, 48, 20, 10, 18),
    stroke(x, attach, z, x - 72 * r / 100, attach - 18 * r / 100, z + 40 * r / 100, 64, 112, 48, 20, 10, 18),
    stroke(x, attach, z, x + 24 * r / 100, attach - 46 * r / 100, z - 70 * r / 100, 64, 112, 48, 20, 10, 18),
    stroke(x, attach, z, x - 28 * r / 100, attach - 22 * r / 100, z - 82 * r / 100, 64, 112, 48, 20, 10, 18),
    stroke(x + 40 * r / 100, attach - 14 * r / 100, z + 12 * r / 100, x + 96 * r / 100, attach - 8 * r / 100, z + 52 * r / 100, 64, 112, 48, 20, 10, 18),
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

fn flower(x: Int, z: Int, r: Int, red: Int, green: Int, blue: Int) -> List(Path) {
  [
    Path(Paint(Sphere(Point3(x, 16 - r, z), r, 4), red, green, blue, 90), 12, 20, 1),
  ]
}

fn column(x: Int, ground: Int, z: Int, h: Int, sx: Int, sz: Int, red: Int, green: Int, blue: Int, glow: Int, t0: Int, t1: Int) -> List(Path) {
  [
    Path(Paint(Box(Point3(x, ground - h / 2, z), Point3(sx, h, sz)), red, green, blue, glow), t0, t1, 1),
  ]
}

fn wisp(x: Int, y: Int, z: Int, h: Int, sx: Int) -> List(Path) {
  [
    Path(Paint(Box(Point3(x, y - h / 2, z), Point3(sx, h, sx)), 186, 188, 196, 22), 34, 48, 1),
  ]
}

fn pinetree(x: Int, z: Int, base: Int, h: Int) -> List(Path) {
  let trunk = h * 28 / 100
  list.append(
    [
      Path(Paint(Box(Point3(x, base - trunk / 2, z), Point3(8, trunk, 8)), 102, 64, 32, 16), 8, 18, 2),
    ],
    foliage(x, z, base - trunk, h - trunk),
  )
}

fn land() -> List(Path) {
  [
    Path(Paint(Triangle(Point3(-140, -16, -342), Point3(-108, -8, -378), Point3(-122, -12, -360)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-188, -34, -336), Point3(-140, -16, -342), Point3(-162, -25, -339)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-240, -8, -348), Point3(-188, -34, -336), Point3(-212, -21, -342)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-240, -8, -348), Point3(-238, -36, -392), Point3(-237, -22, -370)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-238, -36, -392), Point3(-220, -16, -430), Point3(-227, -26, -411)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-220, -16, -430), Point3(-170, -8, -448), Point3(-193, -12, -439)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-170, -8, -448), Point3(-136, -46, -414), Point3(-151, -27, -431)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-136, -46, -414), Point3(-108, -8, -378), Point3(-120, -27, -396)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-150, -48, -352), Point3(-126, -38, -380), Point3(-136, -43, -366)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-186, -64, -348), Point3(-150, -48, -352), Point3(-166, -56, -350)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-226, -38, -356), Point3(-186, -64, -348), Point3(-204, -51, -352)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-226, -38, -356), Point3(-224, -64, -392), Point3(-223, -51, -374)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-224, -64, -392), Point3(-210, -48, -420), Point3(-215, -56, -406)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-210, -48, -420), Point3(-172, -38, -432), Point3(-189, -43, -426)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-172, -38, -432), Point3(-146, -68, -408), Point3(-157, -53, -420)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-146, -68, -408), Point3(-126, -38, -380), Point3(-134, -53, -394)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-160, -84, -364), Point3(-142, -68, -382), Point3(-149, -76, -373)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-184, -92, -360), Point3(-160, -84, -364), Point3(-170, -88, -362)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-212, -66, -366), Point3(-184, -92, -360), Point3(-196, -79, -363)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-212, -66, -366), Point3(-210, -92, -390), Point3(-209, -79, -378)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-210, -92, -390), Point3(-200, -84, -408), Point3(-203, -88, -399)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-200, -84, -408), Point3(-174, -68, -418), Point3(-185, -76, -413)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-174, -68, -418), Point3(-158, -100, -400), Point3(-164, -84, -409)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-158, -100, -400), Point3(-142, -68, -382), Point3(-148, -84, -391)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-170, -116, -374), Point3(-160, -108, -384), Point3(-163, -112, -379)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-182, -120, -372), Point3(-170, -116, -374), Point3(-174, -118, -373)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-196, -108, -376), Point3(-182, -120, -372), Point3(-187, -114, -374)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-196, -120, -388), Point3(-196, -108, -376), Point3(-194, -114, -382)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-196, -120, -388), Point3(-190, -116, -398), Point3(-191, -118, -393)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-190, -116, -398), Point3(-178, -110, -402), Point3(-182, -113, -400)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-178, -110, -402), Point3(-168, -124, -394), Point3(-171, -117, -398)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-168, -124, -394), Point3(-160, -108, -384), Point3(-162, -116, -389)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(46, -60, -350), Point3(94, -16, -368), Point3(72, -38, -359)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-8, -16, -336), Point3(46, -60, -350), Point3(21, -38, -343)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-40, -24, -372), Point3(-8, -16, -336), Point3(-22, -20, -354)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-40, -24, -372), Point3(-34, -44, -412), Point3(-35, -34, -392)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-34, -44, -412), Point3(-6, -16, -450), Point3(-18, -30, -431)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-6, -16, -450), Point3(50, -48, -436), Point3(24, -32, -443)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(50, -48, -436), Point3(90, -20, -412), Point3(72, -34, -424)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(90, -20, -412), Point3(94, -16, -368), Point3(94, -18, -390)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(40, -92, -360), Point3(78, -50, -374), Point3(61, -71, -367)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(0, -50, -350), Point3(40, -92, -360), Point3(22, -71, -355)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-24, -68, -378), Point3(0, -50, -350), Point3(-10, -59, -364)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-24, -68, -378), Point3(-20, -80, -408), Point3(-20, -74, -393)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-20, -80, -408), Point3(2, -50, -436), Point3(-7, -65, -422)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(2, -50, -436), Point3(44, -88, -424), Point3(25, -69, -430)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(44, -88, -424), Point3(74, -60, -406), Point3(61, -74, -415)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(74, -60, -406), Point3(78, -50, -374), Point3(78, -55, -390)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(34, -124, -370), Point3(60, -92, -380), Point3(49, -108, -375)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(8, -88, -364), Point3(34, -124, -370), Point3(23, -106, -367)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-10, -104, -382), Point3(8, -88, -364), Point3(1, -96, -373)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-10, -104, -382), Point3(-6, -116, -402), Point3(-6, -110, -392)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-6, -116, -402), Point3(10, -84, -422), Point3(4, -100, -412)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(10, -84, -422), Point3(36, -120, -414), Point3(25, -102, -418)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(36, -120, -414), Point3(58, -102, -402), Point3(49, -111, -408)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(58, -102, -402), Point3(60, -92, -380), Point3(61, -97, -391)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(30, -152, -380), Point3(44, -136, -386), Point3(39, -144, -383)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(16, -140, -378), Point3(30, -152, -380), Point3(25, -146, -379)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(6, -144, -386), Point3(16, -140, -378), Point3(13, -142, -382)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(6, -144, -386), Point3(8, -148, -398), Point3(9, -146, -392)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(8, -148, -398), Point3(16, -132, -408), Point3(14, -140, -403)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(16, -132, -408), Point3(30, -152, -404), Point3(25, -142, -406)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(30, -152, -404), Point3(42, -144, -398), Point3(38, -148, -401)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(42, -144, -398), Point3(44, -136, -386), Point3(45, -140, -392)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(206, -6, -328), Point3(242, -34, -354), Point3(226, -20, -341)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(156, -6, -338), Point3(206, -6, -328), Point3(183, -6, -333)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(148, -40, -380), Point3(156, -6, -338), Point3(154, -23, -359)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(146, -6, -424), Point3(148, -40, -380), Point3(149, -23, -402)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(146, -6, -424), Point3(194, -16, -436), Point3(172, -11, -430)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(194, -16, -436), Point3(236, -28, -422), Point3(217, -22, -429)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(236, -28, -422), Point3(272, -6, -390), Point3(256, -17, -406)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(242, -34, -354), Point3(272, -6, -390), Point3(259, -20, -372)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(204, -36, -342), Point3(232, -58, -362), Point3(220, -47, -352)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(166, -32, -350), Point3(204, -36, -342), Point3(187, -34, -346)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(160, -60, -382), Point3(166, -32, -350), Point3(165, -46, -366)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(160, -60, -382), Point3(160, -32, -414), Point3(162, -46, -398)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(160, -32, -414), Point3(196, -44, -424), Point3(180, -38, -419)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(196, -44, -424), Point3(228, -52, -412), Point3(214, -48, -418)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(228, -52, -412), Point3(254, -32, -388), Point3(243, -42, -400)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(232, -58, -362), Point3(254, -32, -388), Point3(245, -45, -375)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(202, -68, -356), Point3(222, -80, -368), Point3(214, -74, -362)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(178, -60, -360), Point3(202, -68, -356), Point3(192, -64, -358)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(174, -88, -382), Point3(178, -60, -360), Point3(178, -74, -371)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(172, -58, -404), Point3(174, -88, -382), Point3(175, -73, -393)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(172, -58, -404), Point3(198, -76, -410), Point3(187, -67, -407)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(198, -76, -410), Point3(218, -80, -404), Point3(210, -78, -407)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(218, -80, -404), Point3(236, -56, -386), Point3(229, -68, -395)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(222, -80, -368), Point3(236, -56, -386), Point3(231, -68, -377)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(202, -102, -370), Point3(212, -106, -376), Point3(209, -104, -373)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(188, -96, -372), Point3(202, -102, -370), Point3(197, -99, -371)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(186, -108, -382), Point3(188, -96, -372), Point3(189, -102, -377)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(186, -108, -382), Point3(186, -96, -394), Point3(188, -102, -388)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(186, -96, -394), Point3(198, -102, -398), Point3(194, -99, -396)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(198, -102, -398), Point3(210, -104, -394), Point3(206, -103, -396)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(210, -104, -394), Point3(220, -92, -386), Point3(217, -98, -390)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(212, -106, -376), Point3(220, -92, -386), Point3(218, -99, -381)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-378, -30, -100), Point3(-344, -6, -132), Point3(-359, -18, -116)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-412, -16, -88), Point3(-378, -30, -100), Point3(-393, -23, -94)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-448, -6, -112), Point3(-412, -16, -88), Point3(-428, -11, -100)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-448, -6, -112), Point3(-440, -38, -164), Point3(-442, -22, -138)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-440, -38, -164), Point3(-428, -6, -212), Point3(-432, -22, -188)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-428, -6, -212), Point3(-388, -6, -216), Point3(-406, -6, -214)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-388, -6, -216), Point3(-364, -34, -180), Point3(-374, -20, -198)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-364, -34, -180), Point3(-344, -6, -132), Point3(-352, -20, -156)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-382, -52, -112), Point3(-358, -32, -136), Point3(-368, -42, -124)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-408, -44, -102), Point3(-382, -52, -112), Point3(-393, -48, -107)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-436, -32, -122), Point3(-408, -44, -102), Point3(-420, -38, -112)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-436, -32, -122), Point3(-430, -62, -160), Point3(-431, -47, -141)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-430, -62, -160), Point3(-420, -32, -196), Point3(-423, -47, -178)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-420, -32, -196), Point3(-390, -36, -200), Point3(-403, -34, -198)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-390, -36, -200), Point3(-372, -56, -172), Point3(-379, -46, -186)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-372, -56, -172), Point3(-358, -32, -136), Point3(-363, -44, -154)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-388, -78, -124), Point3(-372, -56, -140), Point3(-378, -67, -132)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-406, -72, -118), Point3(-388, -78, -124), Point3(-395, -75, -121)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-424, -58, -130), Point3(-406, -72, -118), Point3(-413, -65, -124)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-424, -58, -130), Point3(-420, -84, -156), Point3(-420, -71, -143)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-420, -84, -156), Point3(-414, -60, -182), Point3(-415, -72, -169)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-414, -60, -182), Point3(-394, -66, -184), Point3(-402, -63, -183)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-394, -66, -184), Point3(-382, -82, -166), Point3(-386, -74, -175)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-382, -82, -166), Point3(-372, -56, -140), Point3(-375, -69, -153)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-394, -104, -136), Point3(-386, -94, -146), Point3(-388, -99, -141)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-404, -100, -134), Point3(-394, -104, -136), Point3(-397, -102, -135)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-412, -96, -140), Point3(-404, -100, -134), Point3(-406, -98, -137)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-412, -96, -140), Point3(-410, -108, -154), Point3(-409, -102, -147)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-410, -108, -154), Point3(-408, -96, -166), Point3(-407, -102, -160)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-408, -96, -166), Point3(-396, -96, -168), Point3(-400, -96, -167)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-396, -96, -168), Point3(-390, -104, -158), Point3(-391, -100, -163)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-390, -104, -158), Point3(-386, -94, -146), Point3(-386, -99, -152)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-392, -24, 130), Point3(-360, -4, 106), Point3(-374, -14, 118)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-430, -2, 140), Point3(-392, -24, 130), Point3(-409, -13, 135)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-444, -20, 86), Point3(-430, -2, 140), Point3(-435, -11, 113)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-444, -20, 86), Point3(-442, -10, 36), Point3(-441, -15, 61)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-442, -10, 36), Point3(-416, -2, -6), Point3(-427, -6, 15)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-416, -2, -6), Point3(-382, -28, 18), Point3(-397, -15, 6)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-382, -28, 18), Point3(-352, -2, 50), Point3(-365, -15, 34)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-360, -4, 106), Point3(-352, -2, 50), Point3(-354, -3, 78)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-394, -44, 116), Point3(-370, -28, 98), Point3(-380, -36, 107)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-422, -24, 124), Point3(-394, -44, 116), Point3(-406, -34, 120)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-434, -40, 82), Point3(-422, -24, 124), Point3(-426, -32, 103)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-434, -40, 82), Point3(-432, -34, 44), Point3(-431, -37, 63)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-432, -34, 44), Point3(-412, -24, 12), Point3(-420, -29, 28)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-412, -24, 12), Point3(-386, -48, 32), Point3(-397, -36, 22)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-386, -48, 32), Point3(-364, -24, 54), Point3(-373, -36, 43)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-370, -28, 98), Point3(-364, -24, 54), Point3(-365, -26, 76)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-396, -66, 100), Point3(-380, -54, 88), Point3(-386, -60, 94)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-416, -44, 106), Point3(-396, -66, 100), Point3(-404, -55, 103)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-424, -62, 78), Point3(-416, -44, 106), Point3(-418, -53, 92)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-424, -62, 78), Point3(-422, -58, 52), Point3(-421, -60, 65)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-422, -58, 52), Point3(-410, -44, 30), Point3(-414, -51, 41)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-410, -44, 30), Point3(-392, -68, 44), Point3(-399, -56, 37)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-392, -68, 44), Point3(-376, -48, 60), Point3(-382, -58, 52)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-380, -54, 88), Point3(-376, -48, 60), Point3(-376, -51, 74)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-400, -86, 86), Point3(-390, -78, 80), Point3(-393, -82, 83)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-410, -74, 88), Point3(-400, -86, 86), Point3(-403, -80, 87)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-414, -84, 74), Point3(-410, -74, 88), Point3(-410, -79, 81)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-414, -84, 74), Point3(-412, -82, 60), Point3(-411, -83, 67)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-412, -82, 60), Point3(-406, -76, 50), Point3(-407, -79, 55)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-406, -76, 50), Point3(-396, -86, 56), Point3(-399, -81, 53)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-396, -86, 56), Point3(-388, -76, 64), Point3(-390, -81, 60)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-390, -78, 80), Point3(-388, -76, 64), Point3(-387, -77, 72)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(434, -2, -42), Point3(456, -2, -84), Point3(447, -2, -63)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(398, -24, -38), Point3(434, -2, -42), Point3(418, -13, -40)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(358, -2, -46), Point3(398, -24, -38), Point3(380, -13, -42)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(358, -20, -96), Point3(358, -2, -46), Point3(360, -11, -71)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(358, -20, -96), Point3(372, -8, -136), Point3(367, -14, -116)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(372, -8, -136), Point3(408, -2, -158), Point3(392, -5, -147)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(408, -2, -158), Point3(434, -28, -122), Point3(423, -15, -140)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(434, -28, -122), Point3(456, -2, -84), Point3(447, -15, -103)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(426, -28, -54), Point3(442, -22, -84), Point3(436, -25, -69)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(398, -42, -50), Point3(426, -28, -54), Point3(414, -35, -52)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(368, -22, -56), Point3(398, -42, -50), Point3(385, -32, -53)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(368, -38, -94), Point3(368, -22, -56), Point3(370, -30, -75)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(368, -38, -94), Point3(380, -32, -124), Point3(376, -35, -109)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(380, -32, -124), Point3(406, -22, -142), Point3(395, -27, -133)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(406, -22, -142), Point3(426, -46, -114), Point3(418, -34, -128)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(426, -46, -114), Point3(442, -22, -84), Point3(436, -34, -99)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(418, -52, -66), Point3(430, -44, -86), Point3(426, -48, -76)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(400, -64, -64), Point3(418, -52, -66), Point3(411, -58, -65)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(380, -42, -68), Point3(400, -64, -64), Point3(392, -53, -66)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(380, -60, -92), Point3(380, -42, -68), Point3(382, -51, -80)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(380, -60, -92), Point3(386, -52, -114), Point3(385, -56, -103)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(386, -52, -114), Point3(404, -44, -124), Point3(397, -48, -119)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(404, -44, -124), Point3(418, -64, -106), Point3(413, -54, -115)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(418, -64, -106), Point3(430, -44, -86), Point3(426, -54, -96)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(410, -76, -78), Point3(416, -72, -88), Point3(415, -74, -83)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(400, -80, -76), Point3(410, -76, -78), Point3(407, -78, -77)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(390, -68, -78), Point3(400, -80, -76), Point3(397, -74, -77)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(390, -80, -92), Point3(390, -68, -78), Point3(392, -74, -85)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(390, -80, -92), Point3(394, -78, -102), Point3(394, -79, -97)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(394, -78, -102), Point3(404, -72, -108), Point3(401, -75, -105)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(404, -72, -108), Point3(410, -84, -98), Point3(409, -78, -103)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(410, -84, -98), Point3(416, -72, -88), Point3(415, -78, -93)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(408, -8, 184), Point3(436, -10, 160), Point3(424, -9, 172)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(368, 2, 182), Point3(408, -8, 184), Point3(390, -3, 183)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(360, -18, 138), Point3(368, 2, 182), Point3(366, -8, 160)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(358, 2, 94), Point3(360, -18, 138), Point3(361, -8, 116)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(358, 2, 94), Point3(392, 2, 72), Point3(377, 2, 83)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(392, 2, 72), Point3(424, -16, 90), Point3(410, -7, 81)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(424, -16, 90), Point3(454, 2, 120), Point3(441, -7, 105)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(436, -10, 160), Point3(454, 2, 120), Point3(447, -4, 140)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(406, -24, 172), Point3(426, -28, 154), Point3(418, -26, 163)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(376, -16, 170), Point3(406, -24, 172), Point3(393, -20, 171)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(370, -34, 136), Point3(376, -16, 170), Point3(375, -25, 153)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(368, -16, 102), Point3(370, -34, 136), Point3(371, -25, 119)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(368, -16, 102), Point3(394, -18, 86), Point3(383, -17, 94)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(394, -18, 86), Point3(418, -32, 100), Point3(408, -25, 93)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(418, -32, 100), Point3(442, -16, 122), Point3(432, -24, 111)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(426, -28, 154), Point3(442, -16, 122), Point3(436, -22, 138)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(404, -42, 158), Point3(418, -44, 146), Point3(413, -43, 152)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(384, -32, 156), Point3(404, -42, 158), Point3(396, -37, 157)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(380, -48, 134), Point3(384, -32, 156), Point3(384, -40, 145)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(378, -34, 112), Point3(380, -48, 134), Point3(381, -41, 123)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(378, -34, 112), Point3(396, -38, 100), Point3(389, -36, 106)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(396, -38, 100), Point3(412, -48, 110), Point3(406, -43, 105)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(412, -48, 110), Point3(428, -32, 124), Point3(422, -40, 117)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(418, -44, 146), Point3(428, -32, 124), Point3(425, -38, 135)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(402, -60, 144), Point3(410, -60, 138), Point3(408, -60, 141)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(392, -56, 144), Point3(402, -60, 144), Point3(399, -58, 144)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(390, -64, 132), Point3(392, -56, 144), Point3(393, -60, 138)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(388, -56, 120), Point3(390, -64, 132), Point3(391, -60, 126)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(388, -56, 120), Point3(398, -56, 114), Point3(395, -56, 117)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(398, -56, 114), Point3(406, -64, 120), Point3(404, -60, 117)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(406, -64, 120), Point3(414, -56, 128), Point3(412, -60, 124)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(410, -60, 138), Point3(414, -56, 128), Point3(414, -58, 133)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-370, -20, -352), Point3(-338, 0, -372), Point3(-352, -10, -362)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-402, 0, -342), Point3(-370, -20, -352), Point3(-384, -10, -347)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-432, 0, -366), Point3(-402, 0, -342), Point3(-415, 0, -354)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-432, 0, -366), Point3(-424, -26, -400), Point3(-426, -13, -383)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-424, -26, -400), Point3(-412, 0, -434), Point3(-416, -13, -417)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-412, 0, -434), Point3(-374, -10, -430), Point3(-391, -5, -432)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-374, -10, -430), Point3(-350, -14, -408), Point3(-360, -12, -419)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-350, -14, -408), Point3(-338, 0, -372), Point3(-342, -7, -390)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-374, -40, -362), Point3(-350, -20, -376), Point3(-360, -30, -369)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-400, -22, -354), Point3(-374, -40, -362), Point3(-385, -31, -358)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-422, -20, -372), Point3(-400, -22, -354), Point3(-409, -21, -363)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-422, -20, -372), Point3(-416, -40, -398), Point3(-417, -30, -385)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-416, -40, -398), Point3(-406, -20, -424), Point3(-409, -30, -411)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-406, -20, -424), Point3(-378, -30, -420), Point3(-390, -25, -422)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-378, -30, -420), Point3(-360, -36, -402), Point3(-367, -33, -411)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-360, -36, -402), Point3(-350, -20, -376), Point3(-353, -28, -389)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-378, -56, -370), Point3(-362, -40, -380), Point3(-368, -48, -375)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-396, -44, -364), Point3(-378, -56, -370), Point3(-385, -50, -367)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-410, -44, -376), Point3(-396, -44, -364), Point3(-401, -44, -370)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-410, -44, -376), Point3(-406, -60, -394), Point3(-406, -52, -385)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-406, -60, -394), Point3(-400, -40, -412), Point3(-401, -50, -403)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-400, -40, -412), Point3(-382, -52, -410), Point3(-389, -46, -411)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-382, -52, -410), Point3(-368, -52, -398), Point3(-373, -52, -404)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-368, -52, -398), Point3(-362, -40, -380), Point3(-363, -46, -389)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-384, -76, -378), Point3(-374, -64, -384), Point3(-377, -70, -381)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-392, -70, -376), Point3(-384, -76, -378), Point3(-386, -73, -377)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-400, -68, -382), Point3(-392, -70, -376), Point3(-394, -69, -379)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-400, -68, -382), Point3(-398, -76, -392), Point3(-397, -72, -387)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-398, -76, -392), Point3(-394, -68, -400), Point3(-394, -72, -396)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-394, -68, -400), Point3(-384, -72, -400), Point3(-387, -70, -400)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-384, -72, -400), Point3(-378, -74, -394), Point3(-379, -73, -397)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-378, -74, -394), Point3(-374, -64, -384), Point3(-374, -69, -389)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-66, 0, 432), Point3(-16, 8, 416), Point3(-39, 4, 424)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-120, 8, 444), Point3(-66, 0, 432), Point3(-91, 4, 438)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-156, 8, 414), Point3(-120, 8, 444), Point3(-136, 8, 429)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-156, 8, 414), Point3(-148, 0, 380), Point3(-150, 4, 397)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-148, 0, 380), Point3(-122, 8, 346), Point3(-133, 4, 363)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-122, 8, 346), Point3(-66, 2, 356), Point3(-92, 5, 351)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-66, 2, 356), Point3(-26, 8, 378), Point3(-44, 5, 367)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-26, 8, 378), Point3(-16, 8, 416), Point3(-19, 8, 397)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-72, -8, 424), Point3(-34, 2, 412), Point3(-51, -3, 418)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-112, 2, 432), Point3(-72, -8, 424), Point3(-90, -3, 428)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-140, 0, 410), Point3(-112, 2, 432), Point3(-124, 1, 421)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-140, 0, 410), Point3(-134, -6, 384), Point3(-135, -3, 397)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-134, -6, 384), Point3(-114, 2, 358), Point3(-122, -2, 371)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-114, 2, 358), Point3(-72, -6, 366), Point3(-91, -2, 362)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-72, -6, 366), Point3(-42, -2, 382), Point3(-55, -4, 374)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-42, -2, 382), Point3(-34, 2, 412), Point3(-36, 0, 397)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-78, -16, 414), Point3(-52, -8, 406), Point3(-63, -12, 410)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-104, -8, 420), Point3(-78, -16, 414), Point3(-89, -12, 417)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-124, -10, 406), Point3(-104, -8, 420), Point3(-112, -9, 413)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-124, -10, 406), Point3(-120, -14, 388), Point3(-120, -12, 397)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-120, -14, 388), Point3(-106, -6, 370), Point3(-111, -10, 379)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-106, -6, 370), Point3(-78, -14, 376), Point3(-90, -10, 373)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-78, -14, 376), Point3(-58, -12, 386), Point3(-66, -13, 381)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-58, -12, 386), Point3(-52, -8, 406), Point3(-53, -10, 396)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-84, -22, 406), Point3(-70, -18, 402), Point3(-75, -20, 404)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-98, -18, 410), Point3(-84, -22, 406), Point3(-89, -20, 408)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-108, -20, 402), Point3(-98, -18, 410), Point3(-101, -19, 406)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-108, -20, 402), Point3(-106, -20, 392), Point3(-105, -20, 397)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-106, -20, 392), Point3(-98, -16, 382), Point3(-100, -18, 387)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-98, -16, 382), Point3(-84, -22, 386), Point3(-89, -19, 384)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-84, -22, 386), Point3(-72, -20, 392), Point3(-76, -21, 389)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-72, -20, 392), Point3(-70, -18, 402), Point3(-69, -19, 397)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(146, 10, 450), Point3(186, 2, 426), Point3(168, 6, 438)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(102, 8, 428), Point3(146, 10, 450), Point3(126, 9, 439)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(90, 4, 396), Point3(102, 8, 428), Point3(98, 6, 412)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(90, 4, 396), Point3(100, 10, 358), Point3(97, 7, 377)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(100, 10, 358), Point3(154, 4, 358), Point3(129, 7, 358)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(154, 4, 358), Point3(200, 10, 366), Point3(179, 7, 362)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(200, 10, 366), Point3(222, 10, 400), Point3(213, 10, 383)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(186, 2, 426), Point3(222, 10, 400), Point3(206, 6, 413)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(146, 4, 438), Point3(178, -4, 420), Point3(164, 0, 429)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(114, 0, 420), Point3(146, 4, 438), Point3(132, 2, 429)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(104, 0, 396), Point3(114, 0, 420), Point3(111, 0, 408)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(104, 0, 396), Point3(112, 4, 368), Point3(110, 2, 382)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(112, 4, 368), Point3(152, -4, 368), Point3(134, 0, 368)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(152, -4, 368), Point3(188, 4, 374), Point3(172, 0, 371)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(188, 4, 374), Point3(204, 4, 400), Point3(198, 4, 387)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(178, -4, 420), Point3(204, 4, 400), Point3(193, 0, 410)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(148, -4, 424), Point3(168, -10, 412), Point3(160, -7, 418)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(126, -6, 414), Point3(148, -4, 424), Point3(139, -5, 419)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(120, -8, 396), Point3(126, -6, 414), Point3(125, -7, 405)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(120, -8, 396), Point3(124, -2, 378), Point3(124, -5, 387)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(124, -2, 378), Point3(152, -8, 378), Point3(140, -5, 378)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(152, -8, 378), Point3(176, -4, 382), Point3(166, -6, 380)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(176, -4, 382), Point3(186, -4, 400), Point3(183, -4, 391)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(168, -10, 412), Point3(186, -4, 400), Point3(179, -7, 406)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(148, -12, 412), Point3(160, -16, 406), Point3(156, -14, 409)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(138, -14, 406), Point3(148, -12, 412), Point3(145, -13, 409)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(134, -16, 398), Point3(138, -14, 406), Point3(138, -15, 402)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(134, -16, 398), Point3(136, -12, 388), Point3(137, -14, 393)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(136, -12, 388), Point3(150, -16, 388), Point3(145, -14, 388)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(150, -16, 388), Point3(164, -12, 390), Point3(159, -14, 389)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(164, -12, 390), Point3(170, -12, 398), Point3(169, -12, 394)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(160, -16, 406), Point3(170, -12, 398), Point3(167, -14, 402)), 168, 124, 72, 36), 0, 10, 2), // Contours
    Path(Paint(Triangle(Point3(-182, -84, -356), Point3(-180, -152, -386), Point3(-179, -118, -371)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-182, -84, -356), Point3(-152, -26, -338), Point3(-165, -55, -347)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-170, 8, -316), Point3(-152, -26, -338), Point3(-159, -9, -327)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-4, -88, -370), Point3(24, -190, -392), Point3(12, -139, -381)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-4, -88, -370), Point3(8, -24, -342), Point3(4, -56, -356)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-26, 16, -334), Point3(8, -24, -342), Point3(-7, -4, -338)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(168, -72, -374), Point3(200, -134, -384), Point3(186, -103, -379)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(164, -8, -342), Point3(168, -72, -374), Point3(168, -40, -358)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(134, 16, -346), Point3(164, -8, -342), Point3(151, 4, -344)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-400, -132, -150), Point3(-384, -66, -120), Point3(-390, -99, -135)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-384, -66, -120), Point3(-358, -8, -124), Point3(-369, -37, -122)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-358, -8, -124), Point3(-354, 16, -92), Point3(-354, 4, -108)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-402, -108, 70), Point3(-380, -52, 92), Point3(-389, -80, 81)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-380, -52, 92), Point3(-356, -2, 72), Point3(-366, -27, 82)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-356, -2, 72), Point3(-346, 16, 104), Point3(-349, 7, 88)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(376, -52, -98), Point3(402, -102, -90), Point3(391, -77, -94)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(358, -6, -72), Point3(376, -52, -98), Point3(369, -29, -85)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(340, 16, -94), Point3(358, -6, -72), Point3(351, 5, -83)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(388, -34, 102), Point3(400, -80, 130), Point3(396, -57, 116)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(360, -4, 104), Point3(388, -34, 102), Point3(376, -19, 103)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(360, -4, 104), Point3(360, 16, 74), Point3(362, 6, 89)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-388, -96, -388), Point3(-384, -48, -362), Point3(-384, -72, -375)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-384, -48, -362), Point3(-360, -12, -354), Point3(-370, -30, -358)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-370, 12, -332), Point3(-360, -12, -354), Point3(-363, 0, -343)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-90, -30, 396), Point3(-58, -10, 380), Point3(-72, -20, 388)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-66, 4, 354), Point3(-58, -10, 380), Point3(-60, -3, 367)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-66, 4, 354), Point3(-30, 16, 350), Point3(-46, 10, 352)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(150, -22, 398), Point3(160, -6, 374), Point3(157, -14, 386)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(132, 8, 356), Point3(160, -6, 374), Point3(148, 1, 365)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(132, 8, 356), Point3(156, 16, 340), Point3(146, 12, 348)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-402, -108, 70), Point3(-402, -56, 34), Point3(-400, -82, 52)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-402, -56, 34), Point3(-402, 0, -4), Point3(-400, -28, 15)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-402, 0, -4), Point3(-400, 16, -40), Point3(-399, 8, -22)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-400, -4, -76), Point3(-400, 16, -40), Point3(-398, 6, -58)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-400, -68, -114), Point3(-400, -4, -76), Point3(-398, -36, -95)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-400, -132, -150), Point3(-400, -68, -114), Point3(-398, -100, -132)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-400, -132, -150), Point3(-398, -54, -190), Point3(-397, -93, -170)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-398, -54, -190), Point3(-396, 16, -230), Point3(-395, -19, -210)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-396, 16, -230), Point3(-394, 16, -268), Point3(-393, 16, -249)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-394, 16, -268), Point3(-392, 16, -308), Point3(-391, 16, -288)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-392, 16, -308), Point3(-390, -20, -348), Point3(-389, -2, -328)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-390, -20, -348), Point3(-388, -96, -388), Point3(-387, -58, -368)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-388, -96, -388), Point3(-354, -24, -388), Point3(-369, -60, -388)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-354, -24, -388), Point3(-318, 16, -388), Point3(-334, -4, -388)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Box(Point3(-301, 16, -388), Point3(34, 0, 0)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-284, 16, -388), Point3(-250, -10, -386), Point3(-265, 3, -387)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-250, -10, -386), Point3(-214, -84, -386), Point3(-230, -47, -386)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-214, -84, -386), Point3(-180, -152, -386), Point3(-195, -118, -386)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-180, -152, -386), Point3(-146, -80, -388), Point3(-161, -116, -387)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-146, -80, -388), Point3(-112, -6, -388), Point3(-127, -43, -388)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-112, -6, -388), Point3(-78, 16, -388), Point3(-93, 5, -388)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-78, 16, -388), Point3(-44, -40, -390), Point3(-59, -12, -389)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-44, -40, -390), Point3(-10, -116, -392), Point3(-25, -78, -391)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-10, -116, -392), Point3(24, -190, -392), Point3(9, -153, -392)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(24, -190, -392), Point3(54, -112, -390), Point3(41, -151, -391)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(54, -112, -390), Point3(82, -40, -390), Point3(70, -76, -390)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(82, -40, -390), Point3(112, 16, -388), Point3(99, -12, -389)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(112, 16, -388), Point3(142, -28, -386), Point3(129, -6, -387)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(142, -28, -386), Point3(170, -78, -386), Point3(158, -53, -386)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(170, -78, -386), Point3(200, -134, -384), Point3(187, -106, -385)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(200, -134, -384), Point3(234, -16, -336), Point3(219, -75, -360)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(234, -16, -336), Point3(334, 16, -188), Point3(286, 0, -262)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(334, 16, -188), Point3(368, 0, -140), Point3(353, 8, -164)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(368, 0, -140), Point3(402, -102, -90), Point3(387, -51, -115)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(402, -102, -90), Point3(402, -48, -54), Point3(404, -75, -72)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(402, -48, -54), Point3(402, 8, -16), Point3(404, -20, -35)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(400, 16, 20), Point3(402, 8, -16), Point3(403, 12, 2)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Box(Point3(400, 16, 38), Point3(0, 0, 36)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(400, -32, 94), Point3(400, 16, 56), Point3(402, -8, 75)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(400, -80, 130), Point3(400, -32, 94), Point3(402, -56, 112)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-90, -30, 396), Point3(-50, -8, 396), Point3(-68, -19, 396)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-50, -8, 396), Point3(-10, 16, 396), Point3(-28, 4, 396)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Box(Point3(10, 16, 396), Point3(40, 0, 0)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(30, 16, 396), Point3(70, 14, 398), Point3(52, 15, 397)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(70, 14, 398), Point3(110, -4, 398), Point3(92, 5, 398)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(110, -4, 398), Point3(150, -22, 398), Point3(132, -13, 398)), 112, 86, 48, 18), 0, 12, 1), // Crests
    Path(Paint(Triangle(Point3(-318, 16, -214), Point3(-308, 16, -250), Point3(-311, 16, -232)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-322, 16, -178), Point3(-318, 16, -214), Point3(-318, 16, -196)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-322, 16, -178), Point3(-316, 16, -142), Point3(-317, 16, -160)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-316, 16, -142), Point3(-304, 16, -106), Point3(-308, 16, -124)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-304, 16, -106), Point3(-296, 16, -70), Point3(-298, 16, -88)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Box(Point3(-296, 16, -52), Point3(0, 0, 36)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-304, 16, 2), Point3(-296, 16, -34), Point3(-298, 16, -16)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-314, 16, 38), Point3(-304, 16, 2), Point3(-307, 16, 20)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-322, 16, 74), Point3(-314, 16, 38), Point3(-316, 16, 56)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-322, 16, 74), Point3(-320, 16, 110), Point3(-319, 16, 92)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-320, 16, 110), Point3(-310, 16, 146), Point3(-313, 16, 128)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-310, 16, 146), Point3(-298, 16, 182), Point3(-302, 16, 164)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-298, 16, 182), Point3(-294, 16, 218), Point3(-294, 16, 200)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(308, 16, -250), Point3(318, 16, -214), Point3(315, 16, -232)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(318, 16, -214), Point3(322, 16, -178), Point3(322, 16, -196)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(316, 16, -142), Point3(322, 16, -178), Point3(321, 16, -160)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(304, 16, -106), Point3(316, 16, -142), Point3(312, 16, -124)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(296, 16, -70), Point3(304, 16, -106), Point3(302, 16, -88)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Box(Point3(296, 16, -52), Point3(0, 0, 36)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(296, 16, -34), Point3(304, 16, 2), Point3(302, 16, -16)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(304, 16, 2), Point3(314, 16, 38), Point3(311, 16, 20)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(314, 16, 38), Point3(322, 16, 74), Point3(320, 16, 56)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(320, 16, 110), Point3(322, 16, 74), Point3(323, 16, 92)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(310, 16, 146), Point3(320, 16, 110), Point3(317, 16, 128)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(298, 16, 182), Point3(310, 16, 146), Point3(306, 16, 164)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(294, 16, 218), Point3(298, 16, 182), Point3(298, 16, 200)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-250, 16, -278), Point3(-210, 16, -286), Point3(-228, 16, -282)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-210, 16, -286), Point3(-170, 16, -290), Point3(-188, 16, -288)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-170, 16, -290), Point3(-130, 16, -286), Point3(-148, 16, -288)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-130, 16, -286), Point3(-90, 16, -278), Point3(-108, 16, -282)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-90, 16, -278), Point3(-50, 16, -268), Point3(-68, 16, -273)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-50, 16, -268), Point3(-10, 16, -266), Point3(-28, 16, -267)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-10, 16, -266), Point3(30, 16, -270), Point3(12, 16, -268)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(30, 16, -270), Point3(70, 16, -280), Point3(52, 16, -275)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(70, 16, -280), Point3(110, 16, -288), Point3(92, 16, -284)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(110, 16, -288), Point3(150, 16, -290), Point3(132, 16, -289)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(150, 16, -290), Point3(190, 16, -286), Point3(172, 16, -288)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(190, 16, -286), Point3(230, 16, -276), Point3(212, 16, -281)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-250, 16, 278), Point3(-210, 16, 286), Point3(-228, 16, 282)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-210, 16, 286), Point3(-170, 16, 290), Point3(-188, 16, 288)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-170, 16, 290), Point3(-130, 16, 286), Point3(-148, 16, 288)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-130, 16, 286), Point3(-90, 16, 278), Point3(-108, 16, 282)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-90, 16, 278), Point3(-50, 16, 268), Point3(-68, 16, 273)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-50, 16, 268), Point3(-10, 16, 266), Point3(-28, 16, 267)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-10, 16, 266), Point3(30, 16, 270), Point3(12, 16, 268)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(30, 16, 270), Point3(70, 16, 280), Point3(52, 16, 275)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(70, 16, 280), Point3(110, 16, 288), Point3(92, 16, 284)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(110, 16, 288), Point3(150, 16, 290), Point3(132, 16, 289)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(150, 16, 290), Point3(190, 16, 286), Point3(172, 16, 288)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(190, 16, 286), Point3(230, 16, 276), Point3(212, 16, 281)), 104, 128, 56, 16), 0, 6, 2), // Banks
    Path(Paint(Triangle(Point3(-310, 16, 112), Point3(-220, 16, 126), Point3(-263, 16, 119)), 168, 124, 72, 36), 2, 8, 2), // Rills
    Path(Paint(Triangle(Point3(-220, 16, 126), Point3(-120, 16, 138), Point3(-168, 16, 132)), 168, 124, 72, 36), 2, 8, 2), // Rills
    Path(Paint(Triangle(Point3(-120, 16, 138), Point3(-30, 16, 148), Point3(-73, 16, 143)), 168, 124, 72, 36), 2, 8, 2), // Rills
    Path(Paint(Triangle(Point3(-70, 16, -220), Point3(-20, 16, -286), Point3(-43, 16, -253)), 168, 124, 72, 36), 2, 8, 2), // Rills
    Path(Paint(Triangle(Point3(-110, 16, -160), Point3(-70, 16, -220), Point3(-88, 16, -190)), 168, 124, 72, 36), 2, 8, 2), // Rills
    Path(Paint(Triangle(Point3(-140, 16, -118), Point3(-110, 16, -160), Point3(-123, 16, -139)), 168, 124, 72, 36), 2, 8, 2), // Rills
    Path(Paint(Triangle(Point3(-122, 16, 154), Point3(-118, 8, 158), Point3(-118, 12, 156)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-122, 4, 150), Point3(-118, 16, 154), Point3(-118, 10, 152)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-114, 16, 154), Point3(-110, 8, 158), Point3(-110, 12, 156)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(32, 16, 128), Point3(36, 8, 132), Point3(36, 12, 130)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(32, 4, 124), Point3(36, 16, 128), Point3(36, 10, 126)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(40, 16, 128), Point3(44, 8, 132), Point3(44, 12, 130)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(74, 16, 48), Point3(78, 8, 52), Point3(78, 12, 50)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(74, 4, 44), Point3(78, 16, 48), Point3(78, 10, 46)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(82, 16, 48), Point3(86, 8, 52), Point3(86, 12, 50)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-172, 16, 112), Point3(-168, 8, 116), Point3(-168, 12, 114)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-172, 4, 108), Point3(-168, 16, 112), Point3(-168, 10, 110)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-164, 16, 112), Point3(-160, 8, 116), Point3(-160, 12, 114)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(232, 16, 168), Point3(236, 8, 172), Point3(236, 12, 170)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(232, 4, 164), Point3(236, 16, 168), Point3(236, 10, 166)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(240, 16, 168), Point3(244, 8, 172), Point3(244, 12, 170)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-266, 16, -210), Point3(-262, 8, -206), Point3(-262, 12, -208)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-266, 4, -214), Point3(-262, 16, -210), Point3(-262, 10, -212)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-258, 16, -210), Point3(-254, 8, -206), Point3(-254, 12, -208)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(92, 16, 248), Point3(96, 8, 252), Point3(96, 12, 250)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(92, 4, 244), Point3(96, 16, 248), Point3(96, 10, 246)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(100, 16, 248), Point3(104, 8, 252), Point3(104, 12, 250)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(308, 16, -16), Point3(312, 8, -12), Point3(312, 12, -14)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(308, 4, -20), Point3(312, 16, -16), Point3(312, 10, -18)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(316, 16, -16), Point3(320, 8, -12), Point3(320, 12, -14)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-312, 16, 36), Point3(-308, 8, 40), Point3(-308, 12, 38)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-312, 4, 32), Point3(-308, 16, 36), Point3(-308, 10, 34)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(-304, 16, 36), Point3(-300, 8, 40), Point3(-300, 12, 38)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(20, 16, -262), Point3(24, 8, -258), Point3(24, 12, -260)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(20, 4, -266), Point3(24, 16, -262), Point3(24, 10, -264)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(28, 16, -262), Point3(32, 8, -258), Point3(32, 12, -260)), 48, 118, 62, 30), 2, 10, 1), // Tufts
    Path(Paint(Triangle(Point3(104, 14, -76), Point3(146, 14, -124), Point3(127, 14, -100)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(68, 14, -18), Point3(104, 14, -76), Point3(88, 14, -47)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(48, 14, 34), Point3(68, 14, -18), Point3(60, 14, 8)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(24, 14, 84), Point3(48, 14, 34), Point3(38, 14, 59)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(12, 14, 138), Point3(24, 14, 84), Point3(20, 14, 111)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(112, 14, -68), Point3(154, 14, -116), Point3(135, 14, -92)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(76, 14, -14), Point3(112, 14, -68), Point3(96, 14, -41)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(56, 14, 38), Point3(76, 14, -14), Point3(68, 14, 12)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(32, 14, 88), Point3(56, 14, 38), Point3(46, 14, 63)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(20, 14, 142), Point3(32, 14, 88), Point3(28, 14, 115)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(146, 14, -124), Point3(154, 14, -116), Point3(152, 14, -120)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(68, 14, -18), Point3(76, 14, -14), Point3(74, 14, -16)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(24, 14, 84), Point3(32, 14, 88), Point3(30, 14, 86)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(12, 14, 212), Point3(32, 14, 252), Point3(24, 14, 232)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(32, 14, 252), Point3(66, 14, 290), Point3(51, 14, 271)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(20, 14, 208), Point3(40, 14, 248), Point3(32, 14, 228)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(40, 14, 248), Point3(74, 14, 282), Point3(59, 14, 265)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(12, 14, 212), Point3(20, 14, 208), Point3(18, 14, 210)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(66, 14, 290), Point3(74, 14, 282), Point3(72, 14, 286)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(6, 14, 44), Point3(50, 14, 32), Point3(30, 14, 38)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-72, 14, 58), Point3(6, 14, 44), Point3(-31, 14, 51)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-152, 14, 80), Point3(-72, 14, 58), Point3(-110, 14, 69)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-198, 14, 94), Point3(-152, 14, 80), Point3(-173, 14, 87)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(10, 14, 52), Point3(54, 14, 40), Point3(34, 14, 46)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-68, 14, 66), Point3(10, 14, 52), Point3(-27, 14, 59)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-148, 14, 88), Point3(-68, 14, 66), Point3(-106, 14, 77)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-194, 14, 102), Point3(-148, 14, 88), Point3(-169, 14, 95)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(50, 14, 32), Point3(54, 14, 40), Point3(54, 14, 36)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-72, 14, 58), Point3(-68, 14, 66), Point3(-68, 14, 62)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-198, 14, 94), Point3(-194, 14, 102), Point3(-194, 14, 98)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(52, 14, 40), Point3(110, 14, 32), Point3(83, 14, 36)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(110, 14, 32), Point3(166, 14, 62), Point3(140, 14, 47)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(166, 14, 62), Point3(194, 14, 82), Point3(182, 14, 72)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(52, 14, 32), Point3(110, 14, 24), Point3(83, 14, 28)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(110, 14, 24), Point3(170, 14, 54), Point3(142, 14, 39)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(170, 14, 54), Point3(198, 14, 74), Point3(186, 14, 64)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Box(Point3(52, 14, 36), Point3(0, 0, 8)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(166, 14, 62), Point3(170, 14, 54), Point3(170, 14, 58)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(28, 14, 90), Point3(90, 14, 100), Point3(61, 14, 95)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(90, 14, 100), Point3(150, 14, 104), Point3(122, 14, 102)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(150, 14, 104), Point3(196, 14, 122), Point3(175, 14, 113)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(28, 14, 82), Point3(90, 14, 92), Point3(61, 14, 87)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(90, 14, 92), Point3(150, 14, 96), Point3(122, 14, 94)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(150, 14, 96), Point3(200, 14, 114), Point3(177, 14, 105)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Box(Point3(28, 14, 86), Point3(0, 0, 8)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Box(Point3(150, 14, 100), Point3(0, 0, 8)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(36, 14, -88), Point3(108, 14, -76), Point3(74, 14, -82)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-40, 14, -100), Point3(36, 14, -88), Point3(0, 14, -94)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-130, 14, -96), Point3(-40, 14, -100), Point3(-83, 14, -98)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-176, 14, -100), Point3(-130, 14, -96), Point3(-151, 14, -98)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(36, 14, -80), Point3(108, 14, -68), Point3(74, 14, -74)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-40, 14, -92), Point3(36, 14, -80), Point3(0, 14, -86)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-130, 14, -88), Point3(-40, 14, -92), Point3(-83, 14, -90)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-176, 14, -92), Point3(-130, 14, -88), Point3(-151, 14, -90)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Box(Point3(108, 14, -72), Point3(0, 0, 8)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Box(Point3(-40, 14, -96), Point3(0, 0, 8)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Box(Point3(-176, 14, -96), Point3(0, 0, 8)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-258, 14, 44), Point3(-192, 14, 94), Point3(-223, 14, 69)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-316, 14, 12), Point3(-258, 14, 44), Point3(-285, 14, 28)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-356, 14, -24), Point3(-316, 14, 12), Point3(-334, 14, -6)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-388, 14, -52), Point3(-356, 14, -24), Point3(-370, 14, -38)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-262, 14, 52), Point3(-200, 14, 102), Point3(-229, 14, 77)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-320, 14, 20), Point3(-262, 14, 52), Point3(-289, 14, 36)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-364, 14, -16), Point3(-320, 14, 20), Point3(-340, 14, 2)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-396, 14, -44), Point3(-364, 14, -16), Point3(-378, 14, -30)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-200, 14, 102), Point3(-192, 14, 94), Point3(-194, 14, 98)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-320, 14, 20), Point3(-316, 14, 12), Point3(-316, 14, 16)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-396, 14, -44), Point3(-388, 14, -52), Point3(-390, 14, -48)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(74, 14, -162), Point3(112, 14, -74), Point3(95, 14, -118)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(40, 14, -242), Point3(74, 14, -162), Point3(59, 14, -202)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(24, 14, -310), Point3(40, 14, -242), Point3(34, 14, -276)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(20, -92, -360), Point3(24, 14, -310), Point3(24, -39, -335)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(66, 14, -158), Point3(104, 14, -70), Point3(87, 14, -114)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(32, 14, -238), Point3(66, 14, -158), Point3(51, 14, -198)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(16, 14, -310), Point3(32, 14, -238), Point3(26, 14, -274)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(12, -84, -360), Point3(16, 14, -310), Point3(16, -35, -335)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(104, 14, -70), Point3(112, 14, -74), Point3(110, 14, -72)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(32, 14, -238), Point3(40, 14, -242), Point3(38, 14, -240)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(12, -84, -360), Point3(20, -92, -360), Point3(18, -88, -360)), 186, 142, 78, 22), 4, 14, 2), // Trails
    Path(Paint(Triangle(Point3(-376, -8, -210), Point3(-344, -6, -203), Point3(-355, -8, -190)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-376, -8, -210), Point3(-355, -8, -190), Point3(-368, -6, -195)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-376, -8, -210), Point3(-344, -6, -203), Point3(-358, -20, -199)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-344, -6, -203), Point3(-355, -8, -190), Point3(-358, -20, -199)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-355, -8, -190), Point3(-368, -6, -195), Point3(-358, -20, -199)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-368, -6, -195), Point3(-376, -8, -210), Point3(-358, -20, -199)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(346, 13, -60), Point3(374, 15, -52), Point3(364, 13, -36)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(346, 13, -60), Point3(364, 13, -36), Point3(353, 15, -42)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(346, 13, -60), Point3(374, 15, -52), Point3(362, 3, -47)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(374, 15, -52), Point3(364, 13, -36), Point3(362, 3, -47)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(364, 13, -36), Point3(353, 15, -42), Point3(362, 3, -47)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(353, 15, -42), Point3(346, 13, -60), Point3(362, 3, -47)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(18, -94, -372), Point3(54, -92, -364), Point3(42, -94, -348)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(18, -94, -372), Point3(42, -94, -348), Point3(27, -92, -354)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(18, -94, -372), Point3(54, -92, -364), Point3(39, -108, -359)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(54, -92, -364), Point3(42, -94, -348), Point3(39, -108, -359)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(42, -94, -348), Point3(27, -92, -354), Point3(39, -108, -359)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(27, -92, -354), Point3(18, -94, -372), Point3(39, -108, -359)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-398, -64, 39), Point3(-374, -62, 45), Point3(-382, -64, 57)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-398, -64, 39), Point3(-382, -64, 57), Point3(-392, -62, 52)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-398, -64, 39), Point3(-374, -62, 45), Point3(-384, -74, 49)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-374, -62, 45), Point3(-382, -64, 57), Point3(-384, -74, 49)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-382, -64, 57), Point3(-392, -62, 52), Point3(-384, -74, 49)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-392, -62, 52), Point3(-398, -64, 39), Point3(-384, -74, 49)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(154, 3, 350), Point3(182, 5, 357), Point3(172, 3, 370)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(154, 3, 350), Point3(172, 3, 370), Point3(161, 5, 365)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(154, 3, 350), Point3(182, 5, 357), Point3(170, -5, 361)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(182, 5, 357), Point3(172, 3, 370), Point3(170, -5, 361)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(172, 3, 370), Point3(161, 5, 365), Point3(170, -5, 361)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(161, 5, 365), Point3(154, 3, 350), Point3(170, -5, 361)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-96, 42, 164), Point3(-64, 44, 172), Point3(-75, 42, 188)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-96, 42, 164), Point3(-75, 42, 188), Point3(-88, 44, 182)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-96, 42, 164), Point3(-64, 44, 172), Point3(-78, 20, 177)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-64, 44, 172), Point3(-75, 42, 188), Point3(-78, 20, 177)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-75, 42, 188), Point3(-88, 44, 182), Point3(-78, 20, 177)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-88, 44, 182), Point3(-96, 42, 164), Point3(-78, 20, 177)), 168, 160, 146, 20), 2, 12, 2), // Rocks
    Path(Paint(Triangle(Point3(-184, 16, -100), Point3(-184, 46, -100), Point3(-196, 46, -72)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-184, 16, -100), Point3(-196, 46, -72), Point3(-196, 16, -72)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-156, 46, -112), Point3(-184, 46, -100), Point3(-184, 16, -100)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-156, 46, -112), Point3(-184, 16, -100), Point3(-156, 16, -112)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-128, 46, -100), Point3(-156, 46, -112), Point3(-156, 16, -112)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-128, 46, -100), Point3(-156, 16, -112), Point3(-128, 16, -100)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-116, 46, -72), Point3(-128, 46, -100), Point3(-128, 16, -100)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-116, 46, -72), Point3(-128, 16, -100), Point3(-116, 16, -72)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-128, 46, -44), Point3(-116, 46, -72), Point3(-116, 16, -72)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-128, 46, -44), Point3(-116, 16, -72), Point3(-128, 16, -44)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-156, 16, -32), Point3(-156, 46, -32), Point3(-128, 46, -44)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-156, 16, -32), Point3(-128, 46, -44), Point3(-128, 16, -44)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-184, 16, -44), Point3(-184, 46, -44), Point3(-156, 46, -32)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-184, 16, -44), Point3(-156, 46, -32), Point3(-156, 16, -32)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-196, 16, -72), Point3(-196, 46, -72), Point3(-184, 46, -44)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Triangle(Point3(-196, 16, -72), Point3(-184, 46, -44), Point3(-184, 16, -44)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(0, 16, 200), Point3(660, 0, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(330, 16, 250), Point3(0, 0, 100)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(0, 16, 300), Point3(660, 0, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(-330, 16, 250), Point3(0, 0, 100)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(0, 16, -300), Point3(660, 0, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(330, 16, -74), Point3(0, 0, 452)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(0, 16, 152), Point3(660, 0, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(-330, 16, -74), Point3(0, 0, 452)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(0, 56, -300), Point3(660, 0, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(-330, 56, 0), Point3(0, 0, 600)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(0, 56, 300), Point3(660, 0, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(330, 56, 0), Point3(0, 0, 600)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(-330, 36, -300), Point3(0, 40, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(330, 36, -300), Point3(0, 40, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(-330, 36, 300), Point3(0, 40, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(330, 36, 300), Point3(0, 40, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(-330, 46, 176), Point3(0, 0, 48)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(-330, 31, 200), Point3(0, 30, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(-330, 31, 152), Point3(0, 30, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(330, 46, 176), Point3(0, 0, 48)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(330, 31, 152), Point3(0, 30, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(330, 31, 200), Point3(0, 30, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(0, 46, 200), Point3(660, 0, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
    Path(Paint(Box(Point3(0, 46, 152), Point3(660, 0, 0)), 118, 142, 64, 18), 0, 0, 2), // Meadow
  ]
}

fn water() -> List(Path) {
  [
    Path(Paint(Box(Point3(0, 34, 176), Point3(620, 2, 32)), 64, 156, 170, 64), 4, 14, 2), // River
    Path(Paint(Triangle(Point3(-156, 34, -72), Point3(-126, 34, -72), Point3(-135, 34, -51)), 64, 156, 170, 64), 6, 16, 2), // Pond
    Path(Paint(Triangle(Point3(-156, 34, -72), Point3(-135, 34, -51), Point3(-156, 34, -42)), 64, 156, 170, 64), 6, 16, 2), // Pond
    Path(Paint(Triangle(Point3(-156, 34, -72), Point3(-156, 34, -42), Point3(-177, 34, -51)), 64, 156, 170, 64), 6, 16, 2), // Pond
    Path(Paint(Triangle(Point3(-156, 34, -72), Point3(-177, 34, -51), Point3(-186, 34, -72)), 64, 156, 170, 64), 6, 16, 2), // Pond
    Path(Paint(Triangle(Point3(-156, 34, -72), Point3(-186, 34, -72), Point3(-177, 34, -93)), 64, 156, 170, 64), 6, 16, 2), // Pond
    Path(Paint(Triangle(Point3(-156, 34, -72), Point3(-177, 34, -93), Point3(-156, 34, -102)), 64, 156, 170, 64), 6, 16, 2), // Pond
    Path(Paint(Triangle(Point3(-156, 34, -72), Point3(-156, 34, -102), Point3(-135, 34, -93)), 64, 156, 170, 64), 6, 16, 2), // Pond
    Path(Paint(Triangle(Point3(-156, 34, -72), Point3(-135, 34, -93), Point3(-126, 34, -72)), 64, 156, 170, 64), 6, 16, 2), // Pond
  ]
}

fn wild(sprout: Int) -> List(Path) {
  list.flatten([
    [
      Path(Paint(Box(Point3(-96, -6, 140), Point3(8, 44, 8)), 102, 64, 32, 16), 8, 18, 2), // Trunk0
      Path(Paint(Box(Point3(-286, -2, -170), Point3(6, 36, 6)), 102, 64, 32, 16), 8, 18, 2), // Trunk1
      Path(Paint(Box(Point3(48, 0, 214), Point3(6, 32, 6)), 102, 64, 32, 16), 8, 18, 2), // Trunk2
      Path(Paint(Box(Point3(292, -4, -70), Point3(7, 40, 7)), 102, 64, 32, 16), 8, 18, 2), // Trunk3
      Path(Paint(Box(Point3(-48, 1, -250), Point3(6, 30, 6)), 102, 64, 32, 16), 8, 18, 2), // Trunk4
      Path(Paint(Box(Point3(168, 2, 96), Point3(6, 28, 6)), 102, 64, 32, 16), 8, 18, 2), // Trunk5
      Path(Paint(Box(Point3(-392, 3, -20), Point3(6, 26, 6)), 102, 64, 32, 16), 8, 18, 2), // Trunk6
      Path(Paint(Box(Point3(24, -159, -378), Point3(5, 22, 5)), 102, 64, 32, 16), 8, 18, 2), // Trunk7
      Path(Paint(Box(Point3(386, -3, 70), Point3(6, 24, 6)), 102, 64, 32, 16), 8, 18, 2), // Trunk8
    ],
    crown(-96, -28, 140, 34 + sprout * 12 / 100, 1, 1),
    crown(-286, -20, -170, 26 + sprout * 10 / 100, -1, 1),
    crown(48, -16, 214, 24 + sprout * 8 / 100, 1, -1),
    crown(292, -24, -70, 28 + sprout * 10 / 100, -1, -1),
    crown(-48, -14, -250, 22 + sprout * 8 / 100, 1, 1),
    crown(168, -12, 96, 20 + sprout * 8 / 100, 1, -1),
    crown(-392, -10, -20, 18 + sprout * 8 / 100, -1, 1),
    crown(24, -170, -378, 16 + sprout * 8 / 100, 1, -1),
    crown(386, -15, 70, 16 + sprout * 6 / 100, 1, 1),
    pinetree(-400, -160, -112, 96 + sprout * 20 / 100),
    pinetree(-48, -386, -27, 110 + sprout * 24 / 100),
    pinetree(392, -48, -34, 88 + sprout * 18 / 100),
    pinetree(-402, 96, -71, 76 + sprout * 16 / 100),
    pinetree(24, -360, -93, 84 + sprout * 18 / 100),
    shrub(-200, 16, 88, 12 + sprout * 6 / 100),
    shrub(150, 16, 78, 11 + sprout * 5 / 100),
    shrub(-48, 16, 8, 10 + sprout * 5 / 100),
    shrub(70, 16, -70, 13 + sprout * 6 / 100),
    shrub(250, 16, 70, 11 + sprout * 5 / 100),
    flower(-210, 86, 4 + sprout * 2 / 100, 232, 96, 112),
    flower(-196, 92, 4 + sprout * 2 / 100, 240, 198, 78),
    flower(164, 62, 4 + sprout * 2 / 100, 232, 96, 112),
    flower(176, 70, 4 + sprout * 2 / 100, 240, 198, 78),
    flower(96, 96, 4 + sprout * 2 / 100, 240, 198, 78),
    flower(118, 90, 4 + sprout * 2 / 100, 232, 96, 112),
    flower(-8, 48, 4 + sprout * 2 / 100, 232, 96, 112),
    flower(40, 24, 4 + sprout * 2 / 100, 240, 198, 78),
    column(92, 16, 86, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(104, 16, 86, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(116, 16, 86, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(128, 16, 86, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(92, 16, 98, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(104, 16, 98, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(116, 16, 98, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(128, 16, 98, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(92, 16, 110, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(104, 16, 110, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(116, 16, 110, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(128, 16, 110, 14 + sprout * 16 / 100, 5, 5, 208, 172, 64, 34, 10, 18),
    column(116, 16, 128, 12 + sprout * 12 / 100, 72, 8, 64, 112, 48, 20, 10, 18),
    column(-120, 16, 148, 16 + sprout * 18 / 100, 2, 2, 58, 124, 92, 24, 6, 16),
    column(-104, 34, 184, 12 + sprout * 14 / 100, 2, 2, 58, 124, 92, 24, 8, 16),
    column(-40, 16, 148, 16 + sprout * 18 / 100, 2, 2, 58, 124, 92, 24, 6, 16),
    column(-24, 34, 184, 12 + sprout * 14 / 100, 2, 2, 58, 124, 92, 24, 8, 16),
    column(40, 16, 148, 16 + sprout * 18 / 100, 2, 2, 58, 124, 92, 24, 6, 16),
    column(56, 34, 184, 12 + sprout * 14 / 100, 2, 2, 58, 124, 92, 24, 8, 16),
    column(100, 16, 148, 16 + sprout * 18 / 100, 2, 2, 58, 124, 92, 24, 6, 16),
    column(116, 34, 184, 12 + sprout * 14 / 100, 2, 2, 58, 124, 92, 24, 8, 16),
    column(180, 16, 148, 16 + sprout * 18 / 100, 2, 2, 58, 124, 92, 24, 6, 16),
    column(196, 34, 184, 12 + sprout * 14 / 100, 2, 2, 58, 124, 92, 24, 8, 16),
    column(250, 16, 148, 16 + sprout * 18 / 100, 2, 2, 58, 124, 92, 24, 6, 16),
    column(266, 34, 184, 12 + sprout * 14 / 100, 2, 2, 58, 124, 92, 24, 8, 16),
  ])
}

fn village() -> List(Path) {
  [
    Path(Paint(Box(Point3(-272, -32, 62), Point3(0, 0, 52)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-236, -32, 36), Point3(72, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-200, -32, 62), Point3(0, 0, 52)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-236, -32, 88), Point3(72, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-214, 16, 88), Point3(28, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-200, 16, 62), Point3(0, 0, 52)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-236, 16, 36), Point3(72, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-272, 16, 62), Point3(0, 0, 52)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-258, 16, 88), Point3(28, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-244, 16, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-236, 16, 80), Point3(16, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-228, 16, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-272, -8, 36), Point3(0, 48, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-200, -8, 36), Point3(0, 48, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-272, -8, 88), Point3(0, 48, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-264, -16, 88), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-200, -8, 88), Point3(0, 48, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-208, -16, 88), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-258, -10, 88), Point3(12, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-252, -16, 88), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-258, -22, 88), Point3(12, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-214, -22, 88), Point3(12, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-220, -16, 88), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-214, -10, 88), Point3(12, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-228, 2, 88), Point3(0, 28, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-236, -12, 88), Point3(16, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-244, 2, 88), Point3(0, 28, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-272, -16, 72), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-272, -16, 64), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-272, -10, 68), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-272, -22, 68), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-200, -10, 62), Point3(0, 0, 12)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-200, -16, 56), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-200, -16, 68), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-200, -22, 62), Point3(0, 0, 12)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-252, -22, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-258, -22, 80), Point3(12, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-264, -22, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-264, -10, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-258, -10, 80), Point3(12, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-252, -10, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-264, -16, 80), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-252, -16, 80), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-208, -22, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-214, -22, 80), Point3(12, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-220, -22, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-220, -10, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-214, -10, 80), Point3(12, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-208, -10, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-220, -16, 80), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-208, -16, 80), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-204, -22, 56), Point3(8, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-208, -22, 62), Point3(0, 0, 12)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-204, -22, 68), Point3(8, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-204, -10, 68), Point3(8, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-208, -10, 62), Point3(0, 0, 12)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-204, -10, 56), Point3(8, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-208, -16, 56), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-208, -16, 68), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-268, -22, 72), Point3(8, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-264, -22, 68), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-268, -22, 64), Point3(8, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-268, -10, 64), Point3(8, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-264, -10, 68), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-268, -10, 72), Point3(8, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-264, -16, 64), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-264, -16, 72), Point3(0, 12, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-228, -12, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-236, -12, 80), Point3(16, 0, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-244, -12, 84), Point3(0, 0, 8)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-244, 2, 80), Point3(0, 28, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Box(Point3(-228, 2, 80), Point3(0, 28, 0)), 176, 98, 46, 32), 14, 24, 2), // CottageWest
    Path(Paint(Triangle(Point3(-280, -56, 62), Point3(-192, -56, 62), Point3(-192, -32, 96)), 168, 124, 54, 24), 14, 24, 2), // CottageWestRoof
    Path(Paint(Triangle(Point3(-280, -56, 62), Point3(-192, -32, 96), Point3(-280, -32, 96)), 168, 124, 54, 24), 14, 24, 2), // CottageWestRoof
    Path(Paint(Triangle(Point3(-280, -56, 62), Point3(-280, -32, 28), Point3(-192, -56, 62)), 168, 124, 54, 24), 14, 24, 2), // CottageWestRoof
    Path(Paint(Triangle(Point3(-192, -56, 62), Point3(-280, -32, 28), Point3(-192, -32, 28)), 168, 124, 54, 24), 14, 24, 2), // CottageWestRoof
    Path(Paint(Triangle(Point3(-280, -56, 62), Point3(-280, -32, 96), Point3(-280, -32, 28)), 168, 124, 54, 24), 14, 24, 2), // CottageWestRoof
    Path(Paint(Triangle(Point3(-192, -56, 62), Point3(-192, -32, 28), Point3(-192, -32, 96)), 168, 124, 54, 24), 14, 24, 2), // CottageWestRoof
    Path(Paint(Box(Point3(-236, 3, 81), Point3(12, 24, 4)), 72, 36, 18, 14), 16, 24, 2), // CottageWestDoor
    Path(Paint(Box(Point3(-252, -54, 70), Point3(10, 44, 10)), 176, 98, 46, 32), 14, 24, 2), // CottageWestChimney
    Path(Paint(Box(Point3(156, -30, 36), Point3(0, 0, 48)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, -30, 12), Point3(64, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(220, -30, 36), Point3(0, 0, 48)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, -30, 60), Point3(64, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(204, 16, 60), Point3(32, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(220, 16, 36), Point3(0, 0, 48)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, 16, 12), Point3(64, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(156, 16, 36), Point3(0, 0, 48)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(164, 16, 60), Point3(16, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(172, 16, 56), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(180, 16, 52), Point3(16, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, 16, 56), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(182, -16, 12), Point3(0, 8, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(156, -7, 12), Point3(0, 46, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(220, -7, 12), Point3(0, 46, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(194, -16, 12), Point3(0, 8, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, -12, 12), Point3(12, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, -20, 12), Point3(12, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(220, -7, 60), Point3(0, 46, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(210, -16, 60), Point3(0, 12, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(172, 3, 60), Point3(0, 26, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(156, -7, 60), Point3(0, 46, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(204, -22, 60), Point3(12, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(198, -16, 60), Point3(0, 12, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(204, -10, 60), Point3(12, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, 3, 60), Point3(0, 26, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(180, -10, 60), Point3(16, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(220, -10, 30), Point3(0, 0, 12)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(220, -16, 24), Point3(0, 12, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(220, -16, 36), Point3(0, 12, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(220, -22, 30), Point3(0, 0, 12)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(210, -22, 56), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(204, -22, 52), Point3(12, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(198, -22, 56), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(198, -10, 56), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(204, -10, 52), Point3(12, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(210, -10, 56), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(198, -16, 52), Point3(0, 12, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(210, -16, 52), Point3(0, 12, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(216, -22, 24), Point3(8, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(212, -22, 30), Point3(0, 0, 12)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(216, -22, 36), Point3(8, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(216, -10, 36), Point3(8, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(212, -10, 30), Point3(0, 0, 12)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(216, -10, 24), Point3(8, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(212, -16, 24), Point3(0, 12, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(212, -16, 36), Point3(0, 12, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(182, -20, 16), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, -20, 20), Point3(12, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(194, -20, 16), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(194, -12, 16), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, -12, 20), Point3(12, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(182, -12, 16), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(182, -16, 20), Point3(0, 8, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(194, -16, 20), Point3(0, 8, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, -10, 56), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(180, -10, 52), Point3(16, 0, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(172, -10, 56), Point3(0, 0, 8)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(172, 3, 52), Point3(0, 26, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Box(Point3(188, 3, 52), Point3(0, 26, 0)), 214, 188, 154, 26), 16, 26, 2), // CottageEast
    Path(Paint(Triangle(Point3(148, -52, 36), Point3(228, -52, 36), Point3(228, -30, 69)), 156, 62, 40, 22), 16, 26, 2), // CottageEastRoof
    Path(Paint(Triangle(Point3(148, -52, 36), Point3(228, -30, 69), Point3(148, -30, 69)), 156, 62, 40, 22), 16, 26, 2), // CottageEastRoof
    Path(Paint(Triangle(Point3(148, -52, 36), Point3(148, -30, 3), Point3(228, -52, 36)), 156, 62, 40, 22), 16, 26, 2), // CottageEastRoof
    Path(Paint(Triangle(Point3(228, -52, 36), Point3(148, -30, 3), Point3(228, -30, 3)), 156, 62, 40, 22), 16, 26, 2), // CottageEastRoof
    Path(Paint(Triangle(Point3(148, -52, 36), Point3(148, -30, 69), Point3(148, -30, 3)), 156, 62, 40, 22), 16, 26, 2), // CottageEastRoof
    Path(Paint(Triangle(Point3(228, -52, 36), Point3(228, -30, 3), Point3(228, -30, 69)), 156, 62, 40, 22), 16, 26, 2), // CottageEastRoof
    Path(Paint(Box(Point3(180, 4, 54), Point3(10, 22, 4)), 72, 36, 18, 14), 18, 26, 2), // CottageEastDoor
    Path(Paint(Box(Point3(202, -51, 30), Point3(10, 42, 10)), 214, 188, 154, 26), 16, 26, 2), // CottageEastChimney
    Path(Paint(Box(Point3(-44, -48, -36), Point3(0, 0, 64)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(8, -48, -68), Point3(104, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -48, -36), Point3(0, 0, 64)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(8, -48, -4), Point3(104, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(32, 16, -4), Point3(56, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, 16, -36), Point3(0, 0, 64)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(8, 16, -68), Point3(104, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-44, 16, -36), Point3(0, 0, 64)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-28, 16, -4), Point3(32, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-12, 16, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-4, 16, -14), Point3(16, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(4, 16, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -16, -68), Point3(0, 64, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(34, -26, -68), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(22, -26, -68), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(28, -32, -68), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-44, -16, -68), Point3(0, 64, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(28, -20, -68), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -16, -4), Point3(0, 64, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(44, -32, -4), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-34, -8, -4), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-44, -16, -4), Point3(0, 64, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-28, 0, -4), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-22, -8, -4), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-28, -16, -4), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(36, -40, -4), Point3(16, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(28, -32, -4), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(26, -8, -4), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(32, 0, -4), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(38, -8, -4), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(4, 0, -4), Point3(0, 32, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-4, -16, -4), Point3(16, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-12, 0, -4), Point3(0, 32, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(36, -24, -4), Point3(16, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(32, -16, -4), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-44, -20, -36), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-44, -28, -30), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-44, -28, -42), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-44, -36, -36), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -8, -18), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -8, -30), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -14, -24), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -30, -44), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -24, -50), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -30, -56), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -2, -24), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(60, -36, -50), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(44, -40, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(36, -40, -14), Point3(16, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(28, -40, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(28, -24, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(36, -24, -14), Point3(16, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(44, -24, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(28, -32, -14), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(44, -32, -14), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-22, -16, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-28, -16, -14), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-34, -16, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-34, 0, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-28, 0, -14), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-22, 0, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-34, -8, -14), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-22, -8, -14), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(38, -16, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(32, -16, -14), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(26, -16, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(26, 0, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(32, 0, -14), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(38, 0, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(26, -8, -14), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(38, -8, -14), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(56, -36, -56), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(52, -36, -50), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(56, -36, -44), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(56, -24, -44), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(52, -24, -50), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(56, -24, -56), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(52, -30, -56), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(52, -30, -44), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(56, -14, -30), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(52, -14, -24), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(56, -14, -18), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(56, -2, -18), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(52, -2, -24), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(56, -2, -30), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(52, -8, -30), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(52, -8, -18), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-40, -36, -30), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-36, -36, -36), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-40, -36, -42), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-40, -20, -42), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-36, -20, -36), Point3(0, 0, 12)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-40, -20, -30), Point3(8, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-36, -28, -42), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-36, -28, -30), Point3(0, 16, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(22, -32, -63), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(28, -32, -58), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(34, -32, -63), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(34, -20, -63), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(28, -20, -58), Point3(12, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(22, -20, -63), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(22, -26, -58), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(34, -26, -58), Point3(0, 12, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(4, -16, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-4, -16, -14), Point3(16, 0, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-12, -16, -9), Point3(0, 0, 10)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(-12, 0, -14), Point3(0, 32, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Box(Point3(4, 0, -14), Point3(0, 32, 0)), 214, 188, 154, 26), 18, 30, 2), // Inn
    Path(Paint(Triangle(Point3(-54, -74, -36), Point3(70, -74, -36), Point3(70, -48, 5)), 156, 62, 40, 22), 18, 30, 2), // InnRoof
    Path(Paint(Triangle(Point3(-54, -74, -36), Point3(70, -48, 5), Point3(-54, -48, 5)), 156, 62, 40, 22), 18, 30, 2), // InnRoof
    Path(Paint(Triangle(Point3(-54, -74, -36), Point3(-54, -48, -77), Point3(70, -74, -36)), 156, 62, 40, 22), 18, 30, 2), // InnRoof
    Path(Paint(Triangle(Point3(70, -74, -36), Point3(-54, -48, -77), Point3(70, -48, -77)), 156, 62, 40, 22), 18, 30, 2), // InnRoof
    Path(Paint(Triangle(Point3(-54, -74, -36), Point3(-54, -48, 5), Point3(-54, -48, -77)), 156, 62, 40, 22), 18, 30, 2), // InnRoof
    Path(Paint(Triangle(Point3(70, -74, -36), Point3(70, -48, -77), Point3(70, -48, 5)), 156, 62, 40, 22), 18, 30, 2), // InnRoof
    Path(Paint(Box(Point3(-4, 1, -12), Point3(14, 28, 4)), 72, 36, 18, 14), 20, 30, 2), // InnDoor
    Path(Paint(Box(Point3(-20, -71, -26), Point3(10, 46, 10)), 214, 188, 154, 26), 18, 30, 2), // InnChimney
    Path(Paint(Box(Point3(-252, -34, -132), Point3(0, 0, 64)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-196, -34, -164), Point3(112, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-140, -34, -132), Point3(0, 0, 64)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-196, -34, -100), Point3(112, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-169, 16, -100), Point3(58, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-140, 16, -132), Point3(0, 0, 64)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-196, 16, -164), Point3(112, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-252, 16, -132), Point3(0, 0, 64)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-239, 16, -100), Point3(26, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-226, 16, -104), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-212, 16, -108), Point3(28, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-198, 16, -104), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-204, -18, -164), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-252, -9, -164), Point3(0, 50, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-140, -9, -164), Point3(0, 50, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-188, -18, -164), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-196, -12, -164), Point3(16, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-196, -24, -164), Point3(16, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-140, -9, -100), Point3(0, 50, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-160, -20, -100), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-226, -1, -100), Point3(0, 34, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-252, -9, -100), Point3(0, 50, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-166, -26, -100), Point3(12, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-172, -20, -100), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-166, -14, -100), Point3(12, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-198, -1, -100), Point3(0, 34, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-212, -18, -100), Point3(28, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-140, -12, -132), Point3(0, 0, 12)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-140, -18, -138), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-140, -18, -126), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-140, -24, -132), Point3(0, 0, 12)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-160, -26, -104), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-166, -26, -108), Point3(12, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-172, -26, -104), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-172, -14, -104), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-166, -14, -108), Point3(12, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-160, -14, -104), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-172, -20, -108), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-160, -20, -108), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-144, -24, -138), Point3(8, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-148, -24, -132), Point3(0, 0, 12)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-144, -24, -126), Point3(8, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-144, -12, -126), Point3(8, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-148, -12, -132), Point3(0, 0, 12)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-144, -12, -138), Point3(8, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-148, -18, -138), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-148, -18, -126), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-204, -24, -160), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-196, -24, -156), Point3(16, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-188, -24, -160), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-188, -12, -160), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-196, -12, -156), Point3(16, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-204, -12, -160), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-204, -18, -156), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-188, -18, -156), Point3(0, 12, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-198, -18, -104), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-212, -18, -108), Point3(28, 0, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-226, -18, -104), Point3(0, 0, 8)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-226, -1, -108), Point3(0, 34, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Box(Point3(-198, -1, -108), Point3(0, 34, 0)), 112, 64, 34, 22), 12, 24, 2), // Barn
    Path(Paint(Triangle(Point3(-262, -62, -132), Point3(-130, -62, -132), Point3(-130, -34, -89)), 122, 48, 32, 20), 12, 24, 2), // BarnRoof
    Path(Paint(Triangle(Point3(-262, -62, -132), Point3(-130, -34, -89), Point3(-262, -34, -89)), 122, 48, 32, 20), 12, 24, 2), // BarnRoof
    Path(Paint(Triangle(Point3(-262, -62, -132), Point3(-262, -34, -175), Point3(-130, -62, -132)), 122, 48, 32, 20), 12, 24, 2), // BarnRoof
    Path(Paint(Triangle(Point3(-130, -62, -132), Point3(-262, -34, -175), Point3(-130, -34, -175)), 122, 48, 32, 20), 12, 24, 2), // BarnRoof
    Path(Paint(Triangle(Point3(-262, -62, -132), Point3(-262, -34, -89), Point3(-262, -34, -175)), 122, 48, 32, 20), 12, 24, 2), // BarnRoof
    Path(Paint(Triangle(Point3(-130, -62, -132), Point3(-130, -34, -175), Point3(-130, -34, -89)), 122, 48, 32, 20), 12, 24, 2), // BarnRoof
    Path(Paint(Box(Point3(-212, 0, -106), Point3(24, 30, 4)), 72, 36, 18, 14), 14, 24, 2), // BarnDoor
    Path(Paint(Box(Point3(210, -28, 124), Point3(0, 0, 40)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(236, -28, 104), Point3(52, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, -28, 124), Point3(0, 0, 40)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(236, -28, 144), Point3(52, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, 16, 108), Point3(0, 0, 8)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(236, 16, 104), Point3(52, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(210, 16, 124), Point3(0, 0, 40)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(236, 16, 144), Point3(52, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, 16, 136), Point3(0, 0, 16)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(257, 16, 128), Point3(10, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(252, 16, 120), Point3(0, 0, 16)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(257, 16, 112), Point3(10, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(210, -6, 104), Point3(0, 44, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, -6, 104), Point3(0, 44, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(236, -8, 144), Point3(12, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(242, -14, 144), Point3(0, 12, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, -6, 144), Point3(0, 44, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(210, -6, 144), Point3(0, 44, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(230, -14, 144), Point3(0, 12, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(236, -20, 144), Point3(12, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, -10, 120), Point3(0, 0, 16)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, -15, 128), Point3(0, 10, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, 3, 112), Point3(0, 26, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, -14, 136), Point3(0, 12, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, -8, 132), Point3(0, 0, 8)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, 4, 128), Point3(0, 24, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(262, -20, 132), Point3(0, 0, 8)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(242, -20, 140), Point3(0, 0, 8)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(236, -20, 136), Point3(12, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(230, -20, 140), Point3(0, 0, 8)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(230, -8, 140), Point3(0, 0, 8)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(236, -8, 136), Point3(12, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(242, -8, 140), Point3(0, 0, 8)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(230, -14, 136), Point3(0, 12, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(242, -14, 136), Point3(0, 12, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(257, -20, 128), Point3(10, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(252, -20, 132), Point3(0, 0, 8)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(257, -20, 136), Point3(10, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(257, -8, 128), Point3(10, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(257, -8, 136), Point3(10, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(252, -8, 132), Point3(0, 0, 8)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(252, -15, 128), Point3(0, 10, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(257, -10, 128), Point3(10, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(252, -14, 136), Point3(0, 12, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(257, -10, 112), Point3(10, 0, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(252, -10, 120), Point3(0, 0, 16)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(252, 3, 112), Point3(0, 26, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Box(Point3(252, 4, 128), Point3(0, 24, 0)), 168, 160, 146, 20), 20, 30, 2), // Mill
    Path(Paint(Triangle(Point3(204, -48, 124), Point3(268, -48, 124), Point3(268, -28, 150)), 96, 108, 118, 18), 20, 30, 2), // MillRoof
    Path(Paint(Triangle(Point3(204, -48, 124), Point3(268, -28, 150), Point3(204, -28, 150)), 96, 108, 118, 18), 20, 30, 2), // MillRoof
    Path(Paint(Triangle(Point3(204, -48, 124), Point3(204, -28, 98), Point3(268, -48, 124)), 96, 108, 118, 18), 20, 30, 2), // MillRoof
    Path(Paint(Triangle(Point3(268, -48, 124), Point3(204, -28, 98), Point3(268, -28, 98)), 96, 108, 118, 18), 20, 30, 2), // MillRoof
    Path(Paint(Triangle(Point3(204, -48, 124), Point3(204, -28, 150), Point3(204, -28, 98)), 96, 108, 118, 18), 20, 30, 2), // MillRoof
    Path(Paint(Triangle(Point3(268, -48, 124), Point3(268, -28, 98), Point3(268, -28, 150)), 96, 108, 118, 18), 20, 30, 2), // MillRoof
    Path(Paint(Box(Point3(255, 4, 120), Point3(4, 22, 10)), 72, 36, 18, 14), 22, 30, 2), // MillDoor
    Path(Paint(Box(Point3(-4, -24, 1), Point3(16, 10, 2)), 128, 52, 36, 30), 22, 30, 2), // InnSign
    Path(Paint(Box(Point3(-4, -32, -2), Point3(2, 8, 8)), 176, 98, 46, 32), 22, 30, 1), // InnBracket
    Path(Paint(Triangle(Point3(236, 24, 152), Point3(236, 6, 152), Point3(236, 11, 165)), 148, 158, 166, 28), 24, 34, 2), // MillWheel
    Path(Paint(Triangle(Point3(236, 24, 152), Point3(236, 11, 165), Point3(236, 24, 170)), 148, 158, 166, 28), 24, 34, 2), // MillWheel
    Path(Paint(Triangle(Point3(236, 24, 152), Point3(236, 24, 170), Point3(236, 37, 165)), 148, 158, 166, 28), 24, 34, 2), // MillWheel
    Path(Paint(Triangle(Point3(236, 24, 152), Point3(236, 37, 165), Point3(236, 42, 152)), 148, 158, 166, 28), 24, 34, 2), // MillWheel
    Path(Paint(Triangle(Point3(236, 24, 152), Point3(236, 42, 152), Point3(236, 37, 139)), 148, 158, 166, 28), 24, 34, 2), // MillWheel
    Path(Paint(Triangle(Point3(236, 24, 152), Point3(236, 37, 139), Point3(236, 24, 134)), 148, 158, 166, 28), 24, 34, 2), // MillWheel
    Path(Paint(Triangle(Point3(236, 24, 152), Point3(236, 24, 134), Point3(236, 11, 139)), 148, 158, 166, 28), 24, 34, 2), // MillWheel
    Path(Paint(Triangle(Point3(236, 24, 152), Point3(236, 11, 139), Point3(236, 6, 152)), 148, 158, 166, 28), 24, 34, 2), // MillWheel
    Path(Paint(Box(Point3(108, -40, -188), Point3(0, 0, 80)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(132, -40, -228), Point3(48, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -40, -188), Point3(0, 0, 80)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(132, -40, -148), Point3(48, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(132, 16, -228), Point3(48, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(108, 16, -188), Point3(0, 0, 80)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(132, 16, -148), Point3(48, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, 16, -188), Point3(0, 0, 80)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(108, -12, -228), Point3(0, 56, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -12, -228), Point3(0, 56, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(108, -12, -148), Point3(0, 56, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -12, -148), Point3(0, 56, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(108, -22, -194), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(108, -14, -188), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(108, -22, -182), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(108, -30, -188), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -30, -172), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -30, -206), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -22, -178), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -22, -200), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -14, -206), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -22, -166), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -14, -172), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(156, -22, -212), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(152, -30, -212), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(148, -30, -206), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(152, -30, -200), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(152, -14, -200), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(148, -14, -206), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(152, -14, -212), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(148, -22, -212), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(148, -22, -200), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(152, -30, -178), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(148, -30, -172), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(152, -30, -166), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(152, -14, -166), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(148, -14, -172), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(152, -14, -178), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(148, -22, -178), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(148, -22, -166), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(112, -30, -182), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(116, -30, -188), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(112, -30, -194), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(112, -14, -194), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(116, -14, -188), Point3(0, 0, 12)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(112, -14, -182), Point3(8, 0, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(116, -22, -194), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Box(Point3(116, -22, -182), Point3(0, 16, 0)), 168, 160, 146, 20), 22, 32, 2), // Nave
    Path(Paint(Triangle(Point3(132, -70, -235), Point3(132, -70, -141), Point3(165, -40, -141)), 96, 108, 118, 18), 22, 32, 2), // NaveRoof
    Path(Paint(Triangle(Point3(132, -70, -235), Point3(165, -40, -141), Point3(165, -40, -235)), 96, 108, 118, 18), 22, 32, 2), // NaveRoof
    Path(Paint(Triangle(Point3(132, -70, -235), Point3(99, -40, -235), Point3(132, -70, -141)), 96, 108, 118, 18), 22, 32, 2), // NaveRoof
    Path(Paint(Triangle(Point3(132, -70, -141), Point3(99, -40, -235), Point3(99, -40, -141)), 96, 108, 118, 18), 22, 32, 2), // NaveRoof
    Path(Paint(Triangle(Point3(132, -70, -235), Point3(165, -40, -235), Point3(99, -40, -235)), 96, 108, 118, 18), 22, 32, 2), // NaveRoof
    Path(Paint(Triangle(Point3(132, -70, -141), Point3(99, -40, -141), Point3(165, -40, -141)), 96, 108, 118, 18), 22, 32, 2), // NaveRoof
    Path(Paint(Box(Point3(116, -80, -156), Point3(0, 0, 32)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -80, -172), Point3(32, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(148, -80, -156), Point3(0, 0, 32)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -80, -140), Point3(32, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, 16, -148), Point3(16, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(140, 16, -144), Point3(0, 0, 8)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(144, 16, -140), Point3(8, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(148, 16, -156), Point3(0, 0, 32)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, 16, -172), Point3(32, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(116, 16, -156), Point3(0, 0, 32)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(120, 16, -140), Point3(8, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(124, 16, -144), Point3(0, 0, 8)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -60, -172), Point3(8, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(128, -66, -172), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(116, -32, -172), Point3(0, 96, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(148, -32, -172), Point3(0, 96, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(136, -66, -172), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -72, -172), Point3(8, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -60, -140), Point3(8, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(136, -66, -140), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(148, -32, -140), Point3(0, 96, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(140, 0, -140), Point3(0, 32, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(138, -38, -140), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -44, -140), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(126, -38, -140), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(124, 0, -140), Point3(0, 32, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(116, -32, -140), Point3(0, 96, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(128, -66, -140), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -72, -140), Point3(8, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -16, -140), Point3(16, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -32, -140), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(116, -66, -160), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(116, -60, -155), Point3(0, 0, 10)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(116, -66, -150), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(116, -72, -155), Point3(0, 0, 10)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(148, -66, -160), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(148, -66, -150), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(148, -60, -155), Point3(0, 0, 10)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(148, -72, -155), Point3(0, 0, 10)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(140, -16, -144), Point3(0, 0, 8)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -16, -148), Point3(16, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(124, -16, -144), Point3(0, 0, 8)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(124, 0, -148), Point3(0, 32, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(140, 0, -148), Point3(0, 32, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(138, -44, -144), Point3(0, 0, 8)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -44, -148), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(126, -44, -144), Point3(0, 0, 8)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(126, -32, -144), Point3(0, 0, 8)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, -32, -148), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(138, -32, -144), Point3(0, 0, 8)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(126, -38, -148), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(138, -38, -148), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(128, -72, -145), Point3(0, 0, 10)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(136, -72, -145), Point3(0, 0, 10)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(136, -72, -166), Point3(0, 0, 12)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(128, -72, -166), Point3(0, 0, 12)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(128, -60, -166), Point3(0, 0, 12)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(136, -60, -166), Point3(0, 0, 12)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(136, -60, -145), Point3(0, 0, 10)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(128, -60, -145), Point3(0, 0, 10)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(128, -66, -150), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(128, -66, -160), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(136, -66, -160), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(136, -66, -150), Point3(0, 12, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(122, -72, -150), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(122, -72, -160), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(142, -72, -160), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(142, -72, -150), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(122, -60, -150), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(122, -60, -160), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(142, -60, -160), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(142, -60, -150), Point3(12, 0, 0)), 168, 160, 146, 20), 24, 34, 2), // Tower
    Path(Paint(Box(Point3(132, 1, -146), Point3(10, 28, 4)), 72, 36, 18, 14), 26, 34, 2), // TowerDoor
    Path(Paint(Triangle(Point3(118, -80, -169), Point3(146, -80, -169), Point3(132, -120, -155)), 96, 108, 118, 18), 28, 38, 2), // Spire
    Path(Paint(Triangle(Point3(146, -80, -169), Point3(146, -80, -141), Point3(132, -120, -155)), 96, 108, 118, 18), 28, 38, 2), // Spire
    Path(Paint(Triangle(Point3(146, -80, -141), Point3(118, -80, -141), Point3(132, -120, -155)), 96, 108, 118, 18), 28, 38, 2), // Spire
    Path(Paint(Triangle(Point3(118, -80, -141), Point3(118, -80, -169), Point3(132, -120, -155)), 96, 108, 118, 18), 28, 38, 2), // Spire
    Path(Paint(Box(Point3(132, -126, -155), Point3(2, 12, 2)), 148, 158, 166, 28), 32, 40, 1), // VaneMast
    Path(Paint(Triangle(Point3(132, -128, -155), Point3(144, -126, -155), Point3(132, -124, -155)), 240, 198, 78, 90), 34, 42, 1), // Vane
    Path(Paint(Box(Point3(132, 14, -131), Point3(22, 4, 12)), 168, 160, 146, 20), 24, 32, 2), // ChapelStep
    Path(Paint(Box(Point3(-12, -4, 18), Point3(0, 0, 28)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-28, -4, 32), Point3(32, 0, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-28, -4, 24), Point3(16, 0, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-20, -4, 18), Point3(0, 0, 12)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-44, -4, 18), Point3(0, 0, 28)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-28, -4, 4), Point3(32, 0, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-28, -4, 12), Point3(16, 0, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-36, -4, 18), Point3(0, 0, 12)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-28, 16, 24), Point3(16, 0, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-28, 16, 32), Point3(32, 0, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-12, 16, 18), Point3(0, 0, 28)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-20, 16, 18), Point3(0, 0, 12)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-28, 16, 12), Point3(16, 0, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-28, 16, 4), Point3(32, 0, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-44, 16, 18), Point3(0, 0, 28)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-36, 16, 18), Point3(0, 0, 12)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-44, 6, 4), Point3(0, 20, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-12, 6, 4), Point3(0, 20, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-44, 6, 32), Point3(0, 20, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-12, 6, 32), Point3(0, 20, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-36, 6, 12), Point3(0, 20, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-20, 6, 12), Point3(0, 20, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-20, 6, 24), Point3(0, 20, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-36, 6, 24), Point3(0, 20, 0)), 168, 160, 146, 20), 16, 26, 2), // Well
    Path(Paint(Box(Point3(-40, -8, 18), Point3(4, 28, 4)), 176, 98, 46, 32), 18, 26, 2), // WellPostL
    Path(Paint(Box(Point3(-16, -8, 18), Point3(4, 28, 4)), 176, 98, 46, 32), 18, 26, 2), // WellPostR
    Path(Paint(Triangle(Point3(-44, -20, 18), Point3(-12, -20, 18), Point3(-12, -12, 30)), 168, 124, 54, 24), 18, 28, 2), // WellRoof
    Path(Paint(Triangle(Point3(-44, -20, 18), Point3(-12, -12, 30), Point3(-44, -12, 30)), 168, 124, 54, 24), 18, 28, 2), // WellRoof
    Path(Paint(Triangle(Point3(-44, -20, 18), Point3(-44, -12, 6), Point3(-12, -20, 18)), 168, 124, 54, 24), 18, 28, 2), // WellRoof
    Path(Paint(Triangle(Point3(-12, -20, 18), Point3(-44, -12, 6), Point3(-12, -12, 6)), 168, 124, 54, 24), 18, 28, 2), // WellRoof
    Path(Paint(Triangle(Point3(-44, -20, 18), Point3(-44, -12, 30), Point3(-44, -12, 6)), 168, 124, 54, 24), 18, 28, 2), // WellRoof
    Path(Paint(Triangle(Point3(-12, -20, 18), Point3(-12, -12, 6), Point3(-12, -12, 30)), 168, 124, 54, 24), 18, 28, 2), // WellRoof
    Path(Paint(Box(Point3(-28, -4, 18), Point3(2, 16, 2)), 102, 64, 32, 16), 20, 28, 1), // WellRope
    Path(Paint(Box(Point3(-28, 10, 18), Point3(6, 6, 6)), 112, 64, 34, 22), 20, 28, 1), // WellBucket
    Path(Paint(Box(Point3(6, 12, 176), Point3(26, 4, 78)), 186, 142, 78, 22), 14, 24, 2), // Deck
    Path(Paint(Box(Point3(-8, 4, 176), Point3(3, 8, 70)), 176, 98, 46, 32), 16, 26, 2), // RailL
    Path(Paint(Box(Point3(20, 4, 176), Point3(3, 8, 70)), 176, 98, 46, 32), 16, 26, 2), // RailR
    Path(Paint(Box(Point3(6, 26, 160), Point3(8, 16, 8)), 168, 160, 146, 20), 14, 22, 2), // PierL
    Path(Paint(Box(Point3(6, 26, 192), Point3(8, 16, 8)), 168, 160, 146, 20), 14, 22, 2), // PierR
    Path(Paint(Box(Point3(78, 8, 112), Point3(3, 16, 3)), 176, 98, 46, 32), 12, 20, 1), // FenceGardenPost0
    Path(Paint(Box(Point3(97, 8, 112), Point3(3, 16, 3)), 176, 98, 46, 32), 12, 20, 1), // FenceGardenPost1
    Path(Paint(Box(Point3(116, 8, 112), Point3(3, 16, 3)), 176, 98, 46, 32), 12, 20, 1), // FenceGardenPost2
    Path(Paint(Box(Point3(135, 8, 112), Point3(3, 16, 3)), 176, 98, 46, 32), 12, 20, 1), // FenceGardenPost3
    Path(Paint(Box(Point3(154, 8, 112), Point3(3, 16, 3)), 176, 98, 46, 32), 12, 20, 1), // FenceGardenPost4
    Path(Paint(Box(Point3(116, 4, 112), Point3(79, 2, 2)), 176, 98, 46, 32), 12, 20, 1), // FenceGardenRailH
    Path(Paint(Box(Point3(116, 11, 112), Point3(79, 2, 2)), 176, 98, 46, 32), 12, 20, 1), // FenceGardenRailL
    Path(Paint(Box(Point3(-280, 8, 96), Point3(3, 16, 3)), 176, 98, 46, 32), 12, 20, 1), // FenceWestPost0
    Path(Paint(Box(Point3(-253, 8, 96), Point3(3, 16, 3)), 176, 98, 46, 32), 12, 20, 1), // FenceWestPost1
    Path(Paint(Box(Point3(-227, 8, 96), Point3(3, 16, 3)), 176, 98, 46, 32), 12, 20, 1), // FenceWestPost2
    Path(Paint(Box(Point3(-200, 8, 96), Point3(3, 16, 3)), 176, 98, 46, 32), 12, 20, 1), // FenceWestPost3
    Path(Paint(Box(Point3(-240, 4, 96), Point3(83, 2, 2)), 176, 98, 46, 32), 12, 20, 1), // FenceWestRailH
    Path(Paint(Box(Point3(-240, 11, 96), Point3(83, 2, 2)), 176, 98, 46, 32), 12, 20, 1), // FenceWestRailL
    Path(Paint(Box(Point3(150, 8, 96), Point3(28, 8, 16)), 112, 64, 34, 22), 18, 26, 2), // CartBed
    Path(Paint(Box(Point3(168, 6, 90), Point3(16, 2, 2)), 176, 98, 46, 32), 18, 26, 1), // CartHandleL
    Path(Paint(Box(Point3(168, 6, 102), Point3(16, 2, 2)), 176, 98, 46, 32), 18, 26, 1), // CartHandleR
    Path(Paint(Sphere(Point3(140, 9, 86), 7, 6), 112, 64, 34, 22), 18, 26, 2), // CartWheelL
    Path(Paint(Sphere(Point3(140, 9, 106), 7, 6), 112, 64, 34, 22), 18, 26, 2), // CartWheelR
    Path(Paint(Box(Point3(-4, 10, 36), Point3(18, 3, 8)), 176, 98, 46, 32), 16, 24, 2), // BenchSeat
    Path(Paint(Box(Point3(-12, 13, 36), Point3(3, 6, 6)), 176, 98, 46, 32), 16, 24, 1), // BenchLegL
    Path(Paint(Box(Point3(4, 13, 36), Point3(3, 6, 6)), 176, 98, 46, 32), 16, 24, 1), // BenchLegR
    Path(Paint(Box(Point3(-150, 12, -96), Point3(20, 6, 6)), 112, 64, 34, 22), 14, 22, 2), // WoodA
    Path(Paint(Box(Point3(-150, 7, -96), Point3(16, 5, 5)), 112, 64, 34, 22), 14, 22, 2), // WoodB
    Path(Paint(Box(Point3(-156, 14, -38), Point3(12, 3, 28)), 176, 98, 46, 32), 12, 20, 2), // Dock
    Path(Paint(Box(Point3(-148, 8, -48), Point3(3, 16, 3)), 112, 64, 34, 22), 12, 20, 1), // DockPost
    Path(Paint(Triangle(Point3(-156, 32, -90), Point3(-149, 32, -72), Point3(-156, 32, -58)), 132, 78, 42, 24), 14, 22, 2), // Boat
    Path(Paint(Triangle(Point3(-156, 32, -90), Point3(-156, 32, -58), Point3(-163, 32, -72)), 132, 78, 42, 24), 14, 22, 2), // Boat
    Path(Paint(Triangle(Point3(-156, 32, -90), Point3(-156, 37, -70), Point3(-149, 32, -72)), 132, 78, 42, 24), 14, 22, 2), // Boat
    Path(Paint(Triangle(Point3(-156, 32, -58), Point3(-149, 32, -72), Point3(-156, 37, -70)), 132, 78, 42, 24), 14, 22, 2), // Boat
    Path(Paint(Triangle(Point3(-156, 32, -90), Point3(-163, 32, -72), Point3(-156, 37, -70)), 132, 78, 42, 24), 14, 22, 2), // Boat
    Path(Paint(Triangle(Point3(-156, 32, -58), Point3(-156, 37, -70), Point3(-163, 32, -72)), 132, 78, 42, 24), 14, 22, 2), // Boat
    Path(Paint(Box(Point3(6, 4, 78), Point3(3, 24, 3)), 176, 98, 46, 32), 28, 36, 1), // LanternAPost
    Path(Paint(Box(Point3(-16, 4, 28), Point3(3, 24, 3)), 176, 98, 46, 32), 28, 36, 1), // LanternBPost
    Path(Paint(Box(Point3(20, 4, -20), Point3(3, 24, 3)), 176, 98, 46, 32), 28, 36, 1), // LanternCPost
    Path(Paint(Box(Point3(-220, 4, 78), Point3(3, 24, 3)), 176, 98, 46, 32), 28, 36, 1), // LanternDPost
    Path(Paint(Box(Point3(170, 4, 70), Point3(3, 24, 3)), 176, 98, 46, 32), 28, 36, 1), // LanternEPost
  ]
}

fn lights() -> List(Path) {
  [
    Path(Paint(Box(Point3(-258, -16, 81), Point3(6, 6, 2)), 255, 186, 96, 220), 30, 42, 2), // CottageWestGlass0
    Path(Paint(Box(Point3(-214, -16, 81), Point3(6, 6, 2)), 255, 186, 96, 220), 30, 42, 2), // CottageWestGlass1
    Path(Paint(Box(Point3(-207, -16, 62), Point3(2, 6, 6)), 255, 186, 96, 220), 30, 42, 2), // CottageWestGlass2
    Path(Paint(Box(Point3(-265, -16, 68), Point3(2, 6, 4)), 255, 186, 96, 220), 30, 42, 2), // CottageWestGlass3
    Path(Paint(Box(Point3(204, -16, 54), Point3(6, 6, 2)), 255, 186, 96, 220), 30, 42, 2), // CottageEastGlass0
    Path(Paint(Box(Point3(213, -16, 30), Point3(2, 6, 6)), 255, 186, 96, 220), 30, 42, 2), // CottageEastGlass1
    Path(Paint(Box(Point3(188, -16, 18), Point3(6, 4, 2)), 255, 186, 96, 220), 30, 42, 2), // CottageEastGlass2
    Path(Paint(Box(Point3(36, -32, -12), Point3(8, 8, 2)), 255, 186, 96, 220), 30, 42, 2), // InnGlass0
    Path(Paint(Box(Point3(-28, -8, -12), Point3(6, 8, 2)), 255, 186, 96, 220), 30, 42, 2), // InnGlass1
    Path(Paint(Box(Point3(32, -8, -12), Point3(6, 8, 2)), 255, 186, 96, 220), 30, 42, 2), // InnGlass2
    Path(Paint(Box(Point3(53, -30, -50), Point3(2, 8, 6)), 255, 186, 96, 220), 30, 42, 2), // InnGlass3
    Path(Paint(Box(Point3(53, -8, -24), Point3(2, 6, 6)), 255, 186, 96, 220), 30, 42, 2), // InnGlass4
    Path(Paint(Box(Point3(-37, -28, -36), Point3(2, 8, 6)), 255, 186, 96, 220), 30, 42, 2), // InnGlass5
    Path(Paint(Box(Point3(28, -26, -60), Point3(6, 6, 2)), 255, 186, 96, 220), 30, 42, 2), // InnGlass6
    Path(Paint(Box(Point3(-166, -20, -106), Point3(8, 6, 2)), 255, 186, 96, 220), 30, 42, 2), // BarnGlass0
    Path(Paint(Box(Point3(-147, -18, -132), Point3(2, 6, 6)), 255, 186, 96, 220), 30, 42, 2), // BarnGlass1
    Path(Paint(Box(Point3(-196, -18, -158), Point3(10, 6, 2)), 255, 186, 96, 220), 30, 42, 2), // BarnGlass2
    Path(Paint(Box(Point3(236, -14, 137), Point3(6, 6, 2)), 255, 186, 96, 220), 30, 42, 2), // MillGlass0
    Path(Paint(Box(Point3(255, -14, 132), Point3(2, 4, 4)), 255, 186, 96, 220), 30, 42, 2), // MillGlass1
    Path(Paint(Box(Point3(150, -22, -206), Point3(2, 10, 6)), 255, 186, 96, 220), 32, 44, 2), // NaveGlass0
    Path(Paint(Box(Point3(150, -22, -172), Point3(2, 10, 6)), 255, 186, 96, 220), 32, 44, 2), // NaveGlass1
    Path(Paint(Box(Point3(114, -22, -188), Point3(2, 10, 6)), 255, 186, 96, 220), 32, 44, 2), // NaveGlass2
    Path(Paint(Box(Point3(132, -38, -146), Point3(6, 8, 2)), 255, 186, 96, 220), 32, 44, 2), // TowerGlass
    Path(Paint(Box(Point3(132, -66, -146), Point3(6, 8, 2)), 255, 186, 96, 220), 34, 46, 2), // BelfryGlassZ
    Path(Paint(Box(Point3(141, -66, -155), Point3(2, 8, 6)), 255, 186, 96, 220), 34, 46, 2), // BelfryGlassX
    Path(Paint(Sphere(Point3(6, -10, 78), 3, 6), 255, 176, 78, 250), 32, 44, 2), // LanternAFlame
    Path(Paint(Sphere(Point3(-16, -10, 28), 3, 6), 255, 176, 78, 250), 32, 44, 2), // LanternBFlame
    Path(Paint(Sphere(Point3(20, -10, -20), 3, 6), 255, 176, 78, 250), 32, 44, 2), // LanternCFlame
    Path(Paint(Sphere(Point3(-220, -10, 78), 3, 6), 255, 176, 78, 250), 32, 44, 2), // LanternDFlame
    Path(Paint(Sphere(Point3(170, -10, 70), 3, 6), 255, 176, 78, 250), 32, 44, 2), // LanternEFlame
  ]
}

fn sky(sprout: Int) -> List(Path) {
  list.flatten([
    [
      Path(Paint(Sphere(Point3(-188, -214, -36), 18, 12), 255, 244, 220, 280), 38, 50, 2), // Moon
      Path(Paint(Sphere(Point3(-80, -190, 80), 2, 4), 255, 236, 204, 160), 40, 50, 1), // Star0
      Path(Paint(Sphere(Point3(40, -230, -120), 2, 4), 255, 236, 204, 160), 40, 50, 1), // Star1
      Path(Paint(Sphere(Point3(220, -180, 40), 2, 4), 255, 236, 204, 160), 40, 50, 1), // Star2
      Path(Paint(Sphere(Point3(-240, -160, 120), 2, 4), 255, 236, 204, 160), 40, 50, 1), // Star3
      Path(Paint(Sphere(Point3(120, -210, 160), 2, 4), 255, 236, 204, 160), 40, 50, 1), // Star4
      Path(Paint(Sphere(Point3(-20, -240, 20), 2, 4), 255, 236, 204, 160), 40, 50, 1), // Star5
      Path(Paint(Triangle(Point3(-36, -128, 48), Point3(-14, -122, 42), Point3(-20, -130, 46)), 210, 196, 170, 20), 22, 30, 1), // Birds
      Path(Paint(Triangle(Point3(-14, -122, 42), Point3(8, -128, 36), Point3(-8, -130, 40)), 210, 196, 170, 20), 22, 30, 1), // Birds
      Path(Paint(Triangle(Point3(70, -146, -20), Point3(88, -140, -28), Point3(82, -148, -22)), 210, 196, 170, 20), 22, 30, 1), // Birds
      Path(Paint(Triangle(Point3(88, -140, -28), Point3(108, -146, -36), Point3(96, -148, -30)), 210, 196, 170, 20), 22, 30, 1), // Birds
    ],
    wisp(-252, -76, 70, 12 + sprout * 32 / 100, 6),
    wisp(-248, -74, 67, 8 + sprout * 24 / 100, 4),
    wisp(202, -72, 30, 12 + sprout * 32 / 100, 6),
    wisp(206, -70, 27, 8 + sprout * 24 / 100, 4),
    wisp(-20, -94, -26, 12 + sprout * 32 / 100, 6),
    wisp(-16, -92, -29, 8 + sprout * 24 / 100, 4),
  ])
}
