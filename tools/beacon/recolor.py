# Wrap each beacon path in Paint, using the object name in the comment above it.
# The mesh does not change. Run from the repository root:
#   python tools/beacon/recolor.py

import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

from inks import ink_of, painted  # noqa: E402

PROGRAM = os.path.join(HERE, "beacon.gleam")
EXAMPLES = os.path.normpath(os.path.join(HERE, "..", "..", "src", "examples.gleam"))


def wrap_shape(line, name):
    marker = "Path("
    start = line.find(marker)
    if start < 0 or "Paint(" in line:
        return line
    start += len(marker)
    depth = 0
    for index in range(start, len(line)):
        char = line[index]
        if char == "(":
            depth += 1
        elif char == ")":
            depth -= 1
        elif char == "," and depth == 0:
            shape = line[start:index]
            return line[:start] + painted(shape, name) + line[index:]
    raise RuntimeError("could not wrap " + line)


def recolor(text):
    name = None
    out = []
    for line in text.splitlines():
        stripped = line.strip()
        if stripped.startswith("// "):
            name = stripped[3:].strip()
            ink_of(name)
            out.append(line)
            continue
        if name and "Path(" in line:
            out.append(wrap_shape(line, name))
        else:
            out.append(line)
    if not text.endswith("\n"):
        return "\n".join(out)
    return "\n".join(out) + "\n"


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


def main():
    with open(PROGRAM, "r", newline="") as handle:
        source = handle.read()
    program = recolor(source)
    newline = "\r\n" if "\r\n" in source else "\n"
    stored = program if newline == "\n" else program.replace("\n", newline)
    with open(PROGRAM, "w", newline="") as handle:
        handle.write(stored)
    splice_examples(program)
    print("painted", program.count("Paint("), "paths")


if __name__ == "__main__":
    main()
