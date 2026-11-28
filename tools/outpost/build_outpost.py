# Build a Perlin mountain forest in Blender, then read it back as the
# draw-language program appended to src/examples.gleam.
#
# The corner nearest the opening camera is a flat shelf, and that is where the
# outpost sits. The other three corners rise into mountains. Three layers of
# Perlin noise shape those mountains. The app never fills a face, so a steep
# slope becomes a dense band of contour strokes. Snow hangs off the summits in
# tongues, and the stone shows between them. A grass field runs under the cabin
# and out to that stone. The cabin is a log frame.
#
# App space: y grows downward, z = 0 is the sheet, +z comes toward the opening
# camera. Blender is Z-up, so a Blender point (x, y, z) is app (x, -z, y).
#
# Run:
#   blender --background --python tools/outpost/build_outpost.py

import math
import os
import random

import bmesh
import bpy
from mathutils import Vector
from mathutils import noise as bl_noise

ROOT = os.path.dirname(os.path.abspath(__file__))
PREVIEW = os.path.join(ROOT, "preview")
BLEND = os.path.join(ROOT, "outpost.blend")
PROGRAM = os.path.join(ROOT, "outpost.gleam")
EXAMPLES = os.path.normpath(os.path.join(ROOT, "..", "..", "src", "examples.gleam"))

LIMIT = 470
FLOOR = 10
WATER = 28
# The opening camera sits on the +x, +z side and looks at the origin, so this
# corner of the ground is the foreground. The other three corners are peaks.
PAD = (190, 250)
LAKE = (318, 148)
CELL = 22
PEAKS = ((-150, -200), (210, -170), (-170, 230))

INKS = {
    "earth": (128, 96, 58, 22),
    "ridge": (176, 132, 78, 40),
    "grass": (124, 176, 78, 26),
    "meadow": (108, 164, 70, 36),
    "sod": (72, 112, 48, 12),
    "path": (186, 142, 78, 28),
    "water": (72, 176, 188, 80),
    "stone": (92, 102, 118, 14),
    "snow": (246, 250, 255, 58),
    "timber": (176, 98, 46, 32),
    "wood": (112, 64, 34, 22),
    "thatch": (168, 124, 54, 24),
    "door": (72, 36, 18, 14),
    "glass": (255, 186, 96, 220),
    "leaf": (48, 118, 62, 30),
    "pine": (36, 92, 58, 24),
    "trunk": (102, 64, 32, 16),
    "hedge": (64, 112, 48, 20),
    "smoke": (186, 188, 196, 22),
    "flame": (255, 160, 64, 240),
    "moon": (255, 244, 220, 280),
    "star": (255, 236, 204, 160),
    "lantern": (255, 176, 78, 250),
    "gold": (240, 198, 78, 90),
}

# Branch graphs at crown radius 100. y is app y: negative is up.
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

# Marching-squares edge pairs. Bit i is set when corner i is at or above the
# contour (smaller app y). Corners run (x, z), (x+s, z), (x+s, z+s), (x, z+s).
SQUARE = {
    1: [(3, 0)],
    2: [(0, 1)],
    3: [(3, 1)],
    4: [(1, 2)],
    5: [(3, 0), (1, 2)],
    6: [(0, 2)],
    7: [(3, 2)],
    8: [(2, 3)],
    9: [(0, 2)],
    10: [(0, 1), (2, 3)],
    11: [(1, 2)],
    12: [(1, 3)],
    13: [(0, 1)],
    14: [(0, 3)],
}


def main():
    reset_scene()
    scene = bpy.context.scene
    scene["sprout"] = 0
    try:
        scene.id_properties_ui("sprout").update(min=0, max=100, soft_min=0, soft_max=100)
    except Exception as err:
        print("sprout ui", err)

    home = collection("Outpost")
    cutters = collection("Cutters")
    grows = collection("Grows")
    source = collection("Source")
    for item in (home, cutters, grows, source):
        scene.collection.children.link(item)

    note = bpy.data.texts.new("Outpost")
    note.write(
        "The near corner is the outpost, on a grass field that runs to the stone.\n"
        "Snow hangs down the peaks. The stone shows under the tongues.\n"
        "sprout 0 to 100 matches the shape slider and grows the forest and the fire.\n"
    )

    order = []

    def link(obj, ink, part, kind, t0, t1, thick, grow="NONE"):
        if obj.name not in home.objects:
            home.objects.link(obj)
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

    build(link, cutters, grows, source)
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
    scene.camera = bpy.data.objects["Iso"]
    bpy.ops.wm.save_as_mainfile(filepath=BLEND)
    splice_examples(program)
    print("wrote", BLEND)
    print("wrote", PROGRAM)


def reset_scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def collection(name):
    return bpy.data.collections.new(name)


def blender_of(x, y, z):
    return (float(x), float(z), float(-y))


def app_of(co):
    return (co.x, -co.z, co.y)


def even(value):
    number = int(round(float(value) / 2.0)) * 2
    return max(-464, min(464, number))


def perl(x, z, freq, seed):
    # One octave of Perlin noise, about -1 to 1.
    point = Vector((x * freq, z * freq, seed))
    try:
        return bl_noise.noise(point, noise_basis="PERLIN_ORIGINAL")
    except TypeError:
        return bl_noise.noise(point)


def field(x, z):
    # Three layers. The first is the mountain mass, the second pinches ridges,
    # the third is a small wander so a contour is not a smooth oval.
    huge = perl(x, z, 0.0034, 0.4) * 0.5 + 0.5
    ridge = 1 - abs(perl(x, z, 0.0074, 2.6))
    fine = perl(x, z, 0.016, 5.4) * 0.5
    raw = huge * 0.58 + ridge * 0.32 + fine * 0.10
    return max(0.0, min(1.15, raw ** 0.65))


def shelf_weight(x, z):
    # 1 on the camera shelf, 0 once the ground has become mountain.
    s = x + z
    if s >= 400:
        return 1.0
    if s <= 150:
        return 0.0
    t = (s - 150) / 250.0
    t = t * t * (3 - 2 * t)
    return t


def mountain_mask(x, z):
    # 0 under the outpost. Rises quickly off the shelf, then stands highest
    # at the three corners that are not the camera corner.
    shelf = shelf_weight(x, z)
    if shelf > 0.98:
        return 0.0
    s = x + z
    if s > 240:
        base = 0.0
    elif s < -60:
        base = 0.82
    else:
        t = (240 - s) / 300.0
        t = t * t * (3 - 2 * t)
        base = 0.82 * t
    peak = 0.0
    for px, pz in PEAKS:
        d = math.hypot((x - px) / 250.0, (z - pz) / 230.0)
        if d < 1:
            peak = max(peak, (1 - d) ** 1.35)
    return max(0.0, min(1.0, (base + 0.42 * peak) * (1 - shelf)))


_CHANNEL = None


def channel_samples():
    global _CHANNEL
    if _CHANNEL is not None:
        return _CHANNEL
    points = []
    for i in range(18):
        t = i / 17
        x = -20 + (LAKE[0] + 20) * t + 34 * math.sin(math.pi * t)
        z = -230 + (LAKE[1] + 230) * t - 18 * math.sin(2.1 * t)
        points.append((x, z))
    _CHANNEL = points
    return points


def channel_query(x, z):
    best = 1e9
    best_t = 0.0
    points = channel_samples()
    last = len(points) - 1
    for index, (px, pz) in enumerate(points):
        dist = math.hypot(x - px, z - pz)
        if dist < best:
            best = dist
            best_t = index / last
    return best, best_t


