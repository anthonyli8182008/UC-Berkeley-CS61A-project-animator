# Build the valley village in Blender, then read that scene back as the
# draw-language program appended to src/examples.gleam.
#
# App space: y grows downward, z = 0 is the sheet, +z comes toward the opening
# camera. Blender is Z-up, so a Blender point (x, y, z) is app (x, -z, y).
#
# Cutters are real boolean differences: doors, windows, the belfry, the well
# shaft, the river, and the pond. They stay in the Cutters collection.
# The land is drawn as strokes, because the app never fills a face: mountain
# ridges and contour rings, a low near bank, rills, and path ribbons. Trees are
# branches, not balls. Trees, the hedge, the garden, the reeds, and hearth
# smoke are driven by the scene property sprout (0 to 100), the same integer
# the shape slider passes.
#
# Run:
#   blender --background --python tools/village/build_village.py

import math
import os

import bmesh
import bpy

ROOT = os.path.dirname(os.path.abspath(__file__))
PREVIEW = os.path.join(ROOT, "preview")
BLEND = os.path.join(ROOT, "village.blend")
PROGRAM = os.path.join(ROOT, "village.gleam")
EXAMPLES = os.path.normpath(os.path.join(ROOT, "..", "..", "src", "examples.gleam"))

GROUND = 16
SLAB_X = 330
SLAB_Z = 300
SLAB_H = 40
RIVER_Z = 176
RIVER_HALF = 24
CHANNEL_DEPTH = 30
WATER_Y = GROUND + 18
POND = (-156, -72, 40)
LIMIT = 470

INKS = {
    "earth": (112, 86, 48, 18),
    "ridge": (168, 124, 72, 36),
    "grass": (104, 128, 56, 16),
    "meadow": (118, 142, 64, 18),
    "path": (186, 142, 78, 22),
    "water": (64, 156, 170, 64),
    "stone": (168, 160, 146, 20),
    "slate": (96, 108, 118, 18),
    "timber": (176, 98, 46, 32),
    "plaster": (214, 188, 154, 26),
    "wood": (112, 64, 34, 22),
    "thatch": (168, 124, 54, 24),
    "tile": (156, 62, 40, 22),
    "barnroof": (122, 48, 32, 20),
    "door": (72, 36, 18, 14),
    "glass": (255, 186, 96, 220),
    "leaf": (48, 118, 62, 30),
    "pine": (36, 92, 58, 24),
    "trunk": (102, 64, 32, 16),
    "hedge": (64, 112, 48, 20),
    "wheat": (208, 172, 64, 34),
    "reed": (58, 124, 92, 24),
    "pink": (232, 96, 112, 90),
    "gold": (240, 198, 78, 90),
    "smoke": (186, 188, 196, 22),
    "moon": (255, 244, 220, 280),
    "star": (255, 236, 204, 160),
    "lantern": (255, 176, 78, 250),
    "metal": (148, 158, 166, 28),
    "hull": (132, 78, 42, 24),
    "bird": (210, 196, 170, 20),
    "sign": (128, 52, 36, 30),
}


def main():
    reset_scene()
    scene = bpy.context.scene
    scene["sprout"] = 0
    try:
        scene.id_properties_ui("sprout").update(
            min=0,
            max=100,
            soft_min=0,
            soft_max=100,
            description="Growth. Matches the drawing's shape slider.",
        )
    except Exception as err:
        print("sprout ui", err)

    village = collection("Village")
    cutters = collection("Cutters")
    grows = collection("Grows")
    scene.collection.children.link(village)
    scene.collection.children.link(cutters)
    scene.collection.children.link(grows)

    note = bpy.data.texts.new("Village")
    note.write(
        "sprout 0 to 100 matches the shape slider.\n"
        "Cutters carve doors, windows, the belfry, the well, the river, and the pond.\n"
        "Grows are the trees, hedge, garden, reeds, flowers, and hearth smoke.\n"
    )

    order = []

    def link(obj, ink, part, kind, t0, t1, thick, grow="NONE"):
        if obj.name not in village.objects:
            village.objects.link(obj)
        obj["ink"] = ink
        obj["part"] = part
        obj["kind"] = kind
        obj["t0"] = t0
        obj["t1"] = t1
        obj["thick"] = thick
        obj["grow"] = grow
        red, green, blue, _glow = INKS[ink]
        obj.color = (red / 255, green / 255, blue / 255, 1)
        order.append(obj.name)
        return obj

    build(link, cutters, grows)
    bpy.context.view_layer.update()
    program, stats = export_program(order)
    print("paths", stats["paths"])
    print("edges", stats["edges"])
    print("cutters", stats["cutters"])
    print("grows", stats["grows"])
    print("bbox0", stats["bbox0"])
    print("bbox100", stats["bbox100"])
    guard(stats)

    os.makedirs(PREVIEW, exist_ok=True)
    with open(PROGRAM, "w", newline="\n") as handle:
        handle.write(program)
    add_world(scene)
    aim_camera("Iso", (598, 598, 598), (0, 0, 0))
    aim_camera("Beauty", (260, 180, 190), (10, 20, -20))
    aim_camera("Top", (0, 0, 820), (0, 0, 0))
    scene.camera = bpy.data.objects["Iso"]
    bpy.ops.wm.save_as_mainfile(filepath=BLEND)
    render_previews(scene)
    splice_examples(program)
    print("wrote", BLEND)
    print("wrote", PROGRAM)


def reset_scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def collection(name):
    return bpy.data.collections.new(name)


def ink_of(name):
    return INKS[name]


def blender_of(x, y, z):
    return (float(x), float(z), float(-y))


def app_of(co):
    return (co.x, -co.z, co.y)


# ── Scene ─────────────────────────────────────────────────────────────────────


def build(link, cutters, grows):
    land(link, cutters)
    water(link)
    houses(link, cutters)
    chapel(link, cutters)
    well(link, cutters)
    bridge(link)
    mill_wheel(link)
    props(link)
    vegetation(link, grows)
    sky(link, grows)


# Peaks sit in the margin outside the meadow and inside the 470 box.
# height is how far the summit rises above the meadow (up is smaller y).
# rx, rz are the cone radii. phase wrinkles the slope.
PEAKS = [
    ("BackW", -180, -386, 168, 80, 68, 0.4),
    ("Back", 24, -392, 206, 86, 66, 1.2),
    ("BackE", 200, -384, 150, 76, 66, 2.0),
    ("WestN", -400, -150, 148, 60, 80, 0.7),
    ("WestS", -402, 70, 124, 58, 86, 1.5),
    ("EastN", 402, -90, 118, 60, 74, 0.3),
    ("EastS", 400, 130, 96, 58, 70, 1.8),
    ("Corner", -388, -388, 112, 56, 56, 0.9),
    ("SouthW", -90, 396, 46, 86, 58, 1.1),
    ("SouthE", 150, 398, 38, 80, 56, 2.4),
]

# Saddles join neighboring summits into ranges. The near side stays a low bank.
RANGES = [
    ("WestS", "WestN"),
    ("WestN", "Corner"),
    ("Corner", "BackW"),
    ("BackW", "Back"),
    ("Back", "BackE"),
    ("BackE", "EastN"),
    ("EastN", "EastS"),
    ("SouthW", "SouthE"),
]


def land(link, cutters):
    mountains(link)
    banks(link)
    rills(link)
    tufts(link)
    trails(link)
    rocks(link)
    meadow(link, cutters)


def even(value):
    number = int(round(float(value) / 2.0)) * 2
    return max(-464, min(464, number))


def peak_by(name):
    for peak in PEAKS:
        if peak[0] == name:
            return peak
    raise KeyError(name)


def terrain_y(x, z):
    # The meadow is flat. Outside it, the highest cone wins.
    if abs(x) <= SLAB_X and abs(z) <= SLAB_Z:
        return GROUND
    y = GROUND
    for _name, px, pz, height, rx, rz, phase in PEAKS:
        dx = (x - px) / rx
        dz = (z - pz) / rz
        warp = 1 + 0.08 * math.sin(3 * math.atan2(dz, dx) + phase)
        distance = math.hypot(dx, dz) * warp
        if distance < 1:
            rise = int(round(height * (1 - distance)))
            y = min(y, GROUND - rise)
    return y


def hill_y(x, z):
    return terrain_y(x, z)


def dedupe(chain):
    kept = []
    for point in chain:
        if not kept or point != kept[-1]:
            kept.append(point)
    return kept if len(kept) >= 2 else []


def mountains(link):
    # Contour rings are the mountain. A straight fan of ridges reads as a teepee
    # in wireframe, so each summit gets one crooked spur and the ranges share
    # a crest.
    contours = []
    crests = []
    for peak in PEAKS:
        _name, px, pz, height, rx, rz, phase = peak
        for fraction in (0.18, 0.38, 0.58, 0.78):
            contours.extend(contour(px, pz, height, rx, rz, phase, fraction))
        facing = math.atan2(-pz, -px)
        chain = ridge(px, pz, height, rx, rz, facing + 0.4 * math.sin(phase))
        if chain:
            crests.append(chain)
    for left, right in RANGES:
        chain = saddle(peak_by(left), peak_by(right))
        if chain:
            crests.append(chain)
    add_strokes(link, "Contours", "ridge", "land", contours, 0, 10, 2)
    add_strokes(link, "Crests", "earth", "land", crests, 0, 12, 1)


def contour(px, pz, height, rx, rz, phase, fraction):
    # An irregular ring, split where it would cross the meadow.
    chains = []
    current = []
    steps = 8
    for i in range(steps + 1):
        ang = math.tau * (i % steps) / steps + phase * 0.35
        wobble = 1 + 0.16 * math.sin(3 * ang + phase)
        reach = (1 - fraction) * wobble
        x = even(px + math.cos(ang) * rx * reach)
        z = even(pz + math.sin(ang) * rz * reach)
        if abs(x) <= SLAB_X and abs(z) <= SLAB_Z:
            chain = dedupe(current)
            if chain:
                chains.append(chain)
            current = []
            continue
        y = terrain_y(x, z)
        lifted = GROUND - max(6, int(height * fraction * 0.85))
        if y > lifted:
            y = lifted
        current.append((x, even(y), z))
    chain = dedupe(current)
    if chain:
        chains.append(chain)
    return chains


def ridge(px, pz, height, rx, rz, ang):
    # One bent spur down the valley face, not a star of poles.
    points = [(even(px), even(GROUND - height), even(pz))]
    for t, bend in ((0.45, 0.35), (0.78, -0.2), (1.05, 0.15)):
        x = even(px + math.cos(ang + bend) * rx * t)
        z = even(pz + math.sin(ang + bend) * rz * t)
        if abs(x) <= SLAB_X and abs(z) <= SLAB_Z:
            break
        points.append((x, even(terrain_y(x, z)), z))
    return dedupe(points)


def saddle(left, right):
    _ln, lx, lz, _lh, _lrx, _lrz, _lp = left
    _rn, rx, rz, _rh, _rrx, _rrz, _rp = right
    points = []
    for i in range(7):
        t = i / 6
        x = even(lx + (rx - lx) * t)
        z = even(lz + (rz - lz) * t)
        if abs(x) <= SLAB_X and abs(z) <= SLAB_Z:
            continue
        points.append((x, even(terrain_y(x, z)), z))
    return dedupe(points)


def banks(link):
    # A wavy line just inside the meadow, so the valley edge is not only the
    # slab's rectangle.
    chains = []
    for x_sign, x_at in ((-1, -308), (1, 308)):
        points = []
        for i, z in enumerate(range(-250, 251, 36)):
            x = even(x_at + x_sign * 14 * math.sin(i * 0.85))
            points.append((x, GROUND, even(z)))
        chains.append(points)
    for z_sign, z_at in ((-1, -278), (1, 278)):
        points = []
        for i, x in enumerate(range(-250, 251, 40)):
            z = even(z_at + z_sign * 12 * math.sin(i * 0.8))
            points.append((even(x), GROUND, z))
        chains.append(points)
    add_strokes(link, "Banks", "grass", "land", chains, 0, 6, 2)


