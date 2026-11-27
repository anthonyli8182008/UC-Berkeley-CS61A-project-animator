# Color and glow for each beacon part. red, green, and blue are 0 to 255.
# glow is a percent of the ordinary halo: 100 matches an unpainted path.
# Longer prefixes come first so FinialPedestal is not read as Finial.

INKS = (
    ("OilHouseWindow", (255, 210, 140, 160)),
    ("OilHouseRoof", (130, 50, 14, 32)),
    ("OilHouse", (160, 62, 18, 40)),
    ("Rocks", (130, 48, 12, 22)),
    ("Foundation", (176, 72, 18, 42)),
    ("Pedestal", (190, 82, 22, 48)),
    ("Base", (204, 96, 26, 52)),
    ("Cap", (220, 112, 34, 58)),
    ("Step", (176, 78, 20, 40)),
    ("Door", (64, 22, 6, 12)),
    ("Jamb", (230, 140, 58, 70)),
    ("Arch", (236, 154, 64, 76)),
    ("FinialPedestal", (196, 92, 26, 54)),
    ("FinialBall", (255, 214, 130, 200)),
    ("FinialRod", (255, 196, 100, 170)),
    ("FinialTip", (255, 232, 170, 240)),
    ("Finial", (255, 186, 72, 140)),
    ("ShaftBay", (255, 131, 0, 78)),
    ("Windows", (255, 214, 146, 180)),
    ("Ladder", (110, 42, 10, 26)),
    ("Soffit", (180, 78, 18, 52)),
    ("Deck", (210, 108, 30, 62)),
    ("Fascia", (196, 96, 26, 58)),
    ("Rail", (230, 146, 52, 80)),
    ("Post", (214, 124, 40, 70)),
    ("WatchWindow", (255, 224, 164, 190)),
    ("WatchRoom", (230, 132, 40, 88)),
    ("Lantern", (255, 196, 100, 160)),
    ("LensRing", (255, 230, 176, 210)),
    ("LampCore", (255, 248, 232, 340)),
    ("Lamp", (255, 236, 196, 260)),
    ("Dome", (160, 64, 16, 42)),
    ("Ray", (255, 210, 120, 220)),
)


def ink_of(name):
    for prefix, ink in INKS:
        if name.startswith(prefix):
            return ink
    raise KeyError(name)


def painted(shape, name):
    red, green, blue, glow = ink_of(name)
    return f"Paint({shape}, {red}, {green}, {blue}, {glow})"
