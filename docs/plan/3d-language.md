# A 3D drawing language on the same sheet

This plan adds wireframe shapes to the language. It does not replace `docs/plan/plan.md`. Lines stay on the sheet that plan describes: the same clock, the same lamp, the same camera, the same ribbons. A drawing that contains only lines is that picture. The build limits in `AGENTS.md` still hold: `Point`, `Line`, and `Path` do not gain fields, and `eval` and `apply` are not rewritten.

## The language

`draw` still returns `List(Path)`. A path is still a shape, a start time, an end time, and a thickness. Thickness is the width of the stroke, for a line and for a wireframe.

Five constructors are added:

- `Point3(x, y, z)`. The same 1000-unit box as `Point`. `y` grows downward. `z = 0` is the sheet. Positive `z` comes toward the camera in its opening pose. `x`, `y`, and `z` are integers in those units.
- `Sphere(center, radius, detail)`. The edges of a wireframe ball. `center` is a `Point3`. `radius` is an integer length. A negative radius is the same ball as the positive one. `detail` is the number of meridians, from 4 to 48, and the steps from pole to pole are half of that, rounded. Leaving `detail` out, or passing 0, chooses the count from the radius, about one edge every 28 units, so a small ball stays open and a large one is not a handful of lines. `Sphere(center, radius)` is that choice.
- `Box(center, size)`. The twelve edges of an axis-aligned box. `center` is its middle. `size` is its width, height, and depth as a `Point3`. The sign of a component is ignored, because a size is a length.
- `Triangle(a, b, c)`. The three edges joining three `Point3` corners.
- `Paint(shape, red, green, blue, glow)`. That shape, in a chosen color, with its own share of the halo. `red`, `green`, and `blue` are integers from 0 to 255, and a number outside that range is clamped. `glow` is a percent of the ordinary halo: 0 leaves the stroke out of the bloom, 100 is the halo an unpainted path already has, and a higher number is hotter, clamped at 400. The language has no strings, so a color is these three numbers. The outer `Paint` is the one that shows. A shape that is not painted stays the lamp `#ff8300` with glow 100. `Paint` wraps a `Line` the same way it wraps a wireframe, so `Path` does not gain a color field.

A `Line` still takes two `Point` values. A `Point` still has no `z`. Putting a `Point3` where a `Point` belongs, or the reverse, is a drawing error.

## How a wireframe is revealed

The clock is the one the sheet already has. A wireframe is absent before its start. From start to end the pen walks its edges in order, the way a line walks from its first point to its last. A finished edge is the whole segment. The edge being drawn runs from its first vertex toward its second. The pen does not scale the shape, and it does not draw a stroke from the end of one edge to the start of the next. At the end every edge is complete. A path with `end <= start` is complete the moment it starts, which is the rule `src/shape.gleam` already gives an instant path. Pause holds the pen where it is. Reverse walks the edges back. Reset returns the clock to 0, and it does not move the camera. Choosing a different drawing in the menu also returns the clock to 0 and plays that drawing from the start, and it does not move the camera. Changing the code or the shape slider replaces the drawing and leaves the clock and the camera where they are.

The shape slider is still the integer passed to `draw`. It does not, by itself, orbit the view. The sphere example uses it as detail. The box and the beacon use it as a size.

## How a wireframe is drawn

The viewport is the one the sheet already turns. A program point `(x, y, z)` is the world point `(x, -y, z)`, the same flip the ribbons use for `y`. The projection, the opening pose, and the pointer map are unchanged.

Each edge is a stroke of the path's thickness, with the same fringe as a line. An unpainted edge is the lamp color `#ff8300` and the ordinary halo. A `Paint` gives that edge its own color and its own glow. No face is filled. The strokes are drawn into the sheet's ink, so a drawing that contains only lines never enters the wireframe pass and its picture is unchanged. A drawing that never calls `Paint` has no second hue. There is no shaded body.