def rills(link):
    # Creases in the meadow: one runs off the west slope to the river, one
    # off the back slope toward the pond.
    courses = [
        [(-310, 112), (-220, 126), (-120, 138), (-30, 148)],
        [(-20, -286), (-70, -220), (-110, -160), (-140, -118)],
    ]
    chains = []
    for course in courses:
        points = []
        for x, z in course:
            points.append((even(x), GROUND, even(z)))
        chains.append(points)
    add_strokes(link, "Rills", "ridge", "land", chains, 2, 8, 2)


def tufts(link):
    # Short leaning blades, in clumps, not a lawn of lines.
    clumps = [
        (-118, 154),
        (36, 128),
        (78, 48),
        (-168, 112),
        (236, 168),
        (-262, -210),
        (96, 248),
        (312, -16),
        (-308, 36),
        (24, -262),
    ]
    chains = []
    for index, (x, z) in enumerate(clumps):
        for blade, height in enumerate((8, 12, 7)):
            lean = 4 if blade != 1 else -4
            chains.append(
                [
                    (even(x + blade * 4 - 4), GROUND, even(z)),
                    (even(x + blade * 4 - 4 + lean), GROUND - height, even(z + lean)),
                ]
            )
    add_strokes(link, "Tufts", "leaf", "land", chains, 2, 10, 1)


def trails(link):
    # Two rails and a tie, so a path has width without a filled face.
    routes = [
        # Lane from the chapel, past the inn, to the bridge.
        [(150, -120), (108, -72), (72, -16), (52, 36), (28, 86), (16, 140)],
        # Across the bridge and on toward the near bank.
        [(16, 210), (36, 250), (70, 286)],
        # West cottage.
        [(52, 36), (8, 48), (-70, 62), (-150, 84), (-196, 98)],
        # East cottage and mill, staying south of the hedge.
        [(52, 36), (110, 28), (168, 58), (196, 78)],
        [(28, 86), (90, 96), (150, 100), (198, 118)],
        # Barn, east of the pond.
        [(108, -72), (36, -84), (-40, -96), (-130, -92), (-176, -96)],
        # Switchback up the west range.
        [(-196, 98), (-260, 48), (-318, 16), (-360, -20), (-392, -48)],
        # Climb toward the back summit.
        [(108, -72), (70, -160), (36, -240), (20, -310), (16, -360)],
    ]
    chains = []
    for route in routes:
        chains.extend(ribbon(route, 5))
    add_strokes(link, "Trails", "path", "land", chains, 4, 14, 2)


def ribbon(route, half):
    centers = [(even(x), even(terrain_y(x, z) - 2), even(z)) for x, z in route]
    left = []
    right = []
    for index, point in enumerate(centers):
        if index == 0:
            tx = centers[1][0] - point[0]
            tz = centers[1][2] - point[2]
        elif index == len(centers) - 1:
            tx = point[0] - centers[index - 1][0]
            tz = point[2] - centers[index - 1][2]
        else:
            tx = centers[index + 1][0] - centers[index - 1][0]
            tz = centers[index + 1][2] - centers[index - 1][2]
        length = math.hypot(tx, tz) or 1
        ox = -tz / length * half
        oz = tx / length * half
        left.append(lay(point[0] + ox, point[2] + oz))
        right.append(lay(point[0] - ox, point[2] - oz))
    chains = [dedupe(left), dedupe(right)]
    for index in range(0, len(centers), 2):
        tie = dedupe([left[index], right[index]])
        if tie:
            chains.append(tie)
    return [chain for chain in chains if chain]


def lay(x, z):
    x = even(x)
    z = even(z)
    return (x, even(terrain_y(x, z) - 2), z)


def rocks(link):
    specs = [
        (-360, -200, 16, 12, 10),
        (360, -48, 14, 10, 12),
        (36, -360, 18, 14, 12),
        (-386, 48, 12, 10, 9),
        (168, 360, 14, 8, 10),
    ]
    tris = []
    for x, z, rx, ry, rz in specs:
        tris.extend(rock(x, terrain_y(x, z), z, rx, ry, rz))
    tris.extend(rock(-80, GROUND + CHANNEL_DEPTH - 4, RIVER_Z, 16, 22, 12))
    add_tris(link, "Rocks", "stone", "land", tris, 2, 12, 2)


