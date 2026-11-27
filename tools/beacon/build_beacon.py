# Build the beacon lighthouse in Blender, then read that scene back out as the
# draw-language program in src/examples.gleam.
#
# App space: y grows downward, z = 0 is the sheet, +z comes toward the opening
# camera. Blender is Z-up, so a Blender point (x, y, z) is app (x, -z, y).
# The shaft is stored at shape-slider 0. Each shaft vertex keeps an integer t
# (0 at the base, 1000 at the top) so the exported program can stretch it.
#
# Run:
#   blender --background --python tools/beacon/build_beacon.py

import math
import os
import sys

import bpy
import mathutils

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from inks import painted

ROOT = os.path.dirname(os.path.abspath(__file__))
PREVIEW = os.path.join(ROOT, "preview")
BLEND = os.path.join(ROOT, "beacon.blend")
PROGRAM = os.path.join(ROOT, "beacon.gleam")
EXAMPLES = os.path.normpath(os.path.join(ROOT, "..", "..", "src", "examples.gleam"))

BOTTOM = 132
HEIGHT0 = 220
RISE = 2
TOP0 = BOTTOM - HEIGHT0

SIDES = 8


def main():
    reset_scene()
    scene = bpy.context.scene
    scene["beacon_bottom"] = BOTTOM
    scene["beacon_height0"] = HEIGHT0
    scene["beacon_rise"] = RISE

    col = bpy.data.collections.new("Beacon")
    scene.collection.children.link(col)
    root = bpy.data.objects.new("Beacon", None)
    col.objects.link(root)
    order = []

    def link(obj):
        col.objects.link(obj)
        obj.parent = root
        obj.color = (1.0, 0.514, 0.0, 1.0)
        obj.display_type = "WIRE"
        order.append(obj.name)
        return obj

    build(link)
    scene["export_order"] = "|".join(order)

    bpy.context.view_layer.update()
    program, bbox = export_program(scene, col, order)
    print("bbox rise0", bbox["rise0"])
    print("bbox riseMax", bbox["riseMax"])
    print("paths", bbox["paths"])
    guard_bbox(bbox)

    os.makedirs(PREVIEW, exist_ok=True)
    with open(PROGRAM, "w", newline="\n") as handle:
        handle.write(program)
    scene.camera = aim_camera("Iso", (598, 598, 598), (0, 0, 0))
    aim_camera("Front", (220, 820, 160), (0, 40, 40))
    aim_camera("Beauty", (250, 250, 250), (0, 0, 60))
    add_world_and_sun(scene)
    bpy.ops.wm.save_as_mainfile(filepath=BLEND)
    render_previews(scene)
    splice_examples(program)
    print("wrote", BLEND)
    print("wrote", PROGRAM)


def reset_scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def build(link):
    rocks(link)
    plinth(link)
    oil_house(link)
    entrance(link)
    finials(link)
    shaft(link)
    gallery(link)
    lantern(link)
    dome_and_light(link)


# ── Model ─────────────────────────────────────────────────────────────────────


def rocks(link):
    specs = [
        (168, 24, 252, 46, 30, 22, 6, -4),
        (124, 124, 250, 30, 22, 18, -4, 5),
        (112, 156, 251, 22, 16, 14, 3, -2),
        (-150, 86, 251, 40, 28, 18, 5, 3),
        (-178, -20, 249, 28, 20, 24, -6, 2),
        (-100, -136, 250, 36, 26, 16, 4, -5),
        (28, -162, 252, 24, 18, 20, -3, 4),
        (156, -100, 248, 44, 32, 18, 7, 2),
        (192, -12, 253, 20, 14, 12, -2, 3),
    ]
    tris = []
    for spec in specs:
        tris.extend(rock(*spec))
    add_tris(link, "Rocks", "stones", "STATIC", tris, 0, 8, 2)