A wireframe also takes a depth cue, the linear one recorded in `docs/research/depth-cue.md`. A fragment keeps its color in proportion to how close it is along the view, and the rest of the color is the room. The closest vertex of that drawing stays its own color, halo included. The farthest vertex is drawn in the room's color, so against the ground that stroke disappears, and its halo goes with it. The coverage does not change. A dense wireframe lays many edges on one pixel, and lowering the coverage lets those edges add back up to a solid line. The two ends are the whole drawing, including edges the pen has not reached yet, so the clock does not slide the cue. Turning or dollying does, because the view changed. Distance is along the view, from the camera toward the target, so a stroke that crosses the field at one depth stays even. When the nearest and farthest vertices are within one world unit, the drawing has no depth to cue and the strokes stay at full color. Lines are not cued. The 2D fallback has no camera, so it does not cue either. Under `prefers-reduced-transparency` the cue is off and the stroke stays at full color, which is the same preference that already drops the halo and the fringe. Where two wire strokes cross, the nearer one is drawn after the farther one, so the covered part is the closer stroke. The depth test stays off. Ribbons on the sheet are coplanar, and a depth test there z-fights.

A sphere's edges are its meridians, from the up pole to the down pole, one meridian after another, and then its rings. A box's edges run around one face, then the four edges that join the faces, then the opposite face. A triangle's edges run from the first corner to the second, to the third, and back to the first.

If WebGL2 is missing, a wireframe is those same edges with `z` dropped, stroked in the 2D loop, in the same order and in the path's color, with no perspective and no halo. The line loop in that fallback is unchanged.

## The examples

`beacon` is the first drawing, so a browser with no saved library opens on it. `fan` stays in the list, and its source stays the fan. `square_spiral`, `string_art`, and `tree` stay lines. `sphere`, `box`, `outpost`, and `car` stay wireframes with `beacon`.

- `beacon`. A lighthouse: rocks, a stepped base and an oil house, an arched door, corner finials, a tapered octagonal shaft with windows and a ladder, a gallery and railing, a watch room, a glazed lantern and lens, an ogee dome and finial, and rays. The stone is a deep amber with a quiet halo. The windows, the lens, the lamp, and the rays are hotter, and the lamp is the brightest stroke. The shape slider raises the shaft, and the gallery, lantern, dome, and rays rise with it. The parts are traced in sequence over three and a half seconds, then the clock holds.
- `sphere`. One wireframe ball at the origin, radius 150. The pen traces it over four seconds. The shape slider raises `detail`, from 16 meridians up to the cap of 48.
- `box`. One wireframe box at the origin, wider than it is deep. The pen traces its twelve edges over 2.4 seconds. The shape slider raises its size.
- `outpost`. The corner nearest the camera is a grass field, and the outpost stands on it: a log cabin with a framed door and window, a porch and steps, rafters, a gable, and a stone chimney, plus a watchtower, a shed, a palisade, a lantern, crates, a jetty, and a campfire, with oaks around the field and a path to a lake. The field runs from under the cabin out to the stone. The other three corners are mountains shaped by three layers of Perlin noise. The land is contour strokes, because a face is never filled, and the strokes pack together on the steep ground so the wireframe reads as a mass. Snow hangs down from the peaks in tongues, and the stone shows between the tongues and below them. Streams run down the slopes into the lake. The cabin door and window, and the tower door and window, are openings cut into the solids. The grass is already there at the first frame. The stone rises, then the snow drips down from the peaks, the water draws downstream, then the trees and the outpost, and the moon is last, over about four seconds. Then the clock holds. The shape slider grows the branches, the pines, the shrubs, the flame, and the smoke.
- `car`. A family sedan: paint, glass, lamps, wheels, and the cabin. The pen draws it from the nose to the tail over about four seconds, then the clock holds. The shape slider lightens the paint. The strokes are the triangles of a public-domain mesh, its low-detail form, 5,430 of them after the coordinates are rounded into the sheet's units. A finer mesh does not fit the drawing's step limit. No face is filled.

A saved library is not cleared. A stored drawing keeps its source, and the drawing that was open stays open. A built-in name that is not already in the library is appended, so these can be opened without replacing anyone's source. That append is not written back until the library is saved for some other reason.

## Left as they are

The selectors, the slider ranges, `parse_rate`, the single `localStorage` key, and the rule that playback starts at speed 1 and holds on the last frame. The evaluation core. The fields of `Point`, `Line`, and `Path`.