def bed_y(t):
    eased = 1 - (1 - t) ** 2
    return -250 + (WATER - (-250)) * eased


_GROUND = {}


def ground_y(x, z):
    key = (int(round(x)), int(round(z)))
    cached = _GROUND.get(key)
    if cached is not None:
        return cached
    relief = 0.42 + 0.58 * field(x, z)
    y = FLOOR - 500 * mountain_mask(x, z) * relief
    dist, along = channel_query(x, z)
    if dist < 30:
        bed = bed_y(along)
        if bed > y:
            weight = 1 - (dist / 30) ** 2
            y = y + (bed - y) * weight
    y = apply_pad(x, z, y)
    y = max(-400, min(70, int(round(y))))
    _GROUND[key] = y
    return y


def apply_pad(x, z, y):
    distance = math.hypot(x - PAD[0], z - PAD[1])
    if distance > 108:
        return y
    if distance < 76:
        return FLOOR
    t = (distance - 76) / 32
    return FLOOR * (1 - t) + y * t


def in_pad(x, z):
    return math.hypot(x - PAD[0], z - PAD[1]) < 84


def in_lake(x, z):
    return math.hypot(x - LAKE[0], z - LAKE[1]) < lake_radius(x, z) + 6


def lake_radius(x, z):
    ang = math.atan2(z - LAKE[1], x - LAKE[0])
    return 42 + 14 * math.sin(3 * ang) + 8 * perl(math.cos(ang) * 30, math.sin(ang) * 30, 0.04, 6.2)


# ── Scene ─────────────────────────────────────────────────────────────────────


def build(link, cutters, grows, source):
    terrain_mesh(source)
    contours(link)
    grass(link)
    water(link, source)
    camp(link, cutters, grows)
    forest(link, grows)
    sky(link, grows)


def terrain_mesh(source):
    # The blend holds the actual displaced surface. The drawing uses contours
    # of the same height field, not this grid's edges.
    xs = list(range(-442, 443, CELL))
    zs = list(range(-442, 443, CELL))
    verts = []
    for z in zs:
        for x in xs:
            verts.append(blender_of(x, ground_y(x, z), z))
    faces = []
    stride = len(xs)
    for j in range(len(zs) - 1):
        for i in range(len(xs) - 1):
            a = j * stride + i
            faces.append((a, a + 1, a + stride + 1, a + stride))
    mesh = bpy.data.meshes.new("PerlinTerrain")
    mesh.from_pydata(verts, [], faces)
    mesh.update()
    obj = bpy.data.objects.new("PerlinTerrain", mesh)
    red, green, blue, _glow = INKS["earth"]
    obj.color = (red / 255, green / 255, blue / 255, 1)
    obj["layers"] = "perlin 0.0034, ridge 0.0074, fine 0.016"
    source.objects.link(obj)
    ys = [ground_y(x, z) for x in xs for z in zs]
    print("terrain y", min(ys), max(ys), "samples", len(ys))
    print("pad", ground_y(PAD[0], PAD[1]), "peaks", [ground_y(x, z) for x, z in PEAKS])


def contours(link):
    xs = list(range(-442, 443, CELL))
    zs = list(range(-442, 443, CELL))
    height = {(x, z): ground_y(x, z) for x in xs for z in zs}
    peak = min(height.values())
    levels = []
    level = even(peak + 16)
    while level < FLOOR - 14:
        levels.append(level)
        level += 16
    span = max(1, len(levels) - 1)
    stone_n = 0
    snow_n = 0
    # Stone is linked first. Snow is linked after every stone contour, so a
    # tongue paints over the rock where the two cross on the screen.
    pending = []
    for index, level in enumerate(levels):
        chains = march(xs, zs, height, level)
        if not chains:
            continue
        stone, snow = split_snow(chains)
        # levels[0] is the peak. The foot of the range is drawn first.
        t0 = 8 * (len(levels) - 1 - index) // span
        if stone:
            stone_n += segments(stone)
            add_strokes(link, f"Stone{level}", "stone", "land", stone, t0, t0 + 6, 2)
        if snow:
            snow_n += segments(snow)
            # The cap starts as the peaks are drawn, then the tongues follow
            # it downhill.
            drip = 8 + 8 * index // span
            pending.append((level, snow, drip, segments(snow)))
    for level, snow, drip, _count in pending:
        add_strokes(link, f"Snow{level}", "snow", "land", snow, drip, drip + 6, 2)
    print("contour segments", stone_n, "stone", snow_n, "snow", "levels", levels)
    print("snow by level", [(level, count) for level, _snow, _drip, count in pending])


def segments(chains):
    return sum(max(0, len(chain) - 1) for chain in chains)


def split_snow(chains):
    stone = []
    snow = []
    buckets = {"stone": stone, "snow": snow}
    for chain in chains:
        kind = None
        run = []
        for point in chain:
            here = "snow" if snowy(point[0], point[1], point[2]) else "stone"
            if here == kind:
                run.append(point)
                continue
            if len(run) >= 2:
                buckets[kind].append(run)
            run = [point] if not run else [run[-1], point]
            kind = here
        if len(run) >= 2:
            buckets[kind].append(run)
    return stone, snow


_PEAK_SITES = None


def peak_sites():
    global _PEAK_SITES
    if _PEAK_SITES is None:
        _PEAK_SITES = tuple((px, pz, ground_y(px, pz)) for px, pz in PEAKS)
    return _PEAK_SITES


def snowy(x, y, z):
    # A summit cap, plus a few tongues that hang farther down that face.
    # The reach changes with direction, so the snow line droops instead of
    # sitting at one height. Stone fills everything the tongues do not cover.
    nearest = None
    for px, pz, py in peak_sites():
        dist = math.hypot(x - px, z - pz)
        if nearest is None or dist < nearest[0]:
            nearest = (dist, px, pz, py)
    dist, px, pz, py = nearest
    drop = y - py
    if drop < 0 or drop > 340 or dist > 320:
        return False
    ang = math.atan2(z - pz, x - px)
    ang += 0.4 * perl(x, z, 0.005, 4.2)
    phase = (px - pz) * 0.02
    # Three tongues. Between them the crown is thin, so the same contour
    # is stone in one place and snow in another.
    lobe = math.cos(3 * ang + phase)
    tongue = max(0.0, lobe) ** 1.7
    sag = perl(x, z, 0.008, 6.8)
    cap = 16 + 48 * max(0.0, math.cos(5 * ang - phase)) ** 2
    reach = cap + (210 + 90 * sag) * tongue
    return drop < reach and dist < 48 + reach