def rock(cx, cz, base_y, height, rx, rz, adx, adz):
    b0 = (cx - rx, base_y, cz - rz)
    b1 = (cx + rx, base_y - 6, cz - rz // 3)
    b2 = (cx + rx // 3, base_y, cz + rz)
    b3 = (cx - rx // 2, base_y - 4, cz + rz // 2)
    apex = (cx + adx, base_y - height, cz + adz)
    return [
        (b0, b1, b2),
        (b0, b2, b3),
        (b0, b1, apex),
        (b1, b2, apex),
        (b2, b3, apex),
        (b3, b0, apex),
    ]


def plinth(link):
    courses = [
        ("Foundation", (0, 239, 0), (300, 22, 210), 0, 8, 3),
        ("Pedestal", (0, 208, 0), (220, 40, 160), 3, 10, 3),
        ("Base", (0, 167, 0), (170, 42, 130), 5, 12, 3),
        ("Cap", (0, 139, 0), (140, 14, 108), 7, 14, 3),
    ]
    for name, center, size, start, end, thick in courses:
        add_box(link, name, "stones", "STATIC", center, size, start, end, thick)


def oil_house(link):
    add_box(
        link, "OilHouse", "stones", "STATIC", (-146, 206, -42), (76, 44, 56), 6, 13, 2
    )
    add_box(
        link,
        "OilHouseWindow",
        "stones",
        "STATIC",
        (-148, 208, -8),
        (16, 16, 12),
        9,
        14,
        2,
    )
    x0, x1 = -184, -108
    z0, z1 = -70, -14
    ridge_z = -42
    eave_y, ridge_y = 184, 162
    roof = [
        ((x0, eave_y, z0), (x1, eave_y, z0), (x1, ridge_y, ridge_z), (x0, ridge_y, ridge_z)),
        ((x0, eave_y, z1), (x1, eave_y, z1), (x1, ridge_y, ridge_z), (x0, ridge_y, ridge_z)),
    ]
    gables = [
        ((x0, eave_y, z0), (x0, eave_y, z1), (x0, ridge_y, ridge_z)),
        ((x1, eave_y, z0), (x1, eave_y, z1), (x1, ridge_y, ridge_z)),
    ]
    tris = []
    for quad in roof:
        tris.extend(quad_tris(quad))
    tris.extend(gables)
    add_tris(link, "OilHouseRoof", "stones", "STATIC", tris, 8, 14, 2)


def entrance(link):
    add_box(link, "Step1", "entrance", "STATIC", (0, 192, 91), (52, 12, 36), 6, 12, 2)
    add_box(link, "Step2", "entrance", "STATIC", (0, 207, 124), (72, 18, 40), 7, 13, 2)
    add_box(link, "Step3", "entrance", "STATIC", (0, 226, 160), (92, 20, 42), 8, 14, 2)
    add_box(link, "Door", "entrance", "STATIC", (0, 177, 69), (26, 18, 8), 9, 16, 2)
    add_box(link, "JambLeft", "entrance", "STATIC", (-22, 177, 70), (6, 18, 10), 9, 16, 2)
    add_box(link, "JambRight", "entrance", "STATIC", (22, 177, 70), (6, 18, 10), 9, 16, 2)
    add_tris(link, "Arch", "entrance", "STATIC", arch_tris(), 11, 17, 2)


def arch_tris():
    spring_y = 168
    radius = 16
    thick = 5
    segments = 6
    z_back, z_front = 67, 74
    inner = []
    outer = []
    for i in range(segments + 1):
        angle = math.pi - i * math.pi / segments
        inner.append(arch_point(angle, radius, spring_y))
        outer.append(arch_point(angle, radius + thick, spring_y))
    tris = []
    for i in range(segments):
        front = (
            (inner[i][0], inner[i][1], z_front),
            (inner[i + 1][0], inner[i + 1][1], z_front),
            (outer[i + 1][0], outer[i + 1][1], z_front),
            (outer[i][0], outer[i][1], z_front),
        )
        rim = (
            (outer[i][0], outer[i][1], z_back),
            (outer[i + 1][0], outer[i + 1][1], z_back),
            (outer[i + 1][0], outer[i + 1][1], z_front),
            (outer[i][0], outer[i][1], z_front),
        )
        tris.extend(quad_tris(front))
        tris.extend(quad_tris(rim))
    return tris


def arch_point(angle, radius, spring_y):
    return (
        int(round(math.cos(angle) * radius)),
        int(round(spring_y - math.sin(angle) * radius)),
    )


def finials(link):
    corners = [(62, 46), (62, -46), (-62, 46), (-62, -46)]
    for index, (x, z) in enumerate(corners):
        add_box(
            link,
            f"FinialPedestal{index}",
            "finials",
            "STATIC",
            (x, 126, z),
            (14, 12, 14),
            8,
            15,
            2,
        )
        add_sphere(
            link,
            f"Finial{index}",
            "finials",
            "STATIC",
            (x, 110, z),
            10,
            8,
            10,
            17,
            2,
        )


def shaft(link):
    rings = shaft_rings()
    for bay, (ring0, ring1) in enumerate(zip(rings, rings[1:])):
        quads = []
        for face in range(SIDES):
            quads.append(bay_quad(ring0, ring1, face))
        tris = []
        for quad in quads:
            tris.extend(quad_tris(quad))
        add_tris(
            link,
            f"ShaftBay{bay}",
            "shaft",
            "SHAFT",
            tris,
            12 + bay,
            19 + bay,
            2,
        )
    windows = []
    ladder = []
    for bay, (ring0, ring1) in enumerate(zip(rings, rings[1:])):
        for face in range(SIDES):
            quad = bay_quad(ring0, ring1, face)
            if (bay, face) in ((2, 1), (4, 0), (6, 7)):
                windows.extend(window_on(quad))
            if face == 5:
                ladder.extend(ladder_on(quad))
    add_tris(link, "Windows", "shaft", "SHAFT", windows, 16, 24, 2)
    add_tris(link, "Ladder", "shaft", "SHAFT", ladder, 15, 25, 2)


def shaft_rings():
    ts = [0, 125, 250, 375, 500, 625, 750, 875, 1000]
    rings = []
    for t in ts:
        radius = 50 + (32 - 50) * t / 1000.0
        if t == 500:
            radius += 6
        elif t == 625:
            radius += 2
        rings.append((t, radius))
    return rings


def bay_quad(ring0, ring1, face):
    t0, r0 = ring0
    t1, r1 = ring1
    return (
        oct_point(face, r0, t0, "SHAFT"),
        oct_point(face + 1, r0, t0, "SHAFT"),
        oct_point(face + 1, r1, t1, "SHAFT"),
        oct_point(face, r1, t1, "SHAFT"),
    )


def window_on(quad):
    frame = inset_quad(quad, 0.24, 0.16)
    return quad_tris(offset_quad(frame, quad, 3))


def ladder_on(quad):
    def piece(u0, u1, v0, v1):
        piece_quad = inset_span(quad, u0, u1, v0, v1)
        return quad_tris(offset_quad(piece_quad, quad, 4))

    tris = []
    tris.extend(piece(0.12, 0.22, 0.0, 1.0))
    tris.extend(piece(0.78, 0.88, 0.0, 1.0))
    tris.extend(piece(0.22, 0.78, 0.40, 0.58))
    return tris


def gallery(link):
    add_tris(
        link,
        "Soffit",
        "crown",
        "CROWN",
        frustum_tris(32, 0, 76, -16),
        20,
        28,
        2,
    )
    add_tris(
        link,
        "Deck",
        "crown",
        "CROWN",
        annulus_tris(26, 76, -16),
        20,
        28,
        2,
    )
    add_tris(
        link,
        "Fascia",
        "crown",
        "CROWN",
        frustum_tris(76, -16, 76, -6),
        21,
        28,
        2,
    )
    add_tris(link, "RailMid", "crown", "CROWN", annulus_tris(66, 74, -32), 22, 30, 2)
    add_tris(link, "RailTop", "crown", "CROWN", annulus_tris(66, 74, -44), 23, 31, 2)
    for index in range(SIDES):
        point = oct_point(index, 70, -31, "CROWN")
        add_box(
            link,
            f"Post{index}",
            "crown",
            "CROWN",
            point,
            (4, 30, 4),
            22,
            30,
            2,
        )


def lantern(link):
    add_tris(
        link,
        "WatchRoom",
        "crown",
        "CROWN",
        frustum_tris(26, -16, 24, -52),
        24,
        31,
        2,
    )
    add_box(
        link,
        "WatchWindow",
        "crown",
        "CROWN",
        (0, -34, 28),
        (10, 16, 6),
        25,
        32,
        2,
    )
    add_tris(
        link,
        "LanternLower",
        "crown",
        "CROWN",
        frustum_tris(24, -52, 22, -82),
        26,
        33,
        2,
    )
    add_tris(
        link,
        "LanternUpper",
        "crown",
        "CROWN",
        frustum_tris(22, -82, 21, -112),
        27,
        34,
        2,
    )
    add_tris(
        link,
        "LensRing",
        "crown",
        "CROWN",
        annulus_tris(13, 16, -82),
        28,
        34,
        2,
    )
    add_sphere(link, "Lamp", "crown", "CROWN", (0, -82, 0), 11, 16, 28, 34, 2)
    add_sphere(link, "LampCore", "crown", "CROWN", (0, -82, 0), 4, 6, 29, 34, 2)


def dome_and_light(link):
    bands = [
        (30, -112, 32, -124),
        (32, -124, 12, -142),
        (12, -142, 4, -154),
    ]
    tris = annulus_tris(21, 30, -112)
    for r0, dy0, r1, dy1 in bands:
        tris.extend(frustum_tris(r0, dy0, r1, dy1))
    apex = (0, -162, 0)
    for index in range(SIDES):
        tris.append(
            (
                oct_point(index, 4, -154, "CROWN"),
                oct_point(index + 1, 4, -154, "CROWN"),
                apex,
            )
        )
    add_tris(link, "Dome", "crown", "CROWN", tris, 29, 35, 2)
    add_sphere(link, "FinialBall", "crown", "CROWN", (0, -167, 0), 5, 8, 31, 35, 2)
    add_box(link, "FinialRod", "crown", "CROWN", (0, -179, 0), (3, 14, 3), 31, 35, 2)
    add_sphere(link, "FinialTip", "crown", "CROWN", (0, -189, 0), 3, 6, 32, 35, 2)
    add_box(link, "RayPosX", "crown", "CROWN", (96, -82, 0), (140, 2, 2), 32, 35, 2)
    add_box(link, "RayNegX", "crown", "CROWN", (-96, -82, 0), (140, 2, 2), 32, 35, 2)
    add_box(link, "RayPosZ", "crown", "CROWN", (0, -82, 96), (2, 2, 140), 32, 35, 2)
    add_box(link, "RayNegZ", "crown", "CROWN", (0, -82, -96), (2, 2, 140), 32, 35, 2)
    rays = []
    for turn in range(4):
        angle = math.radians(45 + 90 * turn)
        start = 28
        end = 158
        x0 = int(round(math.cos(angle) * start))
        z0 = int(round(math.sin(angle) * start))
        x1 = int(round(math.cos(angle) * end))
        z1 = int(round(math.sin(angle) * end))
        px = int(round(-math.sin(angle) * 4))
        pz = int(round(math.cos(angle) * 4))
        rays.append(((x0, -82, z0), (x1, -82, z1), (x1 + px, -82, z1 + pz)))
    add_tris(link, "RayDiagonals", "crown", "CROWN", rays, 32, 35, 2)


def frustum_tris(r0, dy0, r1, dy1):
    tris = []
    for face in range(SIDES):
        quad = (
            oct_point(face, r0, dy0, "CROWN"),
            oct_point(face + 1, r0, dy0, "CROWN"),
            oct_point(face + 1, r1, dy1, "CROWN"),
            oct_point(face, r1, dy1, "CROWN"),
        )
        tris.extend(quad_tris(quad))
    return tris


def annulus_tris(r_in, r_out, dy):
    tris = []
    for face in range(SIDES):
        quad = (
            oct_point(face, r_in, dy, "CROWN"),
            oct_point(face + 1, r_in, dy, "CROWN"),
            oct_point(face + 1, r_out, dy, "CROWN"),
            oct_point(face, r_out, dy, "CROWN"),
        )
        tris.extend(quad_tris(quad))
    return tris


def oct_point(index, radius, along, space):
    angle = math.radians(22.5 + (index % SIDES) * 45)
    x = int(round(radius * math.cos(angle)))
    z = int(round(radius * math.sin(angle)))
    if space == "SHAFT":
        return (x, z, along)
    return (x, along, z)


def quad_tris(quad):
    a, b, c, d = quad
    return [(a, b, c), (a, c, d)]


def inset_quad(quad, mu, mv):
    return inset_span(quad, mu, 1 - mu, mv, 1 - mv)


def inset_span(quad, u0, u1, v0, v1):
    return (
        rounded(bilerp(quad, u0, v0)),
        rounded(bilerp(quad, u1, v0)),
        rounded(bilerp(quad, u1, v1)),
        rounded(bilerp(quad, u0, v1)),
    )


def bilerp(quad, u, v):
    a, b, c, d = quad

    def lerp(p, q, t):
        return tuple(p[k] + (q[k] - p[k]) * t for k in range(3))

    return lerp(lerp(a, b, u), lerp(d, c, u), v)


def rounded(point):
    return tuple(int(round(value)) for value in point)


def offset_quad(quad, source, dist):
    nx, nz = outward_xz(source)
    return tuple(offset_point(point, nx, nz, dist) for point in quad)


def outward_xz(quad):
    x = sum(point[0] for point in quad) / 4
    z = sum(point[1] for point in quad) / 4
    length = math.hypot(x, z) or 1
    return x / length, z / length


def offset_point(point, nx, nz, dist):
    x, z, t = point
    return (int(round(x + nx * dist)), int(round(z + nz * dist)), t)


# ── Blender objects ───────────────────────────────────────────────────────────


def add_box(link, name, part, space, center, size, start, end, thick):
    mesh = bpy.data.meshes.new(name)
    corners = box_corners(space, center, size)
    verts = [blender_of(*corner) for corner in corners]
    faces = [
        (0, 2, 3, 1),
        (4, 5, 7, 6),
        (0, 1, 5, 4),
        (2, 6, 7, 3),
        (0, 4, 6, 2),
        (1, 3, 7, 5),
    ]
    mesh.from_pydata(verts, [], faces)
    mesh.update()
    obj = object_from(name, mesh, part, space, start, end, thick)
    obj["kind"] = "BOX"
    link(obj)


def box_corners(space, center, size):
    cx, cy, cz = center
    sx, sy, sz = size
    ref_cy = reference_y(space, cy)
    xs = (cx - sx / 2, cx + sx / 2)
    ys = (ref_cy - sy / 2, ref_cy + sy / 2)
    zs = (cz - sz / 2, cz + sz / 2)
    corners = []
    for iy in (0, 1):
        for iz in (0, 1):
            for ix in (0, 1):
                corners.append((xs[ix], ys[iy], zs[iz]))
    return corners


def add_sphere(link, name, part, space, center, radius, detail, start, end, thick):
    ref = reference_center(space, center)
    slices = max(4, min(48, detail))
    stacks = max(2, slices // 2)
    verts, faces = sphere_mesh(ref, radius, slices, stacks)
    mesh = bpy.data.meshes.new(name)
    mesh.from_pydata([blender_of(*vert) for vert in verts], [], faces)
    mesh.update()
    obj = object_from(name, mesh, part, space, start, end, thick)
    obj["kind"] = "SPHERE"
    obj["detail"] = detail
    obj["radius"] = radius
    link(obj)


def sphere_mesh(center, radius, slices, stacks):
    def at(i, j):
        phi = (i / stacks) * math.pi
        ring = math.sin(phi)
        theta = (j / slices) * math.pi * 2
        return (
            center[0] + ring * math.cos(theta) * radius,
            center[1] - math.cos(phi) * radius,
            center[2] + ring * math.sin(theta) * radius,
        )

    verts = [at(0, 0)]
    for i in range(1, stacks):
        for j in range(slices):
            verts.append(at(i, j))
    verts.append(at(stacks, 0))

    def index(i, j):
        if i <= 0:
            return 0
        if i >= stacks:
            return len(verts) - 1
        return 1 + (i - 1) * slices + (j % slices)

    faces = []
    for j in range(slices):
        faces.append((index(0, j), index(1, j + 1), index(1, j)))
    for i in range(1, stacks - 1):
        for j in range(slices):
            faces.append((index(i, j), index(i + 1, j), index(i + 1, j + 1)))
            faces.append((index(i, j), index(i + 1, j + 1), index(i, j + 1)))
    for j in range(slices):
        faces.append((index(stacks - 1, j), index(stacks, j), index(stacks - 1, j + 1)))
    return verts, faces


def add_tris(link, name, part, space, tris, start, end, thick):
    mesh = bpy.data.meshes.new(name)
    verts = []
    faces = []
    index_of = {}
    shaft_t = []

    def vid(point):
        if point not in index_of:
            index_of[point] = len(verts)
            ref = reference_point(space, point)
            verts.append(blender_of(*ref))
            if space == "SHAFT":
                shaft_t.append(int(point[2]))
        return index_of[point]

    for tri in tris:
        if len(set(tri)) < 3:
            continue
        faces.append((vid(tri[0]), vid(tri[1]), vid(tri[2])))
    mesh.from_pydata(verts, [], faces)
    mesh.update()
    if space == "SHAFT":
        attr = mesh.attributes.new("shaft_t", "INT", "POINT")
        for index, t in enumerate(shaft_t):
            attr.data[index].value = t
    obj = object_from(name, mesh, part, space, start, end, thick)
    obj["kind"] = "MESH"
    link(obj)


def object_from(name, mesh, part, space, start, end, thick):
    obj = bpy.data.objects.new(name, mesh)
    obj["part"] = part
    obj["space"] = space
    obj["t0"] = start
    obj["t1"] = end
    obj["thick"] = thick
    obj["kind"] = "MESH"
    return obj


def reference_center(space, center):
    x, y, z = center
    return (x, reference_y(space, y), z)


def reference_point(space, point):
    if space == "SHAFT":
        x, z, t = point
        return (x, BOTTOM - t * HEIGHT0 // 1000, z)
    if space == "CROWN":
        x, dy, z = point
        return (x, TOP0 + dy, z)
    return point


def reference_y(space, y):
    if space == "CROWN":
        return TOP0 + y
    if space == "SHAFT":
        raise RuntimeError("a shaft box has no single reference y")
    return y


def blender_of(x, y, z):
    return (float(x), float(z), float(-y))


# ── Export: Blender scene → draw program ──────────────────────────────────────


PARTS = [
    ("stones", None),
    ("entrance", None),
    ("finials", None),
    ("shaft", "bottom: Int, height: Int"),
    ("crown", "top: Int"),
]


def export_program(scene, col, order):
    by_name = {obj.name: obj for obj in col.objects if obj.type == "MESH"}
    grouped = {name: [] for name, _params in PARTS}
    for name in order:
        obj = by_name.get(name)
        if obj is None:
            continue
        grouped[obj["part"]].append(obj)

    bbox = {"rise0": fresh_bounds(), "riseMax": fresh_bounds(), "paths": 0}
    bottom = int(scene["beacon_bottom"])
    height0 = int(scene["beacon_height0"])
    rise = int(scene["beacon_rise"])
    blocks = [
        "fn sp(x: Int, z: Int, t: Int, bottom: Int, height: Int) -> Point3 {",
        "  Point3(x, bottom - t * height / 1000, z)",
        "}",
        "",
        "fn draw(shape_slider: Int) -> List(Path) {",
        f"  let rise = shape_slider * {rise}",
        f"  let height = {height0} + rise",
        f"  let bottom = {bottom}",
        "  let top = bottom - height",
        "  list.flatten([",
        "    stones(),",
        "    entrance(),",
        "    finials(),",
        "    shaft(bottom, height),",
        "    crown(top),",
        "  ])",
        "}",
        "",
    ]
    for part, params in PARTS:
        body = []
        for obj in grouped[part]:
            lines = export_object(obj, bottom, height0, bbox)
            if not lines:
                continue
            body.append(f"// {obj.name}")
            body.extend(lines)
            bbox["paths"] += len(lines)
        signature = f"fn {part}()" if params is None else f"fn {part}({params})"
        blocks.append(f"{signature} -> List(Path) {{")
        blocks.append("  [")
        blocks.extend(f"    {line}" for line in body)
        blocks.append("  ]")
        blocks.append("}")
        blocks.append("")
    return "\n".join(blocks).rstrip() + "\n", bbox


def export_object(obj, bottom, height0, bbox):
    kind = obj["kind"]
    space = obj["space"]
    start = int(obj["t0"])
    end = int(obj["t1"])
    thick = int(obj["thick"])
    if kind == "BOX":
        return [export_box(obj, space, start, end, thick, bottom, height0, bbox)]
    if kind == "SPHERE":
        return [export_sphere(obj, space, start, end, thick, bottom, height0, bbox)]
    return export_mesh(obj, space, start, end, thick, bottom, height0, bbox)


def export_box(obj, space, start, end, thick, bottom, height0, bbox):
    xs, ys, zs = extents(obj)
    size = (span(xs), span(ys), span(zs))
    center = coded_center(mid(xs), mid(ys), mid(zs), space, bottom, height0)
    note_box(center, size, space, bottom, height0, bbox)
    point = point_expr(center, space, bottom, height0)
    sx, sy, sz = size
    shape = f"Box({point}, Point3({sx}, {sy}, {sz}))"
    return f"Path({painted(shape, obj.name)}, {start}, {end}, {thick}),"


def export_sphere(obj, space, start, end, thick, bottom, height0, bbox):
    center, radius = measure_sphere(obj)
    detail = int(obj["detail"])
    if abs(radius - int(obj["radius"])) > 0.75:
        raise RuntimeError(f"{obj.name} radius {radius} != {obj['radius']}")
    radius = int(round(radius))
    center = coded_center(center[0], center[1], center[2], space, bottom, height0)
    note_sphere(center, radius, space, bottom, height0, bbox)
    point = point_expr(center, space, bottom, height0)
    shape = f"Sphere({point}, {radius}, {detail})"
    return f"Path({painted(shape, obj.name)}, {start}, {end}, {thick}),"


def export_mesh(obj, space, start, end, thick, bottom, height0, bbox):
    mesh = obj.data
    shaft_t = None
    if space == "SHAFT":
        shaft_t = mesh.attributes["shaft_t"]
    lines = []
    for poly in mesh.polygons:
        if len(poly.vertices) != 3:
            raise RuntimeError(f"{obj.name} has a face that is not a triangle")
        points = []
        for index in poly.vertices:
            co = obj.matrix_world @ mesh.vertices[index].co
            app = app_of(co)
            if space == "SHAFT":
                t = int(shaft_t.data[index].value)
                expect = bottom - t * height0 // 1000
                if abs(app[1] - expect) > 0.6:
                    raise RuntimeError(
                        f"{obj.name} vertex y {app[1]} != shaft t {t} -> {expect}"
                    )
                points.append((int(round(app[0])), int(round(app[2])), t))
            elif space == "CROWN":
                dy = int(round(app[1] - (bottom - height0)))
                points.append((int(round(app[0])), dy, int(round(app[2]))))
            else:
                points.append(
                    (int(round(app[0])), int(round(app[1])), int(round(app[2])))
                )
        if len(set(points)) < 3:
            continue
        for point in points:
            note_coded_point(point, space, bottom, height0, bbox)
        shape = "Triangle(" + ", ".join(
            point_expr(p, space, bottom, height0) for p in points
        ) + ")"
        lines.append(
            f"Path({painted(shape, obj.name)}, {start}, {end}, {thick}),"
        )
    return lines


def measure_sphere(obj):
    mesh = obj.data
    apps = [app_of(obj.matrix_world @ vert.co) for vert in mesh.vertices]
    count = len(apps)
    center = (
        sum(point[0] for point in apps) / count,
        sum(point[1] for point in apps) / count,
        sum(point[2] for point in apps) / count,
    )
    radius = max(math.dist(point, center) for point in apps)
    return (
        (int(round(center[0])), int(round(center[1])), int(round(center[2]))),
        radius,
    )


def extents(obj):
    apps = [app_of(obj.matrix_world @ vert.co) for vert in obj.data.vertices]
    return (
        [point[0] for point in apps],
        [point[1] for point in apps],
        [point[2] for point in apps],
    )


def span(values):
    return int(round(max(values) - min(values)))


def mid(values):
    return int(round((max(values) + min(values)) / 2))


def app_of(co):
    return (co.x, -co.z, co.y)


def point_expr(point, space, _bottom, _height0):
    if space == "SHAFT":
        x, z, t = point
        return f"sp({x}, {z}, {t}, bottom, height)"
    if space == "CROWN":
        x, dy, z = point
        return f"Point3({x}, {y_expr(dy)}, {z})"
    x, y, z = point
    return f"Point3({x}, {y}, {z})"


def y_expr(dy):
    if dy == 0:
        return "top"
    if dy < 0:
        return f"top - {-dy}"
    return f"top + {dy}"


def note_box(center, size, space, bottom, height0, bbox):
    hx, hy, hz = size[0] / 2, size[1] / 2, size[2] / 2
    cx, cy, cz = center
    for x in (cx - hx, cx + hx):
        for y in (cy - hy, cy + hy):
            for z in (cz - hz, cz + hz):
                note_coded_point((x, y, z), space, bottom, height0, bbox)


def coded_center(x, y, z, space, bottom, height0):
    if space == "CROWN":
        return (x, y - (bottom - height0), z)
    return (x, y, z)


def note_sphere(center, radius, space, bottom, height0, bbox):
    x, y, z = center
    for dx, dy, dz in (
        (radius, 0, 0),
        (-radius, 0, 0),
        (0, radius, 0),
        (0, -radius, 0),
        (0, 0, radius),
        (0, 0, -radius),
    ):
        note_coded_point((x + dx, y + dy, z + dz), space, bottom, height0, bbox)


def note_coded_point(point, space, bottom, height0, bbox):
    if space == "SHAFT":
        x, z, t = point
        for height, key in ((height0, "rise0"), (height0 + 100 * RISE, "riseMax")):
            y = bottom - t * height / 1000
            include(bbox[key], x, y, z)
        return
    if space == "CROWN":
        x, dy, z = point
        for height, key in ((height0, "rise0"), (height0 + 100 * RISE, "riseMax")):
            y = (bottom - height) + dy
            include(bbox[key], x, y, z)
        return
    include(bbox["rise0"], *point)
    include(bbox["riseMax"], *point)


def fresh_bounds():
    return [math.inf, math.inf, math.inf, -math.inf, -math.inf, -math.inf]


def include(bounds, x, y, z):
    bounds[0] = min(bounds[0], x)
    bounds[1] = min(bounds[1], y)
    bounds[2] = min(bounds[2], z)
    bounds[3] = max(bounds[3], x)
    bounds[4] = max(bounds[4], y)
    bounds[5] = max(bounds[5], z)


def guard_bbox(bbox):
    for key in ("rise0", "riseMax"):
        limits = bbox[key]
        for value in limits:
            if abs(value) > 490:
                raise RuntimeError(f"{key} leaves the 1000-unit box: {limits}")


# ── Scene, renders, examples ──────────────────────────────────────────────────


def aim_camera(name, location, target):
    data = bpy.data.cameras.new(name)
    data.sensor_fit = "VERTICAL"
    data.angle = math.radians(50)
    data.clip_start = 10
    data.clip_end = 8000
    obj = bpy.data.objects.new(name, data)
    bpy.context.scene.collection.objects.link(obj)
    obj.location = location
    direction = mathutils.Vector(target) - mathutils.Vector(location)
    obj.rotation_euler = direction.to_track_quat("-Z", "Y").to_euler()
    return obj


def add_world_and_sun(scene):
    world = bpy.data.worlds.new("Night")
    scene.world = world
    world.use_nodes = True
    background = world.node_tree.nodes.get("Background")
    color = (0x24 / 255, 0x0D / 255, 0, 1)
    if background:
        background.inputs[0].default_value = color
        background.inputs[1].default_value = 1
    sun_data = bpy.data.lights.new("Sun", "SUN")
    sun_data.energy = 4
    sun = bpy.data.objects.new("Sun", sun_data)
    scene.collection.objects.link(sun)
    sun.location = (300, -200, 500)
    direction = mathutils.Vector((0, 0, 0)) - sun.location
    sun.rotation_euler = direction.to_track_quat("-Z", "Y").to_euler()
    material = bpy.data.materials.new("Sodium")
    material.use_nodes = True
    nodes = material.node_tree.nodes
    links = material.node_tree.links
    nodes.clear()
    output = nodes.new("ShaderNodeOutputMaterial")
    shader = nodes.new("ShaderNodeBsdfPrincipled")
    orange = (1.0, 0.514, 0.0, 1.0)
    shader.inputs["Base Color"].default_value = orange
    shader.inputs["Roughness"].default_value = 0.4
    emission = shader.inputs.get("Emission Color") or shader.inputs.get("Emission")
    if emission:
        emission.default_value = orange
    strength = shader.inputs.get("Emission Strength")
    if strength:
        strength.default_value = 0.35
    links.new(shader.outputs["BSDF"], output.inputs["Surface"])
    for obj in scene.objects:
        if obj.type == "MESH":
            obj.data.materials.append(material)


def render_previews(scene):
    scene.render.resolution_x = 1200
    scene.render.resolution_y = 1200
    scene.render.resolution_percentage = 100
    engines = bpy.types.RenderSettings.bl_rna.properties["engine"].enum_items.keys()
    engine = "BLENDER_WORKBENCH" if "BLENDER_WORKBENCH" in engines else engines[0]
    scene.render.engine = engine
    shading = scene.display.shading
    shading.type = "WIREFRAME"
    shading.color_type = "OBJECT"
    if hasattr(shading, "background_type"):
        shading.background_type = "WORLD"
    if hasattr(shading, "show_cavity"):
        shading.show_cavity = False
    shots = [
        ("Iso", "iso-wire.png"),
        ("Beauty", "beauty-wire.png"),
        ("Front", "front-wire.png"),
    ]
    for camera_name, filename in shots:
        scene.camera = bpy.data.objects[camera_name]
        scene.render.filepath = os.path.join(PREVIEW, filename)
        bpy.ops.render.render(write_still=True)
        print("rendered", scene.render.filepath)


def splice_examples(program):
    if '"' in program or "\\" in program:
        raise RuntimeError("generated program has a quote or a backslash")
    with open(EXAMPLES, "r", newline="") as handle:
        text = handle.read()
    marker = '    "beacon",'
    start = text.find(marker)
    if start < 0:
        raise RuntimeError("beacon example not found in examples.gleam")
    newline = "\r\n" if "\r\n" in text else "\n"
    entry = (
        f'    "beacon",{newline}'
        f'    "{program}",{newline}'
        f"  ),{newline}"
        f"]{newline}"
    )
    if newline != "\n":
        entry = entry.replace("\n", newline)
    with open(EXAMPLES, "w", newline="") as handle:
        handle.write(text[:start] + entry)


if __name__ == "__main__":
    main()