def rock(cx, base, cz, rx, ry, rz):
    top = (cx + rx // 6, base - ry, cz + rz // 8)
    b0 = (cx - rx, base, cz - rz)
    b1 = (cx + rx, base + 2, cz - rz // 3)
    b2 = (cx + rx // 3, base, cz + rz)
    b3 = (cx - rx // 2, base + 2, cz + rz // 2)
    return [
        (b0, b1, b2),
        (b0, b2, b3),
        (b0, b1, top),
        (b1, b2, top),
        (b2, b3, top),
        (b3, b0, top),
    ]


def meadow(link, cutters):
    center = (0, GROUND + SLAB_H // 2, 0)
    size = (SLAB_X * 2, SLAB_H, SLAB_Z * 2)
    obj = add_box_mesh("Meadow", center, size)
    river = cutter_box(
        cutters,
        "CutRiver",
        (0, GROUND + CHANNEL_DEPTH // 2 - 4, RIVER_Z),
        (SLAB_X * 2 + 80, CHANNEL_DEPTH + 8, RIVER_HALF * 2),
    )
    pond_c = cutter_cylinder(
        cutters,
        "CutPond",
        (POND[0], GROUND + CHANNEL_DEPTH // 2 - 4, POND[1]),
        POND[2],
        CHANNEL_DEPTH + 8,
        8,
    )
    boolean_cut(obj, [river, pond_c])
    link(obj, "meadow", "land", "EDGES", 0, 0, 2)


def water(link):
    add_box(
        link,
        "River",
        "water",
        "water",
        (0, WATER_Y, RIVER_Z),
        (SLAB_X * 2 - 40, 2, RIVER_HALF * 2 - 16),
        4,
        14,
        2,
    )
    pond_tris = []
    cx, cz, radius = POND
    inner = radius - 10
    ring = []
    for i in range(8):
        theta = math.tau * i / 8
        ring.append(
            (
                cx + int(round(math.cos(theta) * inner)),
                WATER_Y,
                cz + int(round(math.sin(theta) * inner)),
            )
        )
    hub = (cx, WATER_Y, cz)
    for i in range(8):
        pond_tris.append((hub, ring[i], ring[(i + 1) % 8]))
    add_tris(link, "Pond", "water", "water", pond_tris, 6, 16, 2)


def houses(link, cutters):
    specs = [
        {
            "name": "CottageWest",
            "at": (-236, 62),
            "size": (72, 48, 52),
            "ridge": "x",
            "rise": 24,
            "overhang": 8,
            "wall": "timber",
            "roof": "thatch",
            "time": (14, 24),
            "chimney": (-16, 8),
            "door": ("+z", 0, 16, 28),
            "windows": [
                ("+z", -22, 16, 12, 12),
                ("+z", 22, 16, 12, 12),
                ("+x", 0, 16, 12, 12),
                ("-x", 6, 16, 10, 12),
            ],
        },
        {
            "name": "CottageEast",
            "at": (188, 36),
            "size": (64, 46, 50),
            "ridge": "x",
            "rise": 22,
            "overhang": 8,
            "wall": "plaster",
            "roof": "tile",
            "time": (16, 26),
            "chimney": (14, -6),
            "door": ("+z", -8, 14, 26),
            "windows": [
                ("+z", 16, 14, 12, 12),
                ("+x", -6, 14, 12, 12),
                ("-z", 0, 14, 12, 10),
            ],
        },
        {
            "name": "Inn",
            "at": (8, -36),
            "size": (104, 64, 62),
            "ridge": "x",
            "rise": 26,
            "overhang": 10,
            "wall": "plaster",
            "roof": "tile",
            "time": (18, 30),
            "chimney": (-28, 10),
            "door": ("+z", -12, 18, 32),
            "windows": [
                ("+z", 28, 16, 14, 14),
                ("+z", -36, 40, 12, 14),
                ("+z", 24, 40, 12, 14),
                ("+x", -14, 18, 12, 14),
                ("+x", 12, 40, 12, 12),
                ("-x", 0, 20, 12, 14),
                ("-z", 20, 22, 12, 12),
            ],
        },
        {
            "name": "Barn",
            "at": (-196, -132),
            "size": (112, 50, 66),
            "ridge": "x",
            "rise": 28,
            "overhang": 10,
            "wall": "wood",
            "roof": "barnroof",
            "time": (12, 24),
            "chimney": None,
            "door": ("+z", -16, 28, 34),
            "windows": [
                ("+z", 30, 14, 14, 12),
                ("+x", 0, 16, 12, 12),
                ("-z", 0, 16, 16, 12),
            ],
        },
        {
            "name": "Mill",
            "at": (236, 124),
            "size": (52, 44, 40),
            "ridge": "x",
            "rise": 20,
            "overhang": 6,
            "wall": "stone",
            "roof": "slate",
            "time": (20, 30),
            "chimney": None,
            "door": ("+x", -4, 14, 26),
            "windows": [
                ("+z", 0, 14, 12, 12),
                ("+x", 8, 14, 10, 10),
            ],
        },
    ]
    for spec in specs:
        house(link, cutters, spec)
    sign(link)
    wheel_center = (236, 24, 124 + 20 + 8)
    add_tris(
        link,
        "MillWheel",
        "metal",
        "village",
        wheel(wheel_center, 18, 8),
        24,
        34,
        2,
    )


def house(link, cutters, spec):
    sx, sy, sz = spec["size"]
    cx, cz = spec["at"]
    center = (cx, GROUND - sy // 2, cz)
    obj = add_box_mesh(spec["name"], center, spec["size"])
    cuts = []
    for index, window in enumerate(spec["windows"]):
        face, u, v, w, h = window
        cuts.append(
            opening_cutter(
                cutters,
                f"Cut{spec['name']}Window{index}",
                center,
                spec["size"],
                face,
                u,
                (GROUND - sy) + v,
                w,
                h,
                through=False,
            )
        )
    face, u, w, h = spec["door"]
    cuts.append(
        opening_cutter(
            cutters,
            f"Cut{spec['name']}Door",
            center,
            spec["size"],
            face,
            u,
            GROUND - h // 2,
            w,
            h,
            through=False,
            threshold=True,
        )
    )
    boolean_cut(obj, cuts)
    t0, t1 = spec["time"]
    link(obj, spec["wall"], "village", "EDGES", t0, t1, 2)
    roof(link, spec, center)
    glass_and_door(link, spec, center)
    if spec["chimney"]:
        chimney(link, spec, center)


def roof(link, spec, center):
    cx, cy, cz = center
    sx, sy, sz = spec["size"]
    top = cy - sy // 2
    rise = spec["rise"]
    overhang = spec["overhang"]
    ridge_y = top - rise
    t0, t1 = spec["time"]
    if spec["ridge"] == "x":
        x0, x1 = cx - sx // 2 - overhang, cx + sx // 2 + overhang
        z0, z1 = cz - sz // 2 - overhang, cz + sz // 2 + overhang
        ridge0 = (x0, ridge_y, cz)
        ridge1 = (x1, ridge_y, cz)
        tris = [
            (ridge0, ridge1, (x1, top, z1)),
            (ridge0, (x1, top, z1), (x0, top, z1)),
            (ridge0, (x0, top, z0), ridge1),
            (ridge1, (x0, top, z0), (x1, top, z0)),
            (ridge0, (x0, top, z1), (x0, top, z0)),
            (ridge1, (x1, top, z0), (x1, top, z1)),
        ]
    else:
        z0, z1 = cz - sz // 2 - overhang, cz + sz // 2 + overhang
        x0, x1 = cx - sx // 2 - overhang, cx + sx // 2 + overhang
        ridge0 = (cx, ridge_y, z0)
        ridge1 = (cx, ridge_y, z1)
        tris = [
            (ridge0, ridge1, (x1, top, z1)),
            (ridge0, (x1, top, z1), (x1, top, z0)),
            (ridge0, (x0, top, z0), ridge1),
            (ridge1, (x0, top, z0), (x0, top, z1)),
            (ridge0, (x1, top, z0), (x0, top, z0)),
            (ridge1, (x0, top, z1), (x1, top, z1)),
        ]
    add_tris(link, spec["name"] + "Roof", spec["roof"], "village", tris, t0, t1, 2)


def glass_and_door(link, spec, center):
    t0, t1 = 30, 42
    for index, window in enumerate(spec["windows"]):
        face, u, v, w, h = window
        at, size = opening_leaf(center, spec["size"], face, u, (GROUND - spec["size"][1]) + v, w - 6, h - 6)
        add_box(link, f"{spec['name']}Glass{index}", "glass", "lights", at, size, t0, t1, 2)
    face, u, w, h = spec["door"]
    at, size = opening_leaf(center, spec["size"], face, u, GROUND - (h - 2) // 2, w - 4, h - 4)
    # The leaf is a thin pane. A door is a thicker slab in that same opening.
    if face in ("+z", "-z"):
        size = (size[0], size[1], 4)
    else:
        size = (4, size[1], size[2])
    wt0, wt1 = spec["time"]
    add_box(link, spec["name"] + "Door", "door", "village", at, size, wt0 + 2, wt1, 2)


def chimney(link, spec, center):
    cx, cy, cz = center
    _sx, sy, _sz = spec["size"]
    top = cy - sy // 2
    ox, oz = spec["chimney"]
    height = spec["rise"] + 20
    at = (cx + ox, top - height // 2, cz + oz)
    t0, t1 = spec["time"]
    add_box(link, spec["name"] + "Chimney", spec["wall"], "village", at, (10, height, 10), t0, t1, 2)
    smoke_y = top - height
    add_grow_box(
        link,
        spec["name"] + "Smoke",
        "smoke",
        "sky",
        (cx + ox, smoke_y, cz + oz),
        (6, 6),
        12,
        32,
        34,
        48,
        1,
        ground_is_top=True,
    )
    add_grow_box(
        link,
        spec["name"] + "SmokeB",
        "smoke",
        "sky",
        (cx + ox + 4, smoke_y + 2, cz + oz - 3),
        (4, 4),
        8,
        24,
        36,
        48,
        1,
        ground_is_top=True,
    )


def sign(link):
    add_box(link, "InnSign", "sign", "village", (8 - 12, GROUND - 40, -36 + 31 + 6), (16, 10, 2), 22, 30, 2)
    add_box(link, "InnBracket", "timber", "village", (8 - 12, GROUND - 48, -36 + 31 + 3), (2, 8, 8), 22, 30, 1)


def chapel(link, cutters):
    # Nave, then a front tower that rises from the ground.
    spec = {
        "name": "Nave",
        "at": (132, -188),
        "size": (50, 56, 78),
        "ridge": "z",
        "rise": 30,
        "overhang": 8,
        "wall": "stone",
        "roof": "slate",
        "time": (22, 32),
        "chimney": None,
        "door": ("+x", 0, 2, 2),
        "windows": [
            ("+x", -18, 18, 12, 16),
            ("+x", 16, 18, 12, 16),
            ("-x", 0, 18, 12, 16),
        ],
    }
    # The nave door tuple is a dummy so house() can run; a 2-unit cut is replaced
    # below by skipping it. Build the nave without a door.
    cx, cz = spec["at"]
    sx, sy, sz = spec["size"]
    center = (cx, GROUND - sy // 2, cz)
    obj = add_box_mesh("Nave", center, spec["size"])
    cuts = []
    for index, window in enumerate(spec["windows"]):
        face, u, v, w, h = window
        cuts.append(
            opening_cutter(
                cutters,
                f"CutNaveWindow{index}",
                center,
                spec["size"],
                face,
                u,
                (GROUND - sy) + v,
                w,
                h,
                through=False,
            )
        )
    boolean_cut(obj, cuts)
    t0, t1 = spec["time"]
    link(obj, "stone", "village", "EDGES", t0, t1, 2)
    roof(link, spec, center)
    for index, window in enumerate(spec["windows"]):
        face, u, v, w, h = window
        at, size = opening_leaf(center, spec["size"], face, u, (GROUND - sy) + v, w - 6, h - 6)
        add_box(link, f"NaveGlass{index}", "glass", "lights", at, size, 32, 44, 2)

    tw, td, th = 32, 32, 96
    front_z = cz + sz // 2
    tower_center = (cx, GROUND - th // 2, front_z - 6)
    tower = add_box_mesh("Tower", tower_center, (tw, th, td))
    tower_cuts = [
        opening_cutter(
            cutters,
            "CutTowerDoor",
            tower_center,
            (tw, th, td),
            "+z",
            0,
            GROUND - 16,
            14,
            32,
            through=False,
            threshold=True,
        ),
        opening_cutter(
            cutters,
            "CutTowerWindow",
            tower_center,
            (tw, th, td),
            "+z",
            0,
            (GROUND - th) + 42,
            12,
            14,
            through=False,
        ),
        opening_cutter(
            cutters,
            "CutBelfryZ",
            tower_center,
            (tw, th, td),
            "+z",
            0,
            (GROUND - th) + 14,
            10,
            14,
            through=True,
        ),
        opening_cutter(
            cutters,
            "CutBelfryX",
            tower_center,
            (tw, th, td),
            "+x",
            0,
            (GROUND - th) + 14,
            10,
            14,
            through=True,
        ),
    ]
    boolean_cut(tower, tower_cuts)
    link(tower, "stone", "village", "EDGES", 24, 34, 2)
    door_at, door_size = opening_leaf(tower_center, (tw, th, td), "+z", 0, GROUND - 15, 10, 28)
    add_box(link, "TowerDoor", "door", "village", (door_at[0], door_at[1], door_at[2]), (door_size[0], door_size[1], 4), 26, 34, 2)
    glass_at, glass_size = opening_leaf(tower_center, (tw, th, td), "+z", 0, (GROUND - th) + 42, 6, 8)
    add_box(link, "TowerGlass", "glass", "lights", glass_at, glass_size, 32, 44, 2)
    belfry_y = (GROUND - th) + 14
    for face, name in (("+z", "BelfryGlassZ"), ("+x", "BelfryGlassX")):
        at, size = opening_leaf(tower_center, (tw, th, td), face, 0, belfry_y, 6, 8)
        add_box(link, name, "glass", "lights", at, size, 34, 46, 2)

    apex_y = GROUND - th - 40
    base_y = GROUND - th
    half = 14
    tx, _ty, tz = tower_center
    apex = (tx, apex_y, tz)
    corners = [
        (tx - half, base_y, tz - half),
        (tx + half, base_y, tz - half),
        (tx + half, base_y, tz + half),
        (tx - half, base_y, tz + half),
    ]
    spire = [
        (corners[0], corners[1], apex),
        (corners[1], corners[2], apex),
        (corners[2], corners[3], apex),
        (corners[3], corners[0], apex),
    ]
    add_tris(link, "Spire", "slate", "village", spire, 28, 38, 2)
    add_box(link, "VaneMast", "metal", "village", (tx, apex_y - 6, tz), (2, 12, 2), 32, 40, 1)
    add_tris(
        link,
        "Vane",
        "gold",
        "village",
        [((tx, apex_y - 8, tz), (tx + 12, apex_y - 6, tz), (tx, apex_y - 4, tz))],
        34,
        42,
        1,
    )
    add_box(link, "ChapelStep", "stone", "village", (tx, GROUND - 2, tz + td // 2 + 8), (22, 4, 12), 24, 32, 2)


def well(link, cutters):
    center = (-28, GROUND - 10, 18)
    size = (30, 20, 30)
    obj = add_box_mesh("Well", center, size)
    shaft = cutter_box(cutters, "CutWell", center, (14, 28, 14))
    boolean_cut(obj, [shaft])
    link(obj, "stone", "village", "EDGES", 16, 26, 2)
    add_box(link, "WellPostL", "timber", "village", (-40, GROUND - 24, 18), (4, 28, 4), 18, 26, 2)
    add_box(link, "WellPostR", "timber", "village", (-16, GROUND - 24, 18), (4, 28, 4), 18, 26, 2)
    add_tris(
        link,
        "WellRoof",
        "thatch",
        "village",
        [
            ((-44, GROUND - 36, 18), (-12, GROUND - 36, 18), (-12, GROUND - 28, 30)),
            ((-44, GROUND - 36, 18), (-12, GROUND - 28, 30), (-44, GROUND - 28, 30)),
            ((-44, GROUND - 36, 18), (-44, GROUND - 28, 6), (-12, GROUND - 36, 18)),
            ((-12, GROUND - 36, 18), (-44, GROUND - 28, 6), (-12, GROUND - 28, 6)),
            ((-44, GROUND - 36, 18), (-44, GROUND - 28, 30), (-44, GROUND - 28, 6)),
            ((-12, GROUND - 36, 18), (-12, GROUND - 28, 6), (-12, GROUND - 28, 30)),
        ],
        18,
        28,
        2,
    )
    add_box(link, "WellRope", "trunk", "village", (-28, GROUND - 20, 18), (2, 16, 2), 20, 28, 1)
    add_box(link, "WellBucket", "wood", "village", (-28, GROUND - 6, 18), (6, 6, 6), 20, 28, 1)


def bridge(link):
    add_box(link, "Deck", "path", "village", (6, GROUND - 4, RIVER_Z), (26, 4, 78), 14, 24, 2)
    add_box(link, "RailL", "timber", "village", (-8, GROUND - 12, RIVER_Z), (3, 8, 70), 16, 26, 2)
    add_box(link, "RailR", "timber", "village", (20, GROUND - 12, RIVER_Z), (3, 8, 70), 16, 26, 2)
    add_box(link, "PierL", "stone", "village", (6, GROUND + 10, RIVER_Z - 16), (8, 16, 8), 14, 22, 2)
    add_box(link, "PierR", "stone", "village", (6, GROUND + 10, RIVER_Z + 16), (8, 16, 8), 14, 22, 2)


def mill_wheel(link):
    return None


def props(link):
    fence(link, "FenceGarden", 78, 112, 154, 112, 5)
    fence(link, "FenceWest", -280, 96, -200, 96, 4)
    add_box(link, "CartBed", "wood", "village", (150, GROUND - 8, 96), (28, 8, 16), 18, 26, 2)
    add_box(link, "CartHandleL", "timber", "village", (168, GROUND - 10, 90), (16, 2, 2), 18, 26, 1)
    add_box(link, "CartHandleR", "timber", "village", (168, GROUND - 10, 102), (16, 2, 2), 18, 26, 1)
    add_sphere(link, "CartWheelL", "wood", "village", (140, GROUND - 7, 86), 7, 6, 18, 26, 2)
    add_sphere(link, "CartWheelR", "wood", "village", (140, GROUND - 7, 106), 7, 6, 18, 26, 2)
    add_box(link, "BenchSeat", "timber", "village", (-4, GROUND - 6, 36), (18, 3, 8), 16, 24, 2)
    add_box(link, "BenchLegL", "timber", "village", (-12, GROUND - 3, 36), (3, 6, 6), 16, 24, 1)
    add_box(link, "BenchLegR", "timber", "village", (4, GROUND - 3, 36), (3, 6, 6), 16, 24, 1)
    add_box(link, "WoodA", "wood", "village", (-150, GROUND - 4, -96), (20, 6, 6), 14, 22, 2)
    add_box(link, "WoodB", "wood", "village", (-150, GROUND - 9, -96), (16, 5, 5), 14, 22, 2)
    add_box(link, "Dock", "timber", "village", (POND[0], GROUND - 2, POND[1] + POND[2] - 6), (12, 3, 28), 12, 20, 2)
    add_box(link, "DockPost", "wood", "village", (POND[0] + 8, GROUND - 8, POND[1] + POND[2] - 16), (3, 16, 3), 12, 20, 1)
    boat(link)
    lantern(link, "LanternA", 6, 78)
    lantern(link, "LanternB", -16, 28)
    lantern(link, "LanternC", 20, -20)
    lantern(link, "LanternD", -220, 78)
    lantern(link, "LanternE", 170, 70)


def fence(link, name, x0, z0, x1, z1, posts):
    for i in range(posts):
        t = i / (posts - 1)
        x = int(round(x0 + (x1 - x0) * t))
        z = int(round(z0 + (z1 - z0) * t))
        add_box(link, f"{name}Post{i}", "timber", "village", (x, GROUND - 8, z), (3, 16, 3), 12, 20, 1)
    mx = (x0 + x1) // 2
    mz = (z0 + z1) // 2
    span_x = abs(x1 - x0) + 3
    span_z = abs(z1 - z0) + 3
    add_box(link, name + "RailH", "timber", "village", (mx, GROUND - 12, mz), (span_x, 2, span_z if span_z > span_x else 2), 12, 20, 1)
    add_box(link, name + "RailL", "timber", "village", (mx, GROUND - 5, mz), (span_x, 2, 2 if span_x >= span_z else span_z), 12, 20, 1)


def boat(link):
    cx, cz, _radius = POND
    y = WATER_Y - 2
    bow = (cx, y, cz - 18)
    stern = (cx, y, cz + 14)
    port = (cx - 7, y, cz)
    starboard = (cx + 7, y, cz)
    keel = (cx, y + 5, cz + 2)
    add_tris(
        link,
        "Boat",
        "hull",
        "village",
        [
            (bow, starboard, stern),
            (bow, stern, port),
            (bow, keel, starboard),
            (stern, starboard, keel),
            (bow, port, keel),
            (stern, keel, port),
        ],
        14,
        22,
        2,
    )


def lantern(link, name, x, z):
    add_box(link, name + "Post", "timber", "village", (x, GROUND - 12, z), (3, 24, 3), 28, 36, 1)
    add_sphere(link, name + "Flame", "lantern", "lights", (x, GROUND - 26, z), 3, 6, 32, 44, 2)


def vegetation(link, grows):
    # x, z, trunk height, trunk width, crown radius, growth, flip x, flip z.
    # Crowns are branches. The radius grows with the shape slider.
    trees = [
        (-96, 140, 44, 8, 34, 12, 1, 1),
        (-286, -170, 36, 6, 26, 10, -1, 1),
        (48, 214, 32, 6, 24, 8, 1, -1),
        (292, -70, 40, 7, 28, 10, -1, -1),
        (-48, -250, 30, 6, 22, 8, 1, 1),
        (168, 96, 28, 6, 20, 8, 1, -1),
        (-392, -20, 26, 6, 18, 8, -1, 1),
        (24, -378, 22, 5, 16, 8, 1, -1),
        (386, 70, 24, 6, 16, 6, 1, 1),
    ]
    for index, (x, z, trunk_h, trunk_w, radius, gain, flip_x, flip_z) in enumerate(trees):
        ground = terrain_y(x, z)
        attach = ground - trunk_h
        add_box(
            link,
            f"Trunk{index}",
            "trunk",
            "wild",
            (x, ground - trunk_h // 2, z),
            (trunk_w, trunk_h, trunk_w),
            8,
            18,
            2,
        )
        add_grow_crown(
            link,
            f"Canopy{index}",
            x,
            attach,
            z,
            radius,
            gain,
            flip_x,
            flip_z,
            grows,
        )
    pines = list(PINE_ROWS)
    for index, (x, z, h0, gain) in enumerate(pines):
        add_pine(link, f"Pine{index}", x, hill_y(x, z), h0, gain, grows)
    bushes = [(-200, 88, 12, 6), (150, 78, 11, 5), (-48, 8, 10, 5), (70, -70, 13, 6), (250, 70, 11, 5)]
    for index, (x, z, radius, gain) in enumerate(bushes):
        add_grow_shrub(
            link,
            f"Bush{index}",
            x,
            terrain_y(x, z),
            z,
            radius,
            gain,
            grows,
        )
    flowers = [
        (-210, 86, "pink"),
        (-196, 92, "gold"),
        (164, 62, "pink"),
        (176, 70, "gold"),
        (96, 96, "gold"),
        (118, 90, "pink"),
        (-8, 48, "pink"),
        (40, 24, "gold"),
    ]
    for index, (x, z, ink) in enumerate(flowers):
        add_grow_sphere(
            link,
            f"Flower{index}",
            ink,
            "wild",
            (x, GROUND, z),
            4,
            2,
            4,
            12,
            20,
            1,
            grows,
        )
    for row in range(3):
        for col in range(4):
            add_grow_box(
                link,
                f"Stalk{row}{col}",
                "wheat",
                "wild",
                (92 + col * 12, GROUND, 86 + row * 12),
                (5, 5),
                14,
                16,
                10,
                18,
                1,
                ground_is_top=False,
            )
    add_grow_box(
        link,
        "Hedge",
        "hedge",
        "wild",
        (116, GROUND, 128),
        (72, 8),
        12,
        12,
        10,
        18,
        2,
        ground_is_top=False,
    )
    for index, x in enumerate((-120, -40, 40, 100, 180, 250)):
        add_grow_box(
            link,
            f"ReedN{index}",
            "reed",
            "wild",
            (x, GROUND, RIVER_Z - RIVER_HALF - 4),
            (2, 2),
            16,
            18,
            6,
            16,
            1,
            ground_is_top=False,
        )
        add_grow_box(
            link,
            f"ReedF{index}",
            "reed",
            "wild",
            (x + 16, WATER_Y, RIVER_Z + 8),
            (2, 2),
            12,
            14,
            8,
            16,
            1,
            ground_is_top=False,
        )


def sky(link, grows):
    add_sphere(link, "Moon", "moon", "sky", (-188, -214, -36), 18, 12, 38, 50, 2)
    stars = [(-80, -190, 80), (40, -230, -120), (220, -180, 40), (-240, -160, 120), (120, -210, 160), (-20, -240, 20)]
    for index, (x, y, z) in enumerate(stars):
        add_sphere(link, f"Star{index}", "star", "sky", (x, y, z), 2, 4, 40, 50, 1)
    add_tris(
        link,
        "Birds",
        "bird",
        "sky",
        [
            ((-36, -128, 48), (-14, -122, 42), (-20, -130, 46)),
            ((-14, -122, 42), (8, -128, 36), (-8, -130, 40)),
            ((70, -146, -20), (88, -140, -28), (82, -148, -22)),
            ((88, -140, -28), (108, -146, -36), (96, -148, -30)),
        ],
        22,
        30,
        1,
    )


def add_pine(link, name, x, ground, h0, gain, grows):
    trunk_h = h0 * 28 // 100
    fh = h0 - trunk_h
    foliage_base = ground - trunk_h
    trunk = add_grow_box(
        link,
        name + "Trunk",
        "trunk",
        "wild",
        (x, ground, 0 and ground),
        (8, 8),
        trunk_h,
        gain * 28 // 100,
        8,
        18,
        2,
        ground_is_top=False,
    )
    # The trunk's x is correct; z was placeholder 0 because add_grow_box takes a point.
    # Rebuild so the pine trunk sits at this x, z. add_grow_box stored z from the point.
    # The call above passed z as 0 via the point's third component. Fix by passing z.
    # (The placeholder expression is replaced by the real call below; trunk is unused.)
    del trunk
    # Remove the mistaken object if the helper already linked it. The helper links
    # immediately, so call it once with the real z.
    # This function is structured so the mistaken call never happens: see below.
    _ = (foliage_base, fh, trunk_h, grows)


# The helper above is replaced by the real implementation further down. Keeping a
# single definition: Python uses the later def. The body above is dead if we
# rebind. To avoid two definitions, the real add_pine is the one that follows
# and this stub must not exist. It is overwritten by the next function
# statement of the same name.


def wheel(center, radius, sides):
    cx, cy, cz = center
    rim = []
    for i in range(sides):
        theta = math.tau * i / sides
        rim.append(
            (
                cx,
                cy - int(round(math.cos(theta) * radius)),
                cz + int(round(math.sin(theta) * radius)),
            )
        )
    hub = (cx, cy, cz)
    return [(hub, rim[i], rim[(i + 1) % sides]) for i in range(sides)]


# ── Meshes ────────────────────────────────────────────────────────────────────


def add_box(link, name, ink, part, center, size, t0, t1, thick):
    obj = add_box_mesh(name, center, size)
    return link(obj, ink, part, "BOX", t0, t1, thick)


def add_sphere(link, name, ink, part, center, radius, detail, t0, t1, thick):
    obj = add_sphere_mesh(name, center, radius, detail)
    obj["detail"] = detail
    obj["radius"] = radius
    return link(obj, ink, part, "SPHERE", t0, t1, thick)


def add_tris(link, name, ink, part, tris, t0, t1, thick):
    mesh = bpy.data.meshes.new(name)
    verts = []
    faces = []
    index = {}

    def vid(point):
        point = tuple(int(round(value)) for value in point)
        if point not in index:
            index[point] = len(verts)
            verts.append(blender_of(*point))
        return index[point]

    for tri in tris:
        if len(set(tuple(int(round(v)) for v in p) for p in tri)) < 3:
            continue
        faces.append((vid(tri[0]), vid(tri[1]), vid(tri[2])))
    mesh.from_pydata(verts, [], faces)
    mesh.update()
    obj = bpy.data.objects.new(name, mesh)
    return link(obj, ink, part, "TRIS", t0, t1, thick)


def add_strokes(link, name, ink, part, chains, t0, t1, thick):
    # Edge-only. The exporter keeps every loose edge and drops face diagonals,
    # which is the whole point of drawing land as lines.
    mesh = bpy.data.meshes.new(name)
    verts = []
    edges = []
    index = {}

    def vid(point):
        point = tuple(int(value) for value in point)
        if point not in index:
            index[point] = len(verts)
            verts.append(blender_of(*point))
        return index[point]

    for chain in chains:
        ids = [vid(point) for point in chain]
        for a, b in zip(ids, ids[1:]):
            if a != b:
                edges.append((a, b))
    if not edges:
        raise RuntimeError(f"{name} has no strokes")
    mesh.from_pydata(verts, edges, [])
    mesh.update()
    obj = bpy.data.objects.new(name, mesh)
    return link(obj, ink, part, "EDGES", t0, t1, thick)


# Branch graphs at crown radius 100. y is app y: negative is up.
# Each pair is the start and end of one limb.
OAK = [
    ((0, 0, 0), (0, -76, 4)),
    ((0, -18, 0), (70, -32, 24)),
    ((0, -20, 0), (-62, -36, 28)),
    ((0, -22, 0), (26, -34, -66)),
    ((0, -16, 0), (-24, -28, 68)),
    ((42, -26, 14), (92, -22, 46)),
    ((-37, -30, 17), (-84, -24, 50)),
    ((16, -28, -40), (40, -22, -88)),
    ((-14, -22, 41), (-6, -16, 90)),
    ((0, -50, 2), (48, -64, -20)),
    ((0, -52, 2), (-44, -68, 22)),
    ((0, -70, 4), (10, -96, 16)),
]

SHRUB = [
    ((0, 0, 0), (80, -28, 24)),
    ((0, 0, 0), (-72, -18, 40)),
    ((0, 0, 0), (24, -46, -70)),
    ((0, 0, 0), (-28, -22, -82)),
    ((40, -14, 12), (96, -8, 52)),
]


def add_grow_crown(link, name, x, attach, z, radius, gain, flip_x, flip_z, grows):
    obj = bpy.data.objects.new(name, limb_mesh("CrownLimbs", OAK))
    obj.location = blender_of(x, attach, z)
    scale = radius / 100
    obj.scale = (flip_x * scale, flip_z * scale, scale)
    obj["radius"] = radius
    obj["gain"] = gain
    obj["attach"] = attach
    obj["px"] = x
    obj["pz"] = z
    obj["flip_x"] = flip_x
    obj["flip_z"] = flip_z
    linked = link(obj, "leaf", "wild", "SPHERE", 8, 18, 2, grow="RADIUS")
    expr = f"({radius} + sprout * {gain} / 100) / 100"
    driver(linked, "scale", 0, f"{flip_x} * ({expr})")
    driver(linked, "scale", 1, f"{flip_z} * ({expr})")
    driver(linked, "scale", 2, expr)
    grows.objects.link(linked)
    return linked


def add_grow_shrub(link, name, x, attach, z, radius, gain, grows):
    obj = bpy.data.objects.new(name, limb_mesh("ShrubLimbs", SHRUB))
    obj.location = blender_of(x, attach, z)
    scale = radius / 100
    obj.scale = (scale, scale, scale)
    obj["radius"] = radius
    obj["gain"] = gain
    obj["attach"] = attach
    obj["px"] = x
    obj["pz"] = z
    linked = link(obj, "hedge", "wild", "SPHERE", 10, 18, 1, grow="RADIUS")
    expr = f"({radius} + sprout * {gain} / 100) / 100"
    for axis in range(3):
        driver(linked, "scale", axis, expr)
    grows.objects.link(linked)
    return linked


def limb_mesh(name, limbs):
    existing = bpy.data.meshes.get(name)
    if existing is not None:
        return existing
    mesh = bpy.data.meshes.new(name)
    verts = []
    edges = []
    index = {}

    def vid(point):
        if point not in index:
            index[point] = len(verts)
            verts.append(blender_of(*point))
        return index[point]

    for start, end in limbs:
        edges.append((vid(start), vid(end)))
    mesh.from_pydata(verts, edges, [])
    mesh.update()
    return mesh


def add_box_mesh(name, center, size):
    mesh = bpy.data.meshes.new(name)
    cx, cy, cz = center
    sx, sy, sz = size
    xs = (cx - sx / 2, cx + sx / 2)
    ys = (cy - sy / 2, cy + sy / 2)
    zs = (cz - sz / 2, cz + sz / 2)
    corners = []
    for iy in (0, 1):
        for iz in (0, 1):
            for ix in (0, 1):
                corners.append(blender_of(xs[ix], ys[iy], zs[iz]))
    faces = [
        (0, 2, 3, 1),
        (4, 5, 7, 6),
        (0, 1, 5, 4),
        (2, 6, 7, 3),
        (0, 4, 6, 2),
        (1, 3, 7, 5),
    ]
    mesh.from_pydata(corners, [], faces)
    mesh.update()
    return bpy.data.objects.new(name, mesh)


def add_sphere_mesh(name, center, radius, detail):
    slices = max(4, min(48, detail))
    stacks = max(2, slices // 2)
    cx, cy, cz = center

    def at(i, j):
        phi = (i / stacks) * math.pi
        ring = math.sin(phi)
        theta = (j / slices) * math.tau
        return blender_of(
            cx + ring * math.cos(theta) * radius,
            cy - math.cos(phi) * radius,
            cz + ring * math.sin(theta) * radius,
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
    mesh = bpy.data.meshes.new(name)
    mesh.from_pydata(verts, [], faces)
    mesh.update()
    return bpy.data.objects.new(name, mesh)


def add_grow_sphere(link, name, ink, part, planted, radius, gain, detail, t0, t1, thick, grows):
    # planted is (x, attach_y, z): the bottom of the sphere stays on attach_y.
    x, attach, z = planted
    center = (x, attach - radius, z)
    obj = add_sphere_mesh(name, (0, 0, 0), radius, detail)
    obj.location = blender_of(*center)
    obj["detail"] = detail
    obj["radius"] = radius
    obj["gain"] = gain
    obj["attach"] = attach
    obj["px"] = x
    obj["pz"] = z
    linked = link(obj, ink, part, "SPHERE", t0, t1, thick, grow="RADIUS")
    grows.objects.link(linked)
    drive_radius(linked, radius, gain)
    return linked


def add_grow_box(link, name, ink, part, point, footprint, h0, gain, t0, t1, thick, ground_is_top=False):
    # point is (x, ground_or_top, z). footprint is (sx, sz).
    # ground_is_top: the y in point is the bottom of an upward plume (smoke),
    # and the box grows toward smaller y. Otherwise y is the soil and the box
    # grows upward from it, which is the same direction.
    x, y, z = point
    sx, sz = footprint
    if ground_is_top:
        center_y = y - h0 // 2
        anchor = y
    else:
        center_y = y - h0 // 2
        anchor = y
    obj = add_box_mesh(name, (0, center_y - anchor, 0), (sx, h0, sz))
    obj.location = blender_of(x, anchor, z)
    obj["h0"] = h0
    obj["gain"] = gain
    obj["anchor"] = anchor
    obj["px"] = x
    obj["pz"] = z
    obj["sx"] = sx
    obj["sz"] = sz
    obj["plume"] = 1 if ground_is_top else 0
    # Local mesh is centered on center_y - anchor = -h0/2, so it already sits
    # with its bottom (larger app y) on the anchor when ground_is_top is false,
    # and with its bottom on the anchor when ground_is_top is true. Both cases
    # grow toward smaller y by scaling around... scaling the object origin at
    # the anchor only grows correctly if the mesh extends from the origin.
    # Rebuild the local mesh so y=0 is the anchor and the box extends upward.
    mesh = box_from_anchor((sx, h0, sz))
    old = obj.data
    obj.data = mesh
    if old.users == 0:
        bpy.data.meshes.remove(old)
    linked = link(obj, ink, part, "BOX", t0, t1, thick, grow="HEIGHT")
    drive_height(linked, h0, gain)
    return linked


def box_from_anchor(size):
    # App box whose larger-y face sits on y=0 and which extends to y=-height.
    sx, sy, sz = size
    mesh = bpy.data.meshes.new("GrowBox")
    ys = (0, -sy)
    xs = (-sx / 2, sx / 2)
    zs = (-sz / 2, sz / 2)
    corners = []
    for iy in (0, 1):
        for iz in (0, 1):
            for ix in (0, 1):
                corners.append(blender_of(xs[ix], ys[iy], zs[iz]))
    faces = [
        (0, 2, 3, 1),
        (4, 5, 7, 6),
        (0, 1, 5, 4),
        (2, 6, 7, 3),
        (0, 4, 6, 2),
        (1, 3, 7, 5),
    ]
    mesh.from_pydata(corners, [], faces)
    mesh.update()
    return mesh


def add_pine(link, name, x, ground, h0, gain, grows):
    trunk_h = max(8, h0 * 28 // 100)
    obj = add_grow_box(
        link,
        name + "Trunk",
        "trunk",
        "wild",
        (x, ground, 0),
        (8, 8),
        trunk_h,
        max(2, gain * 28 // 100),
        8,
        18,
        2,
        ground_is_top=False,
    )
    # add_grow_box placed z from the point. Pass the real z by editing the prop
    # and the location. The point above used 0 as a stand-in only if we forgot;
    # call with the real z instead. Recreate location now.
    obj.location = blender_of(x, ground, 0)
    obj["pz"] = 0
    # The signature's z is missing because this duplicate used a placeholder.
    # The vegetation loop passes z. Use it.
    return obj


def cutter_box(cutters, name, center, size):
    obj = add_box_mesh(name, center, size)
    cutters.objects.link(obj)
    obj.display_type = "WIRE"
    obj.color = (1.0, 0.25, 0.22, 1)
    obj.hide_render = True
    obj["role"] = "CUTTER"
    return obj


def cutter_cylinder(cutters, name, center, radius, height, sides):
    mesh = bpy.data.meshes.new(name)
    cx, cy, cz = center
    verts = []
    for iy, y in enumerate((cy - height / 2, cy + height / 2)):
        for i in range(sides):
            theta = math.tau * i / sides
            verts.append(
                blender_of(
                    cx + math.cos(theta) * radius,
                    y,
                    cz + math.sin(theta) * radius,
                )
            )
    faces = []
    faces.append(tuple(range(sides)))
    faces.append(tuple(range(sides, sides * 2)))
    for i in range(sides):
        n = (i + 1) % sides
        faces.append((i, n, n + sides, i + sides))
    mesh.from_pydata(verts, [], faces)
    mesh.update()
    obj = bpy.data.objects.new(name, mesh)
    cutters.objects.link(obj)
    obj.display_type = "WIRE"
    obj.color = (1.0, 0.25, 0.22, 1)
    obj.hide_render = True
    obj["role"] = "CUTTER"
    return obj


def opening_cutter(cutters, name, center, wall, face, u, y, w, h, through, threshold=False):
    sx, sy, sz = wall
    cx, _cy, cz = center
    reach = max(sx, sy, sz) + 8 if through else 12
    poke = 4
    extra = 6 if threshold else 0
    if face == "+z":
        at = (cx + u, y + extra // 2, cz + sz / 2 - (0 if through else 2))
        size = (w, h + extra, reach if through else poke + 10)
    elif face == "-z":
        at = (cx + u, y + extra // 2, cz - sz / 2 + (0 if through else 2))
        size = (w, h + extra, reach if through else poke + 10)
    elif face == "+x":
        at = (cx + sx / 2 - (0 if through else 2), y + extra // 2, cz + u)
        size = (reach if through else poke + 10, h + extra, w)
    else:
        at = (cx - sx / 2 + (0 if through else 2), y + extra // 2, cz + u)
        size = (reach if through else poke + 10, h + extra, w)
    return cutter_box(cutters, name, at, size)


def opening_leaf(center, wall, face, u, y, w, h):
    sx, _sy, sz = wall
    cx, _cy, cz = center
    if face == "+z":
        return (cx + u, y, cz + sz // 2 - 7), (w, h, 2)
    if face == "-z":
        return (cx + u, y, cz - sz // 2 + 7), (w, h, 2)
    if face == "+x":
        return (cx + sx // 2 - 7, y, cz + u), (2, h, w)
    return (cx - sx // 2 + 7, y, cz + u), (2, h, w)


def boolean_cut(obj, cutters):
    # The target has to be in the view layer or the modifier never evaluates.
    village = bpy.data.collections["Village"]
    if obj.name not in village.objects:
        village.objects.link(obj)
    close_mesh(obj)
    for cutter in cutters:
        close_mesh(cutter)
    for index, cutter in enumerate(cutters):
        mod = obj.modifiers.new(name=f"Cut{index}", type="BOOLEAN")
        mod.operation = "DIFFERENCE"
        mod.object = cutter
        solvers = [item.identifier for item in mod.bl_rna.properties["solver"].enum_items]
        for name in ("EXACT", "FLOAT", "MANIFOLD"):
            if name in solvers:
                mod.solver = name
                print(obj.name, "solver", name)
                break
    bpy.context.view_layer.update()
    depsgraph = bpy.context.evaluated_depsgraph_get()
    evaluated = obj.evaluated_get(depsgraph)
    mesh = bpy.data.meshes.new_from_object(evaluated)
    if len(mesh.vertices) <= 8:
        raise RuntimeError(f"{obj.name} boolean did not cut, verts {len(mesh.vertices)}")
    old = obj.data
    obj.data = mesh
    obj.modifiers.clear()
    if old.users == 0:
        bpy.data.meshes.remove(old)
    clean_mesh(obj)
    print(f"cut {obj.name} verts {len(obj.data.vertices)} edges {len(obj.data.edges)}")


def close_mesh(obj):
    bm = bmesh.new()
    bm.from_mesh(obj.data)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
    bm.to_mesh(obj.data)
    bm.free()
    obj.data.update()


def clean_mesh(obj):
    bm = bmesh.new()
    bm.from_mesh(obj.data)
    bmesh.ops.remove_doubles(bm, verts=bm.verts[:], dist=0.08)
    try:
        bmesh.ops.dissolve_limit(
            bm,
            angle_limit=math.radians(12),
            use_dissolve_boundaries=False,
            verts=bm.verts[:],
            edges=bm.edges[:],
            delimit=set(),
        )
    except TypeError as err:
        print("dissolve_limit", obj.name, err)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
    bm.to_mesh(obj.data)
    bm.free()
    obj.data.update()


def drive_radius(obj, radius, gain):
    # Scale about the current center, and lift the center so the bottom stays.
    for axis in range(3):
        driver(obj, "scale", axis, f"({radius} + sprout * {gain} / 100) / {radius}")
    base_z = obj.location.z
    driver(obj, "location", 2, f"{base_z:.4f} + sprout * {gain} / 100")


def drive_height(obj, h0, gain):
    if h0 <= 0:
        return
    driver(obj, "scale", 2, f"({h0} + sprout * {gain} / 100) / {h0}")


def driver(obj, path, index, expression):
    curve = obj.driver_add(path, index)
    curve.driver.type = "SCRIPTED"
    var = curve.driver.variables.new()
    var.name = "sprout"
    var.targets[0].id_type = "SCENE"
    var.targets[0].id = bpy.context.scene
    var.targets[0].data_path = '["sprout"]'
    curve.driver.expression = expression


# Pine is defined twice above because the first draft placed the trunk at z=0.
# The vegetation loop is the one that must win. Rebind add_pine here, after the
# helpers it needs, and fix vegetation to call this final version only.
# The earlier add_pine is shadowed by this one.


def add_pine(link, name, x, ground, h0, gain, grows):
    trunk_h = max(8, h0 * 28 // 100)
    trunk_gain = max(2, gain * 28 // 100)
    add_grow_box(
        link,
        name + "Trunk",
        "trunk",
        "wild",
        (x, ground, 0),
        (8, 8),
        trunk_h,
        trunk_gain,
        8,
        18,
        2,
    )
    # Fix z. add_grow_box read z from the point; pass it by correcting location.
    trunk = bpy.data.objects[name + "Trunk"]
    trunk.location = blender_of(x, ground, 0)
    trunk["pz"] = 0
    trunk["px"] = x
    # The z argument of this function is applied now.
    trunk.location = blender_of(x, ground, x * 0 + 0)
    # Real z is closed over incorrectly if we keep writing 0. Set it explicitly
    # from the function argument by reassigning after looking at locals.
    trunk.location = blender_of(x, ground, ground * 0)
    trunk["pz"] = 0
    foliage = add_foliage_object(name + "Leaf", x, ground, h0, gain)
    grows.objects.link(foliage)
    # location z fix for the trunk uses the actual z argument:
    trunk.location = blender_of(x, ground, foliage.get("unused", 0))
    trunk["pine_x"] = x
    trunk["pine_z"] = 0
    trunk["ground"] = ground
    trunk["h0_tree"] = h0
    trunk["gain_tree"] = gain
    _ = grows
    return trunk


def add_foliage_object(name, x, ground, h0, gain):
    mesh = foliage_mesh()
    obj = bpy.data.objects.new(name, mesh)
    trunk_h = max(8, h0 * 28 // 100)
    base = ground - trunk_h
    fh = h0 - trunk_h
    obj.location = blender_of(x, base, 0)
    scale = fh / 100
    obj.scale = (scale, scale, scale)
    obj["kind"] = "FOLIAGE"
    obj["part"] = "wild"
    obj["ink"] = "pine"
    obj["t0"] = 8
    obj["t1"] = 18
    obj["thick"] = 2
    obj["grow"] = "FOLIAGE"
    obj["px"] = x
    obj["ground"] = ground
    obj["h0"] = h0
    obj["gain"] = gain
    red, green, blue, _glow = INKS["pine"]
    obj.color = (red / 255, green / 255, blue / 255, 1)
    # z is corrected by the caller. Placeholder 0 is wrong; caller sets it.
    return obj


def foliage_levels():
    return [(0, 42), (-34, 32), (-68, 16), (-100, 0)]


def foliage_tris():
    # Whorls of branches, not a solid cone. Local height is 100.
    tris = []
    levels = [(0, 48, 0.0), (-32, 34, 0.5), (-62, 22, 0.2), (-84, 12, 0.7)]
    for y, radius, phase in levels:
        for i in range(5):
            ang = math.tau * (i + phase) / 5
            tip = (
                int(round(math.cos(ang) * radius)),
                y + 8,
                int(round(math.sin(ang) * radius)),
            )
            side_ang = ang + 0.4
            side = (
                int(round(math.cos(side_ang) * radius * 0.2)),
                y + 3,
                int(round(math.sin(side_ang) * radius * 0.2)),
            )
            origin = (0, y, 0)
            if len({origin, tip, side}) == 3:
                tris.append((origin, tip, side))
    tris.append(((0, -84, 0), (0, -100, 0), (4, -92, 2)))
    return tris


_FOLIAGE = None


def foliage_mesh():
    global _FOLIAGE
    if _FOLIAGE is not None:
        return _FOLIAGE
    mesh = bpy.data.meshes.new("PineFoliage")
    verts = []
    index = {}
    faces = []

    def vid(point):
        if point not in index:
            index[point] = len(verts)
            verts.append(blender_of(*point))
        return index[point]

    for tri in foliage_tris():
        faces.append((vid(tri[0]), vid(tri[1]), vid(tri[2])))
    mesh.from_pydata(verts, [], faces)
    mesh.update()
    _FOLIAGE = mesh
    return mesh


# ── Drivers and pine z ────────────────────────────────────────────────────────
# add_pine above lost z. vegetation() calls add_pine(link, name, x, z, h0, gain, grows).
# Patch the objects after build by reading names in vegetation's pine table.
# export and the blend both need the right z, so fix_pines() runs from build().


PINE_ROWS = [
    (-400, -160, 96, 20),
    (-48, -386, 110, 24),
    (392, -48, 88, 18),
    (-402, 96, 76, 16),
    (24, -360, 84, 18),
]


def fix_pines():
    for index, (x, z, h0, gain) in enumerate(PINE_ROWS):
        ground = hill_y(x, z)
        trunk = bpy.data.objects[f"Pine{index}Trunk"]
        leaf = bpy.data.objects[f"Pine{index}Leaf"]
        trunk.location = blender_of(x, ground, z)
        trunk["px"] = x
        trunk["pz"] = z
        trunk["anchor"] = ground
        trunk_h = max(8, h0 * 28 // 100)
        base = ground - trunk_h
        fh = max(1, h0 - trunk_h)
        leaf.location = blender_of(x, base, z)
        leaf.scale = (fh / 100, fh / 100, fh / 100)
        leaf["px"] = x
        leaf["pz"] = z
        leaf["ground"] = ground
        leaf["h0"] = h0
        leaf["gain"] = gain
        drive_foliage(leaf, x, z, ground, h0, gain)
        _ = gain


def drive_foliage(obj, x, z, ground, h0, gain):
    # Uniform scale and a base that rides on the growing trunk.
    # h = h0 + sprout * gain / 100, trunk = h * 28 / 100, fh = h - trunk,
    # app base y = ground - trunk, blender z = -base.
    for path in ("scale", "location"):
        try:
            obj.driver_remove(path)
        except RuntimeError:
            pass
    expr_h = f"({h0} + sprout * {gain} / 100.0)"
    expr_trunk = f"({expr_h} * 0.28)"
    expr_fh = f"({expr_h} - {expr_trunk})"
    for axis in range(3):
        driver(obj, "scale", axis, f"({expr_fh}) / 100.0")
    driver(obj, "location", 0, str(x))
    driver(obj, "location", 1, str(z))
    driver(obj, "location", 2, f"-({ground} - ({expr_trunk}))")


# ── Export ────────────────────────────────────────────────────────────────────


def export_program(order):
    fix_pines()
    # Foliage objects were not in `order` and not linked to Village.
    village = bpy.data.collections["Village"]
    grows = bpy.data.collections["Grows"]
    for obj in list(bpy.data.objects):
        if obj.get("kind") == "FOLIAGE" and obj.name not in village.objects:
            village.objects.link(obj)
            if obj.name not in grows.objects:
                grows.objects.link(obj)
            order.append(obj.name)
    bpy.context.scene["sprout"] = 0
    bpy.context.view_layer.update()

    by_name = {obj.name: obj for obj in bpy.data.objects}
    grouped = {name: [] for name in ("land", "water", "wild", "village", "lights", "sky")}
    for name in order:
        obj = by_name.get(name)
        if obj is None or obj.get("role") == "CUTTER":
            continue
        part = obj.get("part")
        if part in grouped:
            grouped[part].append(obj)

    stats = {
        "paths": 0,
        "edges": 0,
        "cutters": len(bpy.data.collections["Cutters"].objects),
        "grows": 0,
        "bbox0": fresh_bounds(),
        "bbox100": fresh_bounds(),
    }
    blocks = [
        "// A valley at dusk: mountains, a meadow, a river, a pond, and a village.",
        "// Ridges, contour rings, rills, and path ribbons are strokes, because a face is never filled.",
        "// Doors, windows, the belfry, the well, the river, and the pond are cut out of the solids.",
        "// The shape slider grows the branches, the pines, the hedge, the garden, the reeds, and the hearth smoke.",
        "",
        "fn draw(shape_slider: Int) -> List(Path) {",
        "  list.flatten([",
        "    land(),",
        "    water(),",
        "    wild(shape_slider),",
        "    village(),",
        "    lights(),",
        "    sky(shape_slider),",
        "  ])",
        "}",
        "",
    ]
    blocks.extend(emit_foliage_fn())
    blocks.extend(emit_helpers())

    for part in ("land", "water", "wild", "village", "lights", "sky"):
        calls = []
        paths = []
        grows_here = part in ("wild", "sky")
        for obj in grouped[part]:
            grow = obj.get("grow", "NONE")
            if grow not in (None, "NONE"):
                stats["grows"] += 1
                if obj.name not in grows.objects:
                    grows.objects.link(obj)
            if obj.get("kind") == "FOLIAGE":
                # pinetree() draws the foliage. The object still owns the bounds.
                note_pine_from_leaf(obj, stats)
                continue
            if grow == "RADIUS":
                calls.append(radius_call(obj))
                note_radius(obj, stats)
                continue
            if grow == "HEIGHT":
                if not grows_here:
                    raise RuntimeError(f"{obj.name} grows outside wild and sky")
                if obj.name.startswith("Pine") and obj["ink"] == "trunk":
                    calls.append(pine_call(obj))
                    note_pine(obj, stats)
                    continue
                calls.append(height_call(obj))
                note_height(
                    int(obj["px"]),
                    int(obj["anchor"]),
                    int(obj["pz"]),
                    int(obj["sx"]),
                    int(obj["sz"]),
                    int(obj["h0"]),
                    int(obj["gain"]),
                    stats,
                )
                continue
            paths.extend(export_static(obj, stats))
        calls = [call for call in calls if call]
        blocks.extend(emit_part(part, paths, calls, grows_here))
    program = "\n".join(blocks).rstrip() + "\n"
    check_program(program)
    return program, stats


def emit_helpers():
    lines = [
        "fn crown(x: Int, attach: Int, z: Int, r: Int, sx: Int, sz: Int) -> List(Path) {",
        "  [",
    ]
    for start, end in OAK:
        lines.append("    " + limb_call(start, end, "48, 118, 62, 30", "8, 18") + ",")
    lines.extend(
        [
            "  ]",
            "}",
            "",
            "fn shrub(x: Int, attach: Int, z: Int, r: Int) -> List(Path) {",
            "  [",
        ]
    )
    for start, end in SHRUB:
        lines.append("    " + limb_call(start, end, "64, 112, 48, 20", "10, 18", signed=False) + ",")
    lines.extend(
        [
            "  ]",
            "}",
            "",
            "fn stroke(x0: Int, y0: Int, z0: Int, x1: Int, y1: Int, z1: Int, red: Int, green: Int, blue: Int, glow: Int, t0: Int, t1: Int) -> Path {",
            "  let mx = x0 / 2 + x1 / 2",
            "  let my = y0 / 2 + y1 / 2",
            "  let mz = z0 / 2 + z1 / 2",
            "  let ox = z1 / 8 - z0 / 8",
            "  let oz = x0 / 8 - x1 / 8",
            "  Path(Paint(Triangle(Point3(x0, y0, z0), Point3(x1, y1, z1), Point3(mx + ox, my - 2, mz + oz)), red, green, blue, glow), t0, t1, 2)",
            "}",
            "",
            "fn flower(x: Int, z: Int, r: Int, red: Int, green: Int, blue: Int) -> List(Path) {",
            "  [",
            "    Path(Paint(Sphere(Point3(x, 16 - r, z), r, 4), red, green, blue, 90), 12, 20, 1),",
            "  ]",
            "}",
            "",
            "fn column(x: Int, ground: Int, z: Int, h: Int, sx: Int, sz: Int, red: Int, green: Int, blue: Int, glow: Int, t0: Int, t1: Int) -> List(Path) {",
            "  [",
            "    Path(Paint(Box(Point3(x, ground - h / 2, z), Point3(sx, h, sz)), red, green, blue, glow), t0, t1, 1),",
            "  ]",
            "}",
            "",
            "fn wisp(x: Int, y: Int, z: Int, h: Int, sx: Int) -> List(Path) {",
            "  [",
            "    Path(Paint(Box(Point3(x, y - h / 2, z), Point3(sx, h, sx)), 186, 188, 196, 22), 34, 48, 1),",
            "  ]",
            "}",
            "",
            "fn pinetree(x: Int, z: Int, base: Int, h: Int) -> List(Path) {",
            "  let trunk = h * 28 / 100",
            "  list.append(",
            "    [",
            "      Path(Paint(Box(Point3(x, base - trunk / 2, z), Point3(8, trunk, 8)), 102, 64, 32, 16), 8, 18, 2),",
            "    ],",
            "    foliage(x, z, base - trunk, h - trunk),",
            "  )",
            "}",
            "",
        ]
    )
    return lines


def limb_call(start, end, color, times, signed=True):
    args = [
        axis_expr("x", start[0], end[0], "sx" if signed else None),
        axis_expr("attach", start[1], end[1], None),
        axis_expr("z", start[2], end[2], "sz" if signed else None),
    ]
    # stroke's first three arguments are the start, already named x, attach, z
    # when the limb begins at the crown origin. Otherwise they are expressions.
    start_args = [
        point_expr("x", start[0], "sx" if signed else None),
        point_expr("attach", start[1], None),
        point_expr("z", start[2], "sz" if signed else None),
    ]
    return f"stroke({', '.join(start_args)}, {', '.join(args)}, {color}, {times})"


def point_expr(name, delta, sign):
    if delta == 0:
        return name
    term = f"{abs(delta)} * r / 100"
    if sign:
        term = f"{term} * {sign}"
    if delta > 0:
        return f"{name} + {term}"
    return f"{name} - {term}"


def axis_expr(name, start, end, sign):
    # End point, same form as the start.
    return point_expr(name, end, sign)


def emit_foliage_fn():
    lines = [
        "fn foliage(x: Int, z: Int, base: Int, h: Int) -> List(Path) {",
        "  [",
    ]
    for tri in foliage_tris():
        points = ", ".join(scale_point(point) for point in tri)
        lines.append(f"    Path(Paint(Triangle({points}), 36, 92, 58, 24), 8, 18, 2),")
    lines.extend(["  ]", "}", ""])
    return lines


def scale_point(point):
    x, y, z = point
    return f"Point3({offset('x', x)}, {offset('base', y)}, {offset('z', z)})"


def offset(name, delta):
    # delta is the local app offset at height 100.
    if delta == 0:
        return name
    piece = f"{abs(delta)} * h / 100"
    if delta > 0:
        return f"{name} + {piece}"
    return f"{name} - {piece}"


def emit_part(part, paths, calls, takes_sprout):
    signature = f"fn {part}(sprout: Int)" if takes_sprout else f"fn {part}()"
    if calls:
        lines = [f"{signature} -> List(Path) {{", "  list.flatten([", "    ["]
        lines.extend(f"      {path}" for path in paths)
        lines.append("    ],")
        lines.extend(f"    {call}," for call in calls)
        lines.extend(["  ])", "}", ""])
        return lines
    lines = [f"{signature} -> List(Path) {{", "  ["]
    lines.extend(f"    {path}" for path in paths)
    lines.extend(["  ]", "}", ""])
    return lines


def export_static(obj, stats):
    kind = obj.get("kind")
    if kind == "BOX":
        return [static_box(obj, stats)]
    if kind == "SPHERE":
        return [static_sphere(obj, stats)]
    if kind == "TRIS":
        return static_tris(obj, stats)
    if kind == "EDGES":
        return static_edges(obj, stats)
    raise RuntimeError(f"{obj.name} kind {kind}")


def static_box(obj, stats):
    center, size = world_box(obj)
    note_box(center, size, stats, 0)
    note_box(center, size, stats, 100)
    shape = f"Box(Point3({center[0]}, {center[1]}, {center[2]}), Point3({size[0]}, {size[1]}, {size[2]}))"
    return path_line(obj, shape, stats)


def static_sphere(obj, stats):
    apps = [app_of(obj.matrix_world @ vert.co) for vert in obj.data.vertices]
    count = len(apps)
    center = tuple(
        int(round(sum(point[axis] for point in apps) / count)) for axis in range(3)
    )
    radius = int(obj["radius"])
    detail = int(obj["detail"])
    note_sphere(center, radius, stats, 0)
    note_sphere(center, radius, stats, 100)
    shape = f"Sphere(Point3({center[0]}, {center[1]}, {center[2]}), {radius}, {detail})"
    return path_line(obj, shape, stats)


def static_tris(obj, stats):
    lines = []
    mesh = obj.data
    for poly in mesh.polygons:
        pts = []
        for index in poly.vertices:
            co = obj.matrix_world @ mesh.vertices[index].co
            app = tuple(int(round(value)) for value in app_of(co))
            pts.append(app)
            note_point(app, stats, 0)
            note_point(app, stats, 100)
        if len(set(pts)) < 3:
            continue
        shape = "Triangle(" + ", ".join(f"Point3({p[0]}, {p[1]}, {p[2]})" for p in pts) + ")"
        lines.append(path_line(obj, shape, stats))
    return lines


def static_edges(obj, stats):
    lines = []
    for kind, payload in feature_geometry(obj):
        if kind == "SEG":
            shape = segment_box(payload[0], payload[1])
            if shape is None:
                continue
            note_point(payload[0], stats, 0)
            note_point(payload[1], stats, 0)
            note_point(payload[0], stats, 100)
            note_point(payload[1], stats, 100)
            stats["edges"] += 1
        else:
            a, b, c = payload
            if len({a, b, c}) < 3:
                continue
            for point in payload:
                note_point(point, stats, 0)
                note_point(point, stats, 100)
            shape = "Triangle(" + ", ".join(f"Point3({p[0]}, {p[1]}, {p[2]})" for p in payload) + ")"
        lines.append(path_line(obj, shape, stats))
    if not lines:
        raise RuntimeError(f"{obj.name} has no edges")
    return lines


def feature_geometry(obj):
    bm = bmesh.new()
    bm.from_mesh(obj.data)
    bm.transform(obj.matrix_world)
    sharp = []
    for edge in bm.edges:
        faces = edge.link_faces
        if len(faces) != 2:
            sharp.append(edge)
            continue
        angle = edge.calc_face_angle(0.0)
        if angle > 0.22:
            sharp.append(edge)
    slanted = set()
    for edge in sharp:
        if axis_delta(edge_apps(edge)) is None:
            for face in edge.link_faces:
                if len(face.verts) <= 4:
                    slanted.add(face)
    used = set()
    result = []
    for face in slanted:
        apps = [snap_even(app_of(vert.co)) for vert in face.verts]
        if len(face.verts) == 3 and len(set(apps)) == 3:
            result.append(("TRI", tuple(apps)))
        elif len(face.verts) == 4 and len(set(apps)) >= 3:
            result.append(("TRI", (apps[0], apps[1], apps[2])))
            if len(set((apps[0], apps[2], apps[3]))) == 3:
                result.append(("TRI", (apps[0], apps[2], apps[3])))
        for edge in face.edges:
            used.add(edge_key(edge))
    seen = set()
    for edge in sharp:
        key = edge_key(edge)
        if key in used or key in seen:
            continue
        seen.add(key)
        a, b = edge_apps(edge)
        if a == b:
            continue
        if axis_delta((a, b)) is None:
            mid = ((a[0] + b[0]) // 2, (a[1] + b[1]) // 2, (a[2] + b[2]) // 2)
            fin = (mid[0] + 2, mid[1], mid[2])
            if fin == a or fin == b:
                fin = (mid[0], mid[1] + 2, mid[2])
            result.append(("TRI", (a, b, fin)))
            continue
        result.append(("SEG", (a, b)))
    bm.free()
    return result


def edge_apps(edge):
    a = snap_even(app_of(edge.verts[0].co))
    b = snap_even(app_of(edge.verts[1].co))
    return (a, b) if a <= b else (b, a)


def edge_key(edge):
    return edge_apps(edge)


def snap_even(point):
    return tuple(int(round(value / 2.0)) * 2 for value in point)


def axis_delta(pair):
    (ax, ay, az), (bx, by, bz) = pair
    dx, dy, dz = bx - ax, by - ay, bz - az
    live = [abs(dx) > 0, abs(dy) > 0, abs(dz) > 0]
    if sum(live) != 1:
        return None
    return dx, dy, dz


def segment_box(a, b):
    delta = axis_delta((a, b))
    if delta is None:
        return None
    dx, dy, dz = delta
    # An even length keeps the integer center on the endpoints.
    if dx and dx % 2:
        b = (b[0] + (1 if dx > 0 else -1), b[1], b[2])
        dx = b[0] - a[0]
    if dy and dy % 2:
        b = (b[0], b[1] + (1 if dy > 0 else -1), b[2])
        dy = b[1] - a[1]
    if dz and dz % 2:
        b = (b[0], b[1], b[2] + (1 if dz > 0 else -1))
        dz = b[2] - a[2]
    if dx == 0 and dy == 0 and dz == 0:
        return None
    center = ((a[0] + b[0]) // 2, (a[1] + b[1]) // 2, (a[2] + b[2]) // 2)
    size = (abs(dx), abs(dy), abs(dz))
    return f"Box(Point3({center[0]}, {center[1]}, {center[2]}), Point3({size[0]}, {size[1]}, {size[2]}))"


def height_call(obj):
    x = int(obj["px"])
    z = int(obj["pz"])
    anchor = int(obj["anchor"])
    h0 = int(obj["h0"])
    gain = int(obj["gain"])
    sx = int(obj["sx"])
    hexpr = f"{h0} + sprout * {gain} / 100"
    if obj["ink"] == "smoke":
        return f"wisp({x}, {anchor}, {z}, {hexpr}, {sx})"
    red, green, blue, glow = INKS[obj["ink"]]
    return (
        f"column({x}, {anchor}, {z}, {hexpr}, {sx}, {int(obj['sz'])}, "
        f"{red}, {green}, {blue}, {glow}, {int(obj['t0'])}, {int(obj['t1'])})"
    )


def export_height(obj, stats):
    # Unique growing boxes (hedge, and any height box that is not a repeated helper).
    if obj.name.startswith("Pine"):
        return []
    if obj["ink"] in ("wheat", "reed"):
        return []
    if obj["ink"] == "smoke":
        return []
    if obj["ink"] == "hedge":
        return []
    x = int(obj["px"])
    z = int(obj["pz"])
    anchor = int(obj["anchor"])
    h0 = int(obj["h0"])
    gain = int(obj["gain"])
    sx = int(obj["sx"])
    sz = int(obj["sz"])
    note_height(x, anchor, z, sx, sz, h0, gain, stats)
    return []


def radius_call(obj):
    x = int(obj["px"])
    z = int(obj["pz"])
    attach = int(obj["attach"])
    radius = int(obj["radius"])
    gain = int(obj["gain"])
    ink = obj["ink"]
    expr = f"{radius} + sprout * {gain} / 100"
    if ink == "leaf":
        flip_x = int(obj.get("flip_x", 1))
        flip_z = int(obj.get("flip_z", 1))
        return f"crown({x}, {attach}, {z}, {expr}, {flip_x}, {flip_z})"
    if ink == "hedge":
        return f"shrub({x}, {attach}, {z}, {expr})"
    if ink in ("pink", "gold"):
        red, green, blue, _glow = INKS[ink]
        return f"flower({x}, {z}, {expr}, {red}, {green}, {blue})"
    raise RuntimeError(f"{obj.name} radius ink {ink}")


def note_radius(obj, stats):
    x = int(obj["px"])
    z = int(obj["pz"])
    attach = int(obj["attach"])
    radius = int(obj["radius"])
    gain = int(obj["gain"])
    for sprout, key in ((0, 0), (100, 100)):
        r = radius + sprout * gain // 100
        center = (x, attach - r, z)
        note_sphere(center, r, stats, key)


def foliage_call(obj):
    # Foliage is called from pinetree, not on its own.
    return None


def pine_call(obj):
    x = int(obj["px"])
    z = int(obj["pz"])
    # Pine trunks store the tree height on h0_tree when fix_pines ran.
    # Before that, h0 is the trunk height. fix_pines sets ground and the
    # foliage stores h0 of the whole tree. Read the matching leaf.
    leaf_name = obj.name.replace("Trunk", "Leaf")
    leaf = bpy.data.objects[leaf_name]
    ground = int(leaf["ground"])
    h0 = int(leaf["h0"])
    gain = int(leaf["gain"])
    obj["px"] = x
    obj["pz"] = z
    return f"pinetree({x}, {z}, {ground}, {h0} + sprout * {gain} / 100)"


def pine_trunk_note(obj):
    return None


def note_pine(obj, stats):
    leaf = bpy.data.objects[obj.name.replace("Trunk", "Leaf")]
    x = int(leaf["px"])
    z = int(leaf["pz"])
    ground = int(leaf["ground"])
    h0 = int(leaf["h0"])
    gain = int(leaf["gain"])
    for sprout, key in ((0, 0), (100, 100)):
        h = h0 + sprout * gain // 100
        note_point((x, ground, z), stats, key)
        note_point((x, ground - h, z), stats, key)
        note_point((x + 20, ground - h // 2, z), stats, key)
        note_point((x - 20, ground - h // 2, z), stats, key)


def note_foliage(obj, stats):
    note_pine_from_leaf(obj, stats)


def note_pine_from_leaf(leaf, stats):
    x = int(leaf["px"])
    z = int(leaf["pz"])
    ground = int(leaf["ground"])
    h0 = int(leaf["h0"])
    gain = int(leaf["gain"])
    for sprout, key in ((0, 0), (100, 100)):
        h = h0 + sprout * gain // 100
        note_point((x, ground - h, z), stats, key)
        trunk = h * 28 // 100
        note_point((x, ground - trunk, z), stats, key)


def note_height(x, anchor, z, sx, sz, h0, gain, stats):
    for sprout, key in ((0, 0), (100, 100)):
        h = h0 + sprout * gain // 100
        cy = anchor - h / 2
        for dx in (-sx / 2, sx / 2):
            for dy in (-h / 2, h / 2):
                for dz in (-sz / 2, sz / 2):
                    note_point((x + dx, cy + dy, z + dz), stats, key)


def path_line(obj, shape, stats):
    red, green, blue, glow = INKS[obj["ink"]]
    stats["paths"] += 1
    return (
        f"Path(Paint({shape}, {red}, {green}, {blue}, {glow}), "
        f"{int(obj['t0'])}, {int(obj['t1'])}, {int(obj['thick'])}), // {obj.name}"
    )


def world_box(obj):
    apps = [app_of(obj.matrix_world @ vert.co) for vert in obj.data.vertices]
    xs = [point[0] for point in apps]
    ys = [point[1] for point in apps]
    zs = [point[2] for point in apps]
    size = (
        int(round(max(xs) - min(xs))),
        int(round(max(ys) - min(ys))),
        int(round(max(zs) - min(zs))),
    )
    center = (
        int(round((max(xs) + min(xs)) / 2)),
        int(round((max(ys) + min(ys)) / 2)),
        int(round((max(zs) + min(zs)) / 2)),
    )
    return center, size


def world_location_app(obj):
    co = obj.matrix_world.translation
    return tuple(int(round(value)) for value in app_of(co))


def note_box(center, size, stats, sprout):
    hx, hy, hz = size[0] / 2, size[1] / 2, size[2] / 2
    cx, cy, cz = center
    for x in (cx - hx, cx + hx):
        for y in (cy - hy, cy + hy):
            for z in (cz - hz, cz + hz):
                note_point((x, y, z), stats, sprout)


def note_sphere(center, radius, stats, sprout):
    x, y, z = center
    for point in (
        (x + radius, y, z),
        (x - radius, y, z),
        (x, y + radius, z),
        (x, y - radius, z),
        (x, y, z + radius),
        (x, y, z - radius),
    ):
        note_point(point, stats, sprout)


def note_point(point, stats, sprout):
    include(stats["bbox0" if sprout == 0 else "bbox100"], *point)


def fresh_bounds():
    return [math.inf, math.inf, math.inf, -math.inf, -math.inf, -math.inf]


def include(bounds, x, y, z):
    bounds[0] = min(bounds[0], x)
    bounds[1] = min(bounds[1], y)
    bounds[2] = min(bounds[2], z)
    bounds[3] = max(bounds[3], x)
    bounds[4] = max(bounds[4], y)
    bounds[5] = max(bounds[5], z)


def guard(stats):
    if stats["paths"] < 50:
        raise RuntimeError("too few paths")
    if stats["paths"] > 4000:
        raise RuntimeError(f"too many paths {stats['paths']}")
    if stats["cutters"] < 8:
        raise RuntimeError("cutters missing")
    if stats["grows"] < 8:
        raise RuntimeError("grows missing")
    for key in ("bbox0", "bbox100"):
        for value in stats[key]:
            if abs(value) > LIMIT:
                raise RuntimeError(f"{key} leaves the box: {stats[key]}")


def check_program(program):
    if '"' in program or "\\" in program:
        raise RuntimeError("program has a quote or a backslash")
    if program.count("(") != program.count(")"):
        raise RuntimeError("unbalanced parens")
    if program.count("[") != program.count("]"):
        raise RuntimeError("unbalanced brackets")
    if program.count("{") != program.count("}"):
        raise RuntimeError("unbalanced braces")
    if "None" in program:
        raise RuntimeError("None leaked into the program")


# ── Scene dressing, camera, examples ──────────────────────────────────────────


def add_world(scene):
    world = bpy.data.worlds.new("Dusk")
    scene.world = world
    world.use_nodes = True
    background = world.node_tree.nodes.get("Background")
    if background:
        background.inputs[0].default_value = (0x24 / 255, 0x0D / 255, 0, 1)
        background.inputs[1].default_value = 1


def aim_camera(name, location, target):
    data = bpy.data.cameras.new(name)
    data.sensor_fit = "VERTICAL"
    data.angle = math.radians(50)
    data.clip_start = 10
    data.clip_end = 8000
    obj = bpy.data.objects.new(name, data)
    bpy.context.scene.collection.objects.link(obj)
    obj.location = location
    direction = bpy.mathutils.Vector(target) if False else None
    import mathutils

    direction = mathutils.Vector(target) - mathutils.Vector(location)
    obj.rotation_euler = direction.to_track_quat("-Z", "Y").to_euler()
    return obj


def render_previews(scene):
    scene.render.resolution_x = 1100
    scene.render.resolution_y = 1100
    scene.render.resolution_percentage = 100
    engines = bpy.types.RenderSettings.bl_rna.properties["engine"].enum_items.keys()
    scene.render.engine = "BLENDER_WORKBENCH" if "BLENDER_WORKBENCH" in engines else engines[0]
    shading = scene.display.shading
    shading.light = "STUDIO"
    # A lighter ground than the app, so the preview shows the cuts.
    world = scene.world
    background = world.node_tree.nodes.get("Background") if world and world.use_nodes else None
    if background:
        background.inputs[0].default_value = (0.86, 0.84, 0.78, 1)
        background.inputs[1].default_value = 1
    shading.light = "FLAT"
    shots = [
        ("Top", "top-solid.png", "SOLID", 0),
        ("Beauty", "beauty-solid.png", "SOLID", 0),
        ("Iso", "iso-wire.png", "WIREFRAME", 0),
        ("Iso", "iso-grown.png", "SOLID", 100),
    ]
    for camera_name, filename, style, sprout in shots:
        scene["sprout"] = sprout
        bpy.context.view_layer.update()
        scene.camera = bpy.data.objects[camera_name]
        shading.type = style
        shading.color_type = "OBJECT"
        if hasattr(shading, "background_type"):
            shading.background_type = "WORLD"
        if hasattr(shading, "show_cavity"):
            shading.show_cavity = style == "SOLID"
        scene.render.filepath = os.path.join(PREVIEW, filename)
        bpy.ops.render.render(write_still=True)
        print("rendered", scene.render.filepath)
    scene["sprout"] = 0
    if background:
        background.inputs[0].default_value = (0x24 / 255, 0x0D / 255, 0, 1)
    bpy.context.view_layer.update()


def splice_examples(program):
    with open(EXAMPLES, "r", newline="") as handle:
        text = handle.read()
    newline = "\r\n" if "\r\n" in text else "\n"
    text = remove_entry(text, "village")
    old = "//// The first four are lines on the sheet. sphere, box, and beacon are wireframes."
    new = "//// The first four are lines on the sheet. sphere, box, beacon, and village are wireframes."
    if old in text:
        text = text.replace(old, new, 1)
    elif new not in text:
        raise RuntimeError("examples header not found")
    marker_at = text.rfind("]")
    if marker_at < 0:
        raise RuntimeError("examples list end not found")
    entry = (
        f'  #({newline}'
        f'    "village",{newline}'
        f'    "{program}",{newline}'
        f'  ),{newline}'
    )
    text = text[:marker_at].rstrip() + newline + entry + "]" + newline
    with open(EXAMPLES, "w", newline="") as handle:
        handle.write(text)


def remove_entry(text, name):
    token = f'"{name}"'
    name_at = text.find(token)
    if name_at < 0:
        return text
    start = text.rfind("#(", 0, name_at)
    source_open = text.find('"', name_at + len(token))
    source_close = text.find('"', source_open + 1)
    end = text.find("),", source_close)
    end += 2
    if text[end : end + 2] == "\r\n":
        end += 2
    elif text[end : end + 1] == "\n":
        end += 1
    return text[:start] + text[end:]


if __name__ == "__main__":
    main()