def grass(link):
    # One mat, from the foreground through the ground under the cabin and up
    # the toe until it meets the stone. on_field ends the strokes, so the
    # edge follows the mountain instead of a rectangle.
    cx, cz = PAD
    x_lo, x_hi = -100, cx + 190
    z_lo, z_hi = -60, cz + 190
    rows = []
    cross = []
    for z0 in range(z_lo, z_hi, 9):
        chain = []
        for x in range(x_lo, x_hi, 11):
            point = field_point(x, z0, 6.1)
            if point is None:
                commit(rows, chain)
                chain = []
                continue
            if not chain or point != chain[-1]:
                chain.append(point)
        commit(rows, chain)
    for x0 in range(x_lo, x_hi, 13):
        chain = []
        for z in range(z_lo, z_hi, 12):
            point = field_cross(x0, z, 7.3)
            if point is None:
                commit(cross, chain)
                chain = []
                continue
            if not chain or point != chain[-1]:
                chain.append(point)
        commit(cross, chain)

    rng = random.Random(7)
    blades = []
    tufts = 0
    tries = 0
    while tufts < 90 and tries < 500:
        tries += 1
        x = cx + rng.randint(-240, 220)
        z = cz + rng.randint(-210, 190)
        if not on_field(x, z) or under_roof(x, z):
            continue
        y = ground_y(x, z)
        for _blade in range(2):
            tip = (
                even(x + rng.randint(-5, 5)),
                even(y - rng.randint(5, 9)),
                even(z + rng.randint(-4, 4)),
            )
            base = (even(x), even(y), even(z))
            if tip != base:
                blades.append([base, tip])
        tufts += 1
    print("grass rows", segments(rows), "cross", segments(cross), "tufts", tufts)
    if rows:
        add_strokes(link, "Meadow", "meadow", "land", rows, 0, 6, 2)
    if cross:
        add_strokes(link, "Sod", "sod", "land", cross, 0, 5, 2)
    if blades:
        add_strokes(link, "Grass", "grass", "land", blades, 0, 6, 1)


def commit(chains, chain):
    if len(chain) >= 2:
        chains.append(list(chain))


def field_point(x, z, seed):
    sag = int(round(5 * perl(x, z, 0.018, seed)))
    zz = z + sag
    if not on_field(x, zz):
        return None
    return (even(x), even(ground_y(x, zz)), even(zz))


def field_cross(x, z, seed):
    sag = int(round(5 * perl(x, z, 0.018, seed)))
    xx = x + sag
    if not on_field(xx, z):
        return None
    return (even(xx), even(ground_y(xx, z)), even(z))


def on_field(x, z):
    if x < -120 or z < -80 or x > 450 or z > 450:
        return False
    if in_lake(x, z):
        return False
    dist, _along = channel_query(x, z)
    y = ground_y(x, z)
    if dist < 16 and y > -10:
        return False
    # Climb the toe until the strokes sit among the lowest stone contours.
    return y >= -78


def under_roof(x, z):
    # Upright blades stay outside the buildings. The field itself runs under them.
    cx, cz = PAD
    if abs(x - cx) < 60 and abs(z - cz) < 46:
        return True
    if 160 <= x <= 218 and cz + 38 <= z <= cz + 108:
        return True
    if abs(x - (cx - 96)) < 24 and abs(z - (cz - 24)) < 24:
        return True
    if abs(x - (cx + 98)) < 30 and abs(z - (cz - 40)) < 26:
        return True
    return False


def march(xs, zs, height, level):
    segments = []
    for j in range(len(zs) - 1):
        for i in range(len(xs) - 1):
            corners = [
                (xs[i], zs[j]),
                (xs[i + 1], zs[j]),
                (xs[i + 1], zs[j + 1]),
                (xs[i], zs[j + 1]),
            ]
            mask = 0
            for bit, corner in enumerate(corners):
                if height[corner] <= level:
                    mask |= 1 << bit
            for left, right in SQUARE.get(mask, []):
                a = cross(corners, height, level, left)
                b = cross(corners, height, level, right)
                if a is None or b is None or a == b:
                    continue
                mid_x = (a[0] + b[0]) / 2
                mid_z = (a[2] + b[2]) / 2
                if shelf_weight(mid_x, mid_z) > 0.72:
                    continue
                if in_pad(mid_x, mid_z):
                    continue
                if in_lake(mid_x, mid_z) and ground_y(mid_x, mid_z) > WATER - 6:
                    continue
                if math.hypot(a[0] - b[0], a[2] - b[2]) < 8:
                    continue
                segments.append((a, b))
    return join_segments(segments)


def cross(corners, height, level, edge):
    pairs = ((0, 1), (1, 2), (2, 3), (3, 0))
    i, j = pairs[edge]
    ax, az = corners[i]
    bx, bz = corners[j]
    ay = height[(ax, az)]
    by = height[(bx, bz)]
    if ay == by:
        t = 0.5
    else:
        t = (level - ay) / (by - ay)
    t = max(0.0, min(1.0, t))
    return (even(ax + (bx - ax) * t), even(level), even(az + (bz - az) * t))


def join_segments(segments):
    # Stitch shared endpoints so a contour is one chain, not scattered ticks.
    unused = {(a, b) for a, b in segments}
    chains = []
    while unused:
        start, nxt = unused.pop()
        chain = [start, nxt]
        grew = True
        while grew:
            grew = False
            for a, b in list(unused):
                if a == chain[-1]:
                    chain.append(b)
                    unused.discard((a, b))
                    grew = True
                    break
                if b == chain[-1]:
                    chain.append(a)
                    unused.discard((a, b))
                    grew = True
                    break
        if len(chain) >= 2:
            chains.append(chain)
    return chains


def water(link, source):
    shore = lake_loop(1.0)
    add_strokes(link, "Shore", "water", "water", [shore], 6, 14, 2)
    add_strokes(link, "Current", "water", "water", [lake_loop(0.62)[:-4], lake_loop(0.34)[:-7]], 10, 18, 1)
    lake_mesh(source, shore)
    flow(link, "River", stream_points(), 8, 22)
    for index, seed in enumerate(PEAKS):
        course = trace(*seed)
        if len(course) >= 5:
            flow(link, f"Brook{index}", course, 10, 20)


def stream_points():
    points = []
    for x, z in channel_samples():
        _dist, along = channel_query(x, z)
        points.append((even(x), even(bed_y(along) - 4), even(z)))
    return points


def trace(x, z):
    points = []
    for _step in range(36):
        y = ground_y(x, z)
        points.append((even(x), even(y - 4), even(z)))
        if y >= WATER - 4 and in_lake(x, z):
            break
        best = None
        best_y = y
        for step in range(8):
            ang = math.tau * step / 8
            nx = x + math.cos(ang) * 18
            nz = z + math.sin(ang) * 18
            if abs(nx) > 450 or abs(nz) > 450 or in_pad(nx, nz):
                continue
            ny = ground_y(nx, nz)
            if ny > best_y + 1:
                best_y = ny
                best = (nx, nz)
        if best is None:
            break
        x, z = best
    return dedupe(points)


def flow(link, name, points, t0, t1):
    chains = ribbon(points, 5)
    if not chains:
        return
    pieces = 5
    count = max(len(chain) for chain in chains)
    for index in range(pieces):
        start = index * (count - 1) // pieces
        end = (index + 1) * (count - 1) // pieces + 1
        chunk = []
        for chain in chains:
            if chain is None:
                continue
            piece = chain[start:end] if len(chain) == count else chain
            if len(piece) >= 2:
                chunk.append(piece)
        if not chunk:
            continue
        begin = t0 + (t1 - t0) * index // pieces
        finish = begin + max(3, (t1 - t0) // pieces + 1)
        add_strokes(link, f"{name}{index}", "water", "water", chunk, begin, finish, 2)


def ribbon(points, half):
    points = dedupe(points)
    if len(points) < 2:
        return []
    left = []
    right = []
    for index, point in enumerate(points):
        if index == 0:
            tx = points[1][0] - point[0]
            tz = points[1][2] - point[2]
        elif index == len(points) - 1:
            tx = point[0] - points[index - 1][0]
            tz = point[2] - points[index - 1][2]
        else:
            tx = points[index + 1][0] - points[index - 1][0]
            tz = points[index + 1][2] - points[index - 1][2]
        length = math.hypot(tx, tz) or 1
        ox = -tz / length * half
        oz = tx / length * half
        left.append((even(point[0] + ox), point[1], even(point[2] + oz)))
        right.append((even(point[0] - ox), point[1], even(point[2] - oz)))
    chains = [dedupe(left), dedupe(right)]
    for index in range(0, len(points), 3):
        tie = dedupe([left[index], right[index]])
        if tie:
            chains.append(tie)
    return [chain for chain in chains if chain]


def lake_loop(scale):
    points = []
    steps = 16
    for i in range(steps):
        ang = math.tau * i / steps
        radius = lake_radius(LAKE[0] + math.cos(ang), LAKE[1] + math.sin(ang)) * scale
        points.append(
            (
                even(LAKE[0] + math.cos(ang) * radius),
                WATER - 2,
                even(LAKE[1] + math.sin(ang) * radius),
            )
        )
    points.append(points[0])
    return points


def lake_mesh(source, shore):
    verts = [blender_of(LAKE[0], WATER, LAKE[1])]
    for x, y, z in shore[:-1]:
        verts.append(blender_of(x, y, z))
    faces = [(0, i, i + 1) for i in range(1, len(shore) - 1)]
    faces.append((0, len(shore) - 1, 1))
    mesh = bpy.data.meshes.new("Lake")
    mesh.from_pydata(verts, [], faces)
    mesh.update()
    obj = bpy.data.objects.new("Lake", mesh)
    red, green, blue, _glow = INKS["water"]
    obj.color = (red / 255, green / 255, blue / 255, 1)
    source.objects.link(obj)


def camp(link, cutters, grows):
    cabin(link, cutters)
    tower(link, cutters)
    shed(link)
    crates(link)
    palisade(link)
    fire(link, grows)
    trail(link)
    jetty(link)


def cabin(link, cutters):
    size = (112, 68, 84)
    center = (PAD[0], FLOOR - size[1] // 2, PAD[1])
    obj = add_box_mesh("Cabin", center, size)
    cuts = [
        opening_cutter(cutters, "CutCabinDoor", center, size, "+z", -8, FLOOR - 12, 16, 26, False, True),
        opening_cutter(cutters, "CutCabinWindow", center, size, "+x", 6, FLOOR - 28, 16, 16, False),
    ]
    boolean_cut(obj, cuts)
    link(obj, "wood", "outpost", "EDGES", 16, 26, 2)
    roof(link, "CabinRoof", center, size, 22, 8, "thatch", 18, 28, rafters=7)
    cabin_trim(link, center, size)
    at, leaf = opening_leaf(center, size, "+x", 6, FLOOR - 28, 10, 10)
    add_box(link, "CabinGlass", "glass", "lights", at, leaf, 26, 34, 2)
    face_at, face_size = opening_leaf(center, size, "+z", -8, FLOOR - 11, 12, 20)
    add_box(link, "CabinDoor", "door", "outpost", face_at, (face_size[0], face_size[1], 4), 20, 28, 2)


def tower(link, cutters):
    size = (40, 176, 40)
    center = (PAD[0] - 96, FLOOR - size[1] // 2, PAD[1] - 24)
    obj = add_box_mesh("Tower", center, size)
    cuts = [
        opening_cutter(cutters, "CutTowerDoor", center, size, "+z", 0, FLOOR - 10, 12, 22, False, True),
        opening_cutter(cutters, "CutTowerWindow", center, size, "+x", 0, FLOOR - 120, 12, 16, False),
    ]
    boolean_cut(obj, cuts)
    link(obj, "wood", "outpost", "EDGES", 18, 30, 2)
    roof(link, "TowerRoof", center, size, 20, 4, "wood", 22, 32)
    at, leaf = opening_leaf(center, size, "+x", 0, FLOOR - 120, 6, 8)
    add_box(link, "TowerGlass", "glass", "lights", at, leaf, 28, 36, 2)
    gallery = (center[0], FLOOR - size[1] + 6, center[2])
    add_box(link, "Gallery", "timber", "outpost", gallery, (size[0] + 10, 4, size[2] + 10), 22, 32, 2)


def cabin_trim(link, center, size):
    # Log courses, a framed door and window, a porch down to the grass,
    # gable ties, and a chimney. The shell stays, as the shadow edge.
    cx, cy, cz = center
    sx, sy, sz = size
    x0, x1 = cx - sx // 2, cx + sx // 2
    z0, z1 = cz - sz // 2, cz + sz // 2
    top = cy - sy // 2
    logs = []
    frames = []

    def put(bucket, a, b):
        a = tuple(even(v) for v in a)
        b = tuple(even(v) for v in b)
        if a != b:
            bucket.append([a, b])

    door_x0, door_x1 = cx - 16, cx
    door_top = -16
    win_z0, win_z1 = cz - 2, cz + 14
    win_top, win_bot = -26, -10
    for y in range(8, top + 4, -10):
        front = z1 - 2
        if y > door_top:
            put(logs, (x0 + 4, y, front), (door_x0, y, front))
            put(logs, (door_x1, y, front), (x1 - 4, y, front))
        else:
            put(logs, (x0 + 4, y, front), (x1 - 4, y, front))
        side = x1 - 2
        if win_top <= y <= win_bot:
            put(logs, (side, y, z0 + 4), (side, y, win_z0))
            put(logs, (side, y, win_z1), (side, y, z1 - 4))
        else:
            put(logs, (side, y, z0 + 4), (side, y, z1 - 4))
        if (8 - y) // 10 % 2 == 0:
            put(logs, (x0 + 4, y, z0 + 2), (x1 - 4, y, z0 + 2))
            put(logs, (x0 + 2, y, z0 + 4), (x0 + 2, y, z1 - 4))
    add_strokes(link, "Logs", "timber", "outpost", logs, 16, 26, 2)

    for px, pz in ((x0, z0), (x1, z0), (x0, z1), (x1, z1)):
        add_box(
            link,
            f"Post{px}{pz}",
            "timber",
            "outpost",
            (px, cy, pz),
            (6, sy - 4, 6),
            16,
            26,
            2,
        )

    # Door frame, planks, and latch. The opening is the cut in the shell.
    fz = z1 - 1
    put(frames, (door_x0, FLOOR, fz), (door_x0, door_top, fz))
    put(frames, (door_x1, FLOOR, fz), (door_x1, door_top, fz))
    put(frames, (door_x0, door_top, fz), (door_x1, door_top, fz))
    put(frames, (door_x0 + 4, FLOOR - 1, fz), (door_x0 + 4, door_top + 2, fz))
    put(frames, (door_x1 - 4, FLOOR - 1, fz), (door_x1 - 4, door_top + 2, fz))
    put(frames, (door_x1 - 2, -6, fz + 1), (door_x1 + 2, -6, fz + 1))
    # Window frame and mullion on the lake side.
    wx = x1 - 1
    put(frames, (wx, win_bot, win_z0), (wx, win_top, win_z0))
    put(frames, (wx, win_bot, win_z1), (wx, win_top, win_z1))
    put(frames, (wx, win_top, win_z0), (wx, win_top, win_z1))
    put(frames, (wx, win_bot, win_z0), (wx, win_bot, win_z1))
    put(frames, (wx, (win_top + win_bot) // 2, win_z0), (wx, (win_top + win_bot) // 2, win_z1))
    put(frames, (wx, win_bot, (win_z0 + win_z1) // 2), (wx, win_top, (win_z0 + win_z1) // 2))
    add_strokes(link, "Frames", "timber", "outpost", frames, 18, 28, 2)

    # Gable ties climb the roof triangle on the side the camera sees.
    ridge_y = top - 22
    gable = []
    for step in (1, 2, 3):
        y = top + (ridge_y - top) * step // 4
        half = (sz // 2 + 8) * (4 - step) // 4
        put(gable, (x1 - 2, y, cz - half), (x1 - 2, y, cz + half))
    add_strokes(link, "Gable", "timber", "outpost", gable, 18, 28, 2)

    porch(link, cx, z1)
    chimney(link, cx, cz, ridge_y)
    for index, sx in enumerate((cx - 42, cx - 14, cx + 18, cx + 42)):
        add_box(
            link,
            f"Plinth{index}",
            "stone",
            "outpost",
            (sx, FLOOR - 2, z1 + 2),
            (16, 6, 8),
            16,
            24,
            2,
        )


def porch(link, cx, wall_z):
    # Deck, posts, beam, and two steps, so the door meets the grass.
    deck_z0 = wall_z + 4
    deck_z1 = wall_z + 36
    x0, x1 = cx - 28, cx + 24
    planks = []
    for z in range(deck_z0, deck_z1, 8):
        planks.append([(even(x0), 6, even(z)), (even(x1), 6, even(z))])
    planks.append([(even(x0), 6, even(deck_z0)), (even(x0), 6, even(deck_z1))])
    planks.append([(even(x1), 6, even(deck_z0)), (even(x1), 6, even(deck_z1))])
    add_strokes(link, "Porch", "timber", "outpost", planks, 18, 28, 2)
    add_box(link, "PorchPostL", "timber", "outpost", (x0, -8, deck_z1), (6, 28, 6), 18, 28, 2)
    add_box(link, "PorchPostR", "timber", "outpost", (x1, -8, deck_z1), (6, 28, 6), 18, 28, 2)
    add_strokes(
        link,
        "PorchBeam",
        "timber",
        "outpost",
        [[(even(x0), -22, even(deck_z1)), (even(x1), -22, even(deck_z1))]],
        18,
        28,
        2,
    )
    add_box(link, "Step1", "wood", "outpost", (cx - 2, 8, deck_z1 + 10), (40, 4, 12), 18, 26, 2)
    add_box(link, "Step2", "wood", "outpost", (cx - 2, 10, deck_z1 + 22), (48, 2, 12), 18, 26, 2)
    add_sphere(link, "Lantern", "lantern", "lights", (x1, -16, deck_z1), 4, 6, 28, 36, 2)


def chimney(link, cx, cz, ridge_y):
    x = cx - 30
    base = ridge_y + 16
    top = ridge_y - 28
    add_box(link, "Chimney", "stone", "outpost", (x, (base + top) // 2, cz), (14, base - top, 14), 20, 30, 2)
    courses = []
    y = base - 8
    while y > top:
        courses.append([(even(x - 8), even(y), even(cz - 8)), (even(x + 8), even(y), even(cz - 8))])
        courses.append([(even(x + 8), even(y), even(cz - 8)), (even(x + 8), even(y), even(cz + 8))])
        courses.append([(even(x + 8), even(y), even(cz + 8)), (even(x - 8), even(y), even(cz + 8))])
        courses.append([(even(x - 8), even(y), even(cz + 8)), (even(x - 8), even(y), even(cz - 8))])
        y -= 10
    add_strokes(link, "ChimneyCourses", "stone", "outpost", courses, 20, 30, 1)


def shed(link):
    size = (52, 40, 44)
    center = (PAD[0] + 98, FLOOR - size[1] // 2, PAD[1] - 40)
    add_box(link, "Shed", "wood", "outpost", center, size, 16, 26, 2)
    roof(link, "ShedRoof", center, size, 14, 4, "wood", 18, 28)


def crates(link):
    add_box(link, "Crate0", "wood", "outpost", (PAD[0] + 64, FLOOR - 8, PAD[1] + 46), (16, 16, 16), 18, 26, 2)
    add_box(link, "Crate1", "timber", "outpost", (PAD[0] + 82, FLOOR - 6, PAD[1] + 62), (12, 12, 14), 18, 26, 2)


def roof(link, name, center, size, rise, overhang, ink, t0, t1, rafters=0):
    cx, cy, cz = center
    sx, sy, sz = size
    top = cy - sy // 2
    ridge_y = top - rise
    x0, x1 = cx - sx // 2 - overhang, cx + sx // 2 + overhang
    z0, z1 = cz - sz // 2 - overhang, cz + sz // 2 + overhang
    ridge0 = (even(x0), even(ridge_y), even(cz))
    ridge1 = (even(x1), even(ridge_y), even(cz))
    eave = [
        (even(x0), even(top), even(z0)),
        (even(x1), even(top), even(z0)),
        (even(x1), even(top), even(z1)),
        (even(x0), even(top), even(z1)),
    ]
    chains = [
        [ridge0, ridge1],
        [eave[0], eave[1]],
        [eave[3], eave[2]],
        [ridge0, eave[0]],
        [ridge0, eave[3]],
        [ridge1, eave[1]],
        [ridge1, eave[2]],
    ]
    if rafters >= 3:
        for i in range(1, rafters - 1):
            x = even(x0 + (x1 - x0) * i / (rafters - 1))
            chains.append([(x, even(ridge_y), even(cz)), (x, even(top), even(z1))])
            chains.append([(x, even(ridge_y), even(cz)), (x, even(top), even(z0))])
    add_strokes(link, name, ink, "outpost", chains, t0, t1, 2)


def palisade(link):
    # Posts stand on the mountain side of the shelf, with a gate toward the slope.
    z = PAD[1] - 64
    for index, x in enumerate(range(PAD[0] - 108, PAD[0] + 109, 18)):
        if abs(x - (PAD[0] + 18)) < 14:
            continue
        add_box(
            link,
            f"Post{index}",
            "wood",
            "outpost",
            (x, FLOOR - 14, z),
            (6, 28, 6),
            14,
            22,
            2,
        )


def fire(link, grows):
    add_grow_box(
        link,
        "Flame",
        "flame",
        "lights",
        (PAD[0] + 36, FLOOR, PAD[1] + 62),
        (4, 4),
        10,
        12,
        24,
        34,
        2,
        grows,
        plume=True,
    )
    add_grow_box(
        link,
        "Smoke",
        "smoke",
        "sky",
        (PAD[0] + 38, FLOOR - 18, PAD[1] + 58),
        (5, 5),
        16,
        30,
        30,
        42,
        1,
        grows,
        plume=True,
    )


def trail(link):
    points = [
        (even(PAD[0] - 8), FLOOR - 1, even(PAD[1] + 50)),
        (even(PAD[0] + 48), FLOOR - 1, even(PAD[1] + 78)),
        (even(PAD[0] + 96), FLOOR - 1, even(PAD[1] + 24)),
        (even(LAKE[0] - 40), even(WATER - 6), even(LAKE[1] + 28)),
    ]
    chains = ribbon(points, 5)
    if chains:
        add_strokes(link, "Trail", "path", "outpost", chains, 12, 20, 2)


def jetty(link):
    chains = []
    for offset in (-18, 0, 18):
        chains.append(
            [
                (even(LAKE[0] + offset), WATER - 1, even(LAKE[1] + 42)),
                (even(LAKE[0] + offset // 2), WATER - 1, even(LAKE[1] + 6)),
            ]
        )
    add_strokes(link, "Jetty", "wood", "outpost", chains, 14, 22, 2)


def forest(link, grows):
    # Trees frame the shelf. None of them stand in front of the door.
    oak_at = [
        (-96, -78), (-24, -108), (62, -88), (118, -48),
        (-132, -28), (148, -8), (24, -150), (-48, -132),
        (168, -78), (-108, 8),
    ]
    oaks = 0
    for dx, dz in oak_at:
        x = PAD[0] + dx
        z = PAD[1] + dz
        if blocked(x, z):
            continue
        y = ground_y(x, z)
        if y < -50:
            continue
        trunk = 28 + (oaks % 4) * 4
        radius = 20 + (oaks % 3) * 4
        plant_oak(link, grows, oaks, x, y, z, trunk, radius, 6, 1 if oaks % 2 == 0 else -1, 1 if oaks % 3 else -1)
        oaks += 1
    print("oaks", oaks)
    pines = 0
    for x in range(-160, 340, 36):
        if pines >= 8:
            break
        for z in range(-200, 220, 32):
            if pines >= 8:
                break
            if shelf_weight(x, z) > 0.5 or blocked(x, z):
                continue
            y = ground_y(x, z)
            if y > -36 or y < -210:
                continue
            add_pine(link, grows, pines, x, z, 96 + (pines % 3) * 8, 12)
            pines += 1
    print("pines", pines)
    shrubs = 0
    for dx, dz in ((-70, -40), (80, -36), (40, -70), (-20, -55), (110, -20)):
        x = PAD[0] + dx
        z = PAD[1] + dz
        if blocked(x, z):
            continue
        add_grow_shrub(link, f"Shrub{shrubs}", x, ground_y(x, z), z, 12, 4, grows)
        shrubs += 1


def blocked(x, z):
    if in_pad(x, z):
        return True
    if in_lake(x, z) and ground_y(x, z) > WATER - 8:
        return True
    dist, _along = channel_query(x, z)
    if dist < 18:
        return True
    if z > PAD[1] + 24 and abs(x - PAD[0]) < 56:
        return True
    return False


def plant_oak(link, grows, index, x, y, z, trunk, radius, gain, flip_x, flip_z):
    add_box(
        link,
        f"Trunk{index}",
        "trunk",
        "wild",
        (even(x), y - trunk // 2, even(z)),
        (6 if trunk < 32 else 8, trunk, 6 if trunk < 32 else 8),
        10,
        18,
        2,
    )
    add_grow_crown(
        link,
        f"Canopy{index}",
        even(x),
        y - trunk,
        even(z),
        radius,
        gain,
        flip_x,
        flip_z,
        grows,
    )


def add_pine(link, grows, index, x, z, h0, gain):
    ground = even(ground_y(x, z))
    x = even(x)
    z = even(z)
    trunk_h = max(8, h0 * 28 // 100)
    trunk = add_grow_box(
        link,
        f"Pine{index}Trunk",
        "trunk",
        "wild",
        (x, ground, z),
        (8, 8),
        trunk_h,
        max(2, gain * 28 // 100),
        10,
        18,
        2,
        grows,
    )
    trunk["ground"] = ground
    trunk["tree_h"] = h0
    trunk["tree_gain"] = gain
    leaf = bpy.data.objects.new(f"Pine{index}Leaf", foliage_mesh())
    leaf.location = blender_of(x, ground - trunk_h, z)
    scale = max(1, h0 - trunk_h) / 100
    leaf.scale = (scale, scale, scale)
    leaf["kind"] = "FOLIAGE"
    leaf["part"] = "wild"
    leaf["ink"] = "pine"
    leaf["t0"] = 10
    leaf["t1"] = 18
    leaf["thick"] = 2
    leaf["grow"] = "FOLIAGE"
    leaf["px"] = x
    leaf["pz"] = z
    leaf["ground"] = ground
    leaf["h0"] = h0
    leaf["gain"] = gain
    red, green, blue, _glow = INKS["pine"]
    leaf.color = (red / 255, green / 255, blue / 255, 1)
    grows.objects.link(leaf)
    drive_foliage(leaf, x, z, ground, h0, gain)


def sky(link, grows):
    add_sphere(link, "Moon", "moon", "sky", (-110, -440, 30), 16, 10, 30, 42, 2)
    for index, (x, y, z) in enumerate(((50, -400, -90), (-210, -380, 70), (130, -410, 110), (-30, -420, -150))):
        add_sphere(link, f"Star{index}", "star", "sky", (x, y, z), 2, 4, 34, 44, 1)


def dedupe(chain):
    kept = []
    for point in chain:
        if not kept or point != kept[-1]:
            kept.append(point)
    return kept if len(kept) >= 2 else []


# ── Meshes ────────────────────────────────────────────────────────────────────


def add_strokes(link, name, ink, part, chains, t0, t1, thick):
    mesh = bpy.data.meshes.new(name)
    verts = []
    edges = []
    index = {}

    def vid(point):
        point = (int(point[0]), int(point[1]), int(point[2]))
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
        print("skip empty", name)
        return None
    mesh.from_pydata(verts, edges, [])
    mesh.update()
    obj = bpy.data.objects.new(name, mesh)
    return link(obj, ink, part, "EDGES", t0, t1, thick)


def add_box(link, name, ink, part, center, size, t0, t1, thick):
    return link(add_box_mesh(name, center, size), ink, part, "BOX", t0, t1, thick)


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
    if not faces:
        return None
    mesh.from_pydata(verts, [], faces)
    mesh.update()
    return link(bpy.data.objects.new(name, mesh), ink, part, "TRIS", t0, t1, thick)


def add_box_mesh(name, center, size):
    mesh = bpy.data.meshes.new(name)
    cx, cy, cz = center
    sx, sy, sz = size
    xs = (cx - sx / 2, cx + sx / 2)
    ys = (cy - sy / 2, cy + sy / 2)
    zs = (cz - sz / 2, cz + sz / 2)
    corners = [blender_of(xs[ix], ys[iy], zs[iz]) for iy in (0, 1) for iz in (0, 1) for ix in (0, 1)]
    faces = [(0, 2, 3, 1), (4, 5, 7, 6), (0, 1, 5, 4), (2, 6, 7, 3), (0, 4, 6, 2), (1, 3, 7, 5)]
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
    linked = link(obj, "leaf", "wild", "SPHERE", 10, 18, 2, grow="RADIUS")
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
    linked = link(obj, "hedge", "wild", "SPHERE", 12, 20, 1, grow="RADIUS")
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


def add_grow_box(link, name, ink, part, point, footprint, h0, gain, t0, t1, thick, grows, plume=False):
    x, anchor, z = point
    sx, sz = footprint
    obj = bpy.data.objects.new(name, box_from_anchor((sx, h0, sz)))
    obj.location = blender_of(x, anchor, z)
    obj["h0"] = h0
    obj["gain"] = gain
    obj["anchor"] = anchor
    obj["px"] = x
    obj["pz"] = z
    obj["sx"] = sx
    obj["sz"] = sz
    linked = link(obj, ink, part, "BOX", t0, t1, thick, grow="HEIGHT")
    drive_height(linked, h0, gain)
    grows.objects.link(linked)
    _ = plume
    return linked


def box_from_anchor(size):
    sx, sy, sz = size
    mesh = bpy.data.meshes.new("GrowBox")
    ys = (0, -sy)
    xs = (-sx / 2, sx / 2)
    zs = (-sz / 2, sz / 2)
    corners = [blender_of(xs[ix], ys[iy], zs[iz]) for iy in (0, 1) for iz in (0, 1) for ix in (0, 1)]
    faces = [(0, 2, 3, 1), (4, 5, 7, 6), (0, 1, 5, 4), (2, 6, 7, 3), (0, 4, 6, 2), (1, 3, 7, 5)]
    mesh.from_pydata(corners, [], faces)
    mesh.update()
    return mesh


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


def foliage_tris():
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


def drive_foliage(obj, x, z, ground, h0, gain):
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


def cutter_box(cutters, name, center, size):
    obj = add_box_mesh(name, center, size)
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
    _ = sy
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
    home = bpy.data.collections["Outpost"]
    if obj.name not in home.objects:
        home.objects.link(obj)
    close_mesh(obj)
    for cutter in cutters:
        close_mesh(cutter)
        mod = obj.modifiers.new(name=f"Cut{cutter.name}", type="BOOLEAN")
        mod.operation = "DIFFERENCE"
        mod.object = cutter
        solvers = [item.identifier for item in mod.bl_rna.properties["solver"].enum_items]
        for name in ("EXACT", "FLOAT", "MANIFOLD"):
            if name in solvers:
                mod.solver = name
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


# ── Export ────────────────────────────────────────────────────────────────────


def export_program(order):
    home = bpy.data.collections["Outpost"]
    grows = bpy.data.collections["Grows"]
    for obj in list(bpy.data.objects):
        if obj.get("kind") == "FOLIAGE" and obj.name not in home.objects:
            home.objects.link(obj)
            if obj.name not in grows.objects:
                grows.objects.link(obj)
            order.append(obj.name)
    bpy.context.scene["sprout"] = 0
    bpy.context.view_layer.update()

    by_name = {obj.name: obj for obj in bpy.data.objects}
    grouped = {name: [] for name in ("land", "water", "wild", "outpost", "lights", "sky")}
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
        "// The corner nearest the camera is the outpost. A grass field runs under the cabin and out to the stone.",
        "// The other three corners are mountains. Snow hangs down the peaks in tongues,",
        "// and the stone shows under it. The cabin is a log frame with a porch and rafters.",
        "// The shape slider grows the trees and the campfire.",
        "",
        "fn draw(shape_slider: Int) -> List(Path) {",
        "  list.flatten([",
        "    land(),",
        "    water(),",
        "    wild(shape_slider),",
        "    outpost(),",
        "    lights(shape_slider),",
        "    sky(shape_slider),",
        "  ])",
        "}",
        "",
    ]
    blocks.extend(emit_foliage_fn())
    blocks.extend(emit_helpers())
    for part in ("land", "water", "wild", "outpost", "lights", "sky"):
        calls = []
        paths = []
        for obj in grouped[part]:
            grow = obj.get("grow", "NONE")
            if grow not in (None, "NONE"):
                stats["grows"] += 1
                if obj.name not in grows.objects:
                    grows.objects.link(obj)
            if obj.get("kind") == "FOLIAGE":
                note_pine_leaf(obj, stats)
                continue
            if grow == "RADIUS":
                calls.append(radius_call(obj))
                note_radius(obj, stats)
                continue
            if grow == "HEIGHT":
                if obj.name.startswith("Pine") and obj["ink"] == "trunk":
                    calls.append(pine_call(obj))
                    note_pine(obj, stats)
                    continue
                calls.append(height_call(obj))
                note_height(obj, stats)
                continue
            paths.extend(export_static(obj, stats))
        calls = [call for call in calls if call]
        blocks.extend(emit_part(part, paths, calls, part in ("wild", "sky", "lights")))
    program = "\n".join(blocks).rstrip() + "\n"
    check_program(program)
    return program, stats


def emit_helpers():
    lines = [
        "fn crown(x: Int, attach: Int, z: Int, r: Int, sx: Int, sz: Int) -> List(Path) {",
        "  [",
    ]
    for start, end in OAK:
        lines.append("    " + limb_call(start, end, "48, 118, 62, 30", "10, 18") + ",")
    lines.extend(["  ]", "}", "", "fn shrub(x: Int, attach: Int, z: Int, r: Int) -> List(Path) {", "  ["])
    for start, end in SHRUB:
        lines.append("    " + limb_call(start, end, "64, 112, 48, 20", "12, 20", signed=False) + ",")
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
            "fn column(x: Int, ground: Int, z: Int, h: Int, sx: Int, sz: Int, red: Int, green: Int, blue: Int, glow: Int, t0: Int, t1: Int) -> List(Path) {",
            "  [",
            "    Path(Paint(Box(Point3(x, ground - h / 2, z), Point3(sx, h, sz)), red, green, blue, glow), t0, t1, 1),",
            "  ]",
            "}",
            "",
            "fn wisp(x: Int, y: Int, z: Int, h: Int, sx: Int) -> List(Path) {",
            "  [",
            "    Path(Paint(Box(Point3(x, y - h / 2, z), Point3(sx, h, sx)), 186, 188, 196, 22), 30, 42, 1),",
            "  ]",
            "}",
            "",
            "fn pinetree(x: Int, z: Int, base: Int, h: Int) -> List(Path) {",
            "  let trunk = h * 28 / 100",
            "  list.append(",
            "    [",
            "      Path(Paint(Box(Point3(x, base - trunk / 2, z), Point3(8, trunk, 8)), 102, 64, 32, 16), 10, 18, 2),",
            "    ],",
            "    foliage(x, z, base - trunk, h - trunk),",
            "  )",
            "}",
            "",
        ]
    )
    return lines


def limb_call(start, end, color, times, signed=True):
    start_args = [
        point_expr("x", start[0], "sx" if signed else None),
        point_expr("attach", start[1], None),
        point_expr("z", start[2], "sz" if signed else None),
    ]
    end_args = [
        point_expr("x", end[0], "sx" if signed else None),
        point_expr("attach", end[1], None),
        point_expr("z", end[2], "sz" if signed else None),
    ]
    return f"stroke({', '.join(start_args)}, {', '.join(end_args)}, {color}, {times})"


def point_expr(name, delta, sign):
    if delta == 0:
        return name
    term = f"{abs(delta)} * r / 100"
    if sign:
        term = f"{term} * {sign}"
    if delta > 0:
        return f"{name} + {term}"
    return f"{name} - {term}"


def emit_foliage_fn():
    lines = ["fn foliage(x: Int, z: Int, base: Int, h: Int) -> List(Path) {", "  ["]
    for tri in foliage_tris():
        points = ", ".join(scale_point(point) for point in tri)
        lines.append(f"    Path(Paint(Triangle({points}), 36, 92, 58, 24), 10, 18, 2),")
    lines.extend(["  ]", "}", ""])
    return lines


def scale_point(point):
    x, y, z = point
    return f"Point3({offset('x', x)}, {offset('base', y)}, {offset('z', z)})"


def offset(name, delta):
    if delta == 0:
        return name
    piece = f"{abs(delta)} * h / 100"
    if delta > 0:
        return f"{name} + {piece}"
    return f"{name} - {piece}"


def emit_list_fn(name, paths):
    lines = [f"fn {name}() -> List(Path) {{", "  ["]
    lines.extend(f"    {path}" for path in paths)
    lines.extend(["  ]", "}", ""])
    return lines


def emit_part(part, paths, calls, takes_sprout):
    # A list of a few thousand paths overflows the parser, so long parts are
    # split into short functions and joined.
    chunk = 220
    signature = f"fn {part}(sprout: Int)" if takes_sprout else f"fn {part}()"
    if len(paths) <= chunk:
        groups = []
        inline = paths
    else:
        groups = [paths[start : start + chunk] for start in range(0, len(paths), chunk)]
        inline = None
    lines = []
    names = []
    for index, group in enumerate(groups):
        name = f"{part}_{index}"
        lines.extend(emit_list_fn(name, group))
        names.append(f"{name}()")
    if calls or names:
        lines.append(f"{signature} -> List(Path) {{")
        lines.append("  list.flatten([")
        if inline is not None:
            lines.append("    [")
            lines.extend(f"      {path}" for path in inline)
            lines.append("    ],")
        lines.extend(f"    {name}," for name in names)
        lines.extend(f"    {call}," for call in calls)
        lines.extend(["  ])", "}", ""])
        return lines
    return emit_list_fn(part, paths)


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
    center = tuple(int(round(sum(point[axis] for point in apps) / count)) for axis in range(3))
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
            app = tuple(int(round(value)) for value in app_of(obj.matrix_world @ mesh.vertices[index].co))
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
            for point in payload:
                note_point(point, stats, 0)
                note_point(point, stats, 100)
            stats["edges"] += 1
        else:
            if len(set(payload)) < 3:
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
        if len(faces) != 2 or edge.calc_face_angle(0.0) > 0.22:
            sharp.append(edge)
    result = []
    seen = set()
    for edge in sharp:
        key = edge_apps(edge)
        if key in seen:
            continue
        seen.add(key)
        a, b = key
        if a == b:
            continue
        if axis_delta((a, b)) is None:
            mid = ((a[0] + b[0]) // 2, (a[1] + b[1]) // 2, (a[2] + b[2]) // 2)
            fin = (mid[0] + 2, mid[1], mid[2])
            if fin in (a, b):
                fin = (mid[0], mid[1] + 2, mid[2])
            result.append(("TRI", (a, b, fin)))
        else:
            result.append(("SEG", (a, b)))
    bm.free()
    return result


def edge_apps(edge):
    a = snap_even(app_of(edge.verts[0].co))
    b = snap_even(app_of(edge.verts[1].co))
    return (a, b) if a <= b else (b, a)


def snap_even(point):
    return tuple(int(round(value / 2.0)) * 2 for value in point)


def axis_delta(pair):
    (ax, ay, az), (bx, by, bz) = pair
    dx, dy, dz = bx - ax, by - ay, bz - az
    if sum(abs(item) > 0 for item in (dx, dy, dz)) != 1:
        return None
    return dx, dy, dz


def segment_box(a, b):
    delta = axis_delta((a, b))
    if delta is None:
        return None
    dx, dy, dz = delta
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


def radius_call(obj):
    x = int(obj["px"])
    z = int(obj["pz"])
    attach = int(obj["attach"])
    expr = f"{int(obj['radius'])} + sprout * {int(obj['gain'])} / 100"
    if obj["ink"] == "leaf":
        return f"crown({x}, {attach}, {z}, {expr}, {int(obj.get('flip_x', 1))}, {int(obj.get('flip_z', 1))})"
    if obj["ink"] == "hedge":
        return f"shrub({x}, {attach}, {z}, {expr})"
    raise RuntimeError(f"{obj.name} radius ink {obj['ink']}")


def pine_call(obj):
    return (
        f"pinetree({int(obj['px'])}, {int(obj['pz'])}, {int(obj['ground'])}, "
        f"{int(obj['tree_h'])} + sprout * {int(obj['tree_gain'])} / 100)"
    )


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


def note_box(center, size, stats, sprout):
    hx, hy, hz = size[0] / 2, size[1] / 2, size[2] / 2
    cx, cy, cz = center
    for x in (cx - hx, cx + hx):
        for y in (cy - hy, cy + hy):
            for z in (cz - hz, cz + hz):
                note_point((x, y, z), stats, sprout)


def note_sphere(center, radius, stats, sprout):
    x, y, z = center
    for point in ((x + radius, y, z), (x - radius, y, z), (x, y + radius, z), (x, y - radius, z), (x, y, z + radius), (x, y, z - radius)):
        note_point(point, stats, sprout)


def note_radius(obj, stats):
    x = int(obj["px"])
    z = int(obj["pz"])
    attach = int(obj["attach"])
    radius = int(obj["radius"])
    gain = int(obj["gain"])
    for sprout, key in ((0, 0), (100, 100)):
        r = radius + sprout * gain // 100
        note_sphere((x, attach - r, z), r, stats, key)


def note_pine(obj, stats):
    x = int(obj["px"])
    z = int(obj["pz"])
    ground = int(obj["ground"])
    h0 = int(obj["tree_h"])
    gain = int(obj["tree_gain"])
    for sprout, key in ((0, 0), (100, 100)):
        h = h0 + sprout * gain // 100
        note_point((x, ground, z), stats, key)
        note_point((x, ground - h, z), stats, key)


def note_pine_leaf(leaf, stats):
    x = int(leaf["px"])
    z = int(leaf["pz"])
    ground = int(leaf["ground"])
    h0 = int(leaf["h0"])
    gain = int(leaf["gain"])
    for sprout, key in ((0, 0), (100, 100)):
        h = h0 + sprout * gain // 100
        note_point((x, ground - h, z), stats, key)


def note_height(obj, stats):
    x = int(obj["px"])
    anchor = int(obj["anchor"])
    z = int(obj["pz"])
    sx = int(obj["sx"])
    sz = int(obj["sz"])
    h0 = int(obj["h0"])
    gain = int(obj["gain"])
    for sprout, key in ((0, 0), (100, 100)):
        h = h0 + sprout * gain // 100
        cy = anchor - h / 2
        for dx in (-sx / 2, sx / 2):
            for dy in (-h / 2, h / 2):
                for dz in (-sz / 2, sz / 2):
                    note_point((x + dx, cy + dy, z + dz), stats, key)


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
    if stats["paths"] < 80:
        raise RuntimeError("too few paths")
    if stats["paths"] > 5600:
        raise RuntimeError(f"too many paths {stats['paths']}")
    if stats["cutters"] < 2:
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
    direction = Vector(target) - Vector(location)
    obj.rotation_euler = direction.to_track_quat("-Z", "Y").to_euler()
    return obj


def splice_examples(program):
    with open(EXAMPLES, "r", newline="") as handle:
        text = handle.read()
    newline = "\r\n" if "\r\n" in text else "\n"
    text = remove_entry(text, "village")
    text = remove_entry(text, "outpost")
    old = "sphere, box, beacon, and village are wireframes."
    new = "sphere, box, beacon, and outpost are wireframes."
    if old in text:
        text = text.replace(old, new, 1)
    elif new not in text:
        raise RuntimeError("examples header not found")
    marker_at = text.rfind("]")
    if marker_at < 0:
        raise RuntimeError("examples list end not found")
    entry = f'  #({newline}    "outpost",{newline}    "{program}",{newline}  ),{newline}'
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
