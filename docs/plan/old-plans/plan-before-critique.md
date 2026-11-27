# The Animator: a sheet of sodium light you can turn

This is the plan to build. It replaces the drafts in `docs/plan/old-plans/`. Nothing in the app has been changed by writing it. The measurements it depends on are in `docs/research/final-plan/color-camera-and-cost.md`. The earlier notes in `docs/research/immersive-3d/` still hold for the WebGL rules, the reversible-clock rule, and the attention and amazement ranking.

The page is a dark room with one lamp in it. The lamp is the drawing: thick strokes of one deep amber, seen in perspective, with a halo computed from the frame just drawn. The person can turn, slide, and approach that sheet. The code stays beside the room, lit as an instrument rather than as part of the lamp. Play, Pause, Reset, both sliders, and the drawing menu stay on screen and keep the jobs they have now.

## The first seconds

The first painted frame is already an off-axis view of the plane the lines live on, so the sheet foreshortens before anything moves. There is no introductory dolly and no automatic orbit. Depth is in the first frame because the camera starts on the isometric diagonal, not because it travels there. A moving camera was left off the amazement ranking, and no source measured how long a tilt should last.

On a browser with no saved library, the open drawing is still `fan`, the first entry of `examples.all`. Its geometry is unchanged: thirty lines from `Point(-200, -200)` fanning toward `y = 200`. Its timing is the part that changes. The first of those lines is complete at clock 0, which `src/shape.gleam` already defines as a path whose `end` is less than or equal to its `start`. The other twenty-nine still run from time 0 to time 30, three seconds at speed 1. At the opening instant the page shows one finished stroke and the shared start of the rest, a single cap where those twenty-nine lines coincide. That is an object already present, which is the abrupt onset Yantis and Jonides measured, rather than a fade-in. Through the first second the twenty-nine lines are being drawn, each hottest at the end that is moving. Over the next two seconds the fan finishes and the clock holds. The extra heat drops to zero at the hold, and the finished figure stays. That is the start, the build, and the resolve of one line of one color on a dark field.

A browser that already has `animator-library` in `localStorage` keeps every saved drawing and whichever one was open. The plan does not clear that key and does not rewrite anyone’s source. The stage, the camera, and the lamp apply to their drawing too. Only a new browser, or a library that has never been stored, starts on the retimed fan.

The animation is already running at speed 1 when the page appears. Pause is available; the picture does not wait for a click to start. The motion is the drawing itself, which is the activity of the page, so it continues under `prefers-reduced-motion`. What that preference removes is described with the lamp and with the camera.

## The sheet

`#animation-canvas` remains the only canvas, and it remains a square. The square is what keeps a drawing from being stretched, and it is the one large region on the page. The layout gives the square a margin of the room’s color around it, so the light sits in a field rather than bleeding into the controls.

### What a stroke is

Each revealed segment is a flat ribbon on the plane `z = 0`. The centerline is the point’s `x` and the negation of its `y`. Negating `y` is required by the world the editor already describes: `src/canvas.mjs` runs positive `y` toward the bottom of the bitmap, and `src/shape.gleam` measures `x`, `y`, and `thickness` in a 1000-unit box centered on the origin. World `+Y` is up, so a program’s downward `y` still points down the screen when the camera is in front of the sheet.

Half the ribbon’s width is `thickness / 2` in that same 1000-unit world. Width is not a pixel count and not `gl.lineWidth`. OpenGL ES 3.0 guarantees only line width 1, so a thick stroke is two triangles per segment, with round caps and round joins resolved from the fragment’s distance to the centerline, the expansion Rougier published. Round caps and round joins are the cap and join the 2D loop already sets. A `RenderPath` with only the two endpoints of a `Line` has no join to compute; a path with three or more points gets round joins, because the renderer consumes the point list, not the Gleam variant.

The ribbon lies in the sheet. It is not a camera-facing billboard. A billboard keeps a constant screen width and cancels the thing orbit is for: as the sheet turns, a line should foreshorten and a grazing line should thin, which is the material reading as a sheet of light rather than as a screen-space stroke. Rougier separates those two cases. When perspective shrinks a line below one pixel, the footprint stays one pixel and the coverage drops, which is his rule for thin lines, so a grazing view dims the drawing and does not erase it.

The color pass paints in path order, later paths covering earlier ones, with depth testing off. Every ribbon is coplanar. A depth test on coincident triangles z-fights as the camera moves; the NVIDIA depth-precision note treats coincident surfaces as the case the depth buffer should not be asked to order. Covering in list order is also what the current 2D loop does. Overlapping caps, such as the fan’s shared start, do not add their color together. Addition is reserved for the halo. Thirty stacked caps would otherwise burn a white hole, and Unreal’s bloom article already warns that bloom itself is not energy-conserving.

A path is drawn only once `clock >= start`, which is the current rule. The revealed fraction is the current `penU`: 0 before the path’s start, 1 at its end, a linear fraction between, and 1 for the whole path when `end <= start`. At `u = 0` only the start cap is drawn, so a path is present the moment it starts. Between 0 and 1 the prefix is drawn, including the partial last segment interpolated in `x` and `y`. At `u = 1` the whole stroke is drawn, with its ordinary round caps.

### The camera that makes the first frame spatial

The projection is perspective, vertical field of view 50°, which is the three.js `PerspectiveCamera` default and the projection those docs describe as mimicking the eye. The canvas is square, so the aspect is 1 whenever the layout is doing its job; if the bitmap is ever not square, the aspect is the bitmap’s width over its height. An orthographic camera would keep parallel lines parallel and would make dollying a zoom with no change in depth. The stage is something you approach, so the projection is perspective.

The camera frames the whole 1000-unit box, not the bounds of whichever drawing is open. Every drawing, including one a person writes, lives in that box. Refitting the camera to the current paths would move the view when the shape slider or the code changes, and both of those are required to leave the view where it is.

The box’s corners lie on a sphere of radius `500√2` (about 707) centered at the origin. The opening view puts that sphere at an angular radius of 20° inside the 25° half-angle of the field, so one fifth of the field is dark margin and the sheet still dominates the square. The distance that produces a 20° angular radius is

`d = 500√2 / sin(20°) ≈ 2067`

The direction is the isometric one: 45° around the vertical and `arctan(1/√2)` (about 35.264°) up, the direction along the cube diagonal. That pair is the published orientation in which a three-dimensional object reads as spatial in a single still view. It is used here only as a direction. The projection is not an isometric (parallel) projection. Along the diagonal the position is `(d, d, d) / √3`, about `(1194, 1194, 1194)`, looking at the origin, with up `(0, 1, 0)`.

The near plane is 50 and the far plane is 12000. three.js’s default near of 0.1 is the wrong scale for a scene 1000 units wide: perspective depth precision is spent near the eye, and a near plane three orders of magnitude inside the sheet buys nothing, because the ribbons are not being depth-sorted. Dolly-in stops at distance 900, which still leaves about 193 units between the camera and the bounding sphere, and the near plane of 50 sits inside that gap, so the sheet is not clipped and the camera cannot fly through it. Dolly-out stops at 6000, and the far plane sits past 6000 plus the sphere radius. The opening distance, about 2067, is inside those stops.

The polar angle may approach the poles and may not cross them, so the up axis never flips and the page never rolls. That is the pole guard OrbitControls already applies. Azimuth is unlimited: the sheet can be turned all the way around, and the one-pixel footprint keeps a grazing pass from deleting the drawing. No tighter elevation limit is set. No study in the notes measured a comfortable maximum tilt, and a limit invented for taste would be an unmeasured number.

### Turning it

The pointer map is the OrbitControls map, followed without importing three.js. `gleam.toml` has no JavaScript bundler and no `three` package, and `index.html` loads only the compiled Gleam module. The library’s line primitive and controller exist to supply behaviors that are already specified in public docs. Those behaviors are the spec. The package stays out. The 190 kB minified-and-gzipped figure cited for three@0.187.0 is the cost that decision avoids.

On the canvas:

- Left button, or one finger, orbits.
- The wheel, or a two-finger gesture, dollies. Two fingers also pan, which is the control’s published two-finger behavior (`DOLLY_PAN`), not a separate gesture invented here.
- Right button, or middle button, pans. Panning is in screen space, the control’s default, so the sheet follows the pointer.
- Arrow keys pan, at the published `keyPanSpeed` of 7 pixels per keydown, and only while the canvas itself has focus. `listenToKeyEvents` attaches to a chosen element. Attaching it to the canvas, and not to the document, is what keeps the code editor’s arrows on the code.
- Speeds of orbit, dolly, and pan stay at the published defaults of 1.

The view is stored beside the clock. A drag, a wheel, a pan, or a key does not call `setDrawing`, `setSpeed`, or `resetClock`. The shape slider, the speed slider, and edits to the code do not move the camera. Reset restarts the clock and does not restore the camera. Those are different acts: Reset is “play the drawing again,” and the view is “where I am standing.”

The way back to the opening view is an endpoint, so it has a keyboard form as well as a pointer form. While the canvas has focus, Home restores the opening position, the origin as target, and the opening distance. Double-click on the canvas does the same. Neither one moves the clock. The canvas is in the tab order, named “Drawing,” and a visually hidden description carries the map: drag to turn, scroll to come closer, right-drag to slide, Home or double-click to restore the view. That description is how the keyboard path is announced. Nothing is drawn on the sheet to say it. A HUD would be a second picture on top of the lamp.

The right button does not open the browser menu on the canvas, because that button is pan. The wheel does not scroll the page and does not move a slider; the page already hides document overflow, and the wheel listener belongs to the canvas only. Pointer events on the control panel, the editor, and the sliders are untouched.

Damping is on, at the published factor 0.05, which the OrbitControls docs describe as the inertia that gives the controls weight. Weight is what makes a drag feel like turning an object rather than like scrubbing a scrollbar. The inertia is the tail of the person’s gesture. It is not an automatic camera move, and `autoRotate` stays off. Under `prefers-reduced-motion`, damping is off and the view stops with the pointer. The W3C reduced-motion examples treat motion that a gesture starts as part of what that preference removes. The drawing’s own playback is not part of that removal.

`autoRotate`, an opening dolly, and any camera motion while the pointer is up and damping has already settled are out. The amazement ranking excluded a camera that moves by itself.

### The context

`src/canvas.mjs` asks for WebGL2 before it ever asks for `"2d"`. The HTML rule is that a canvas has one context mode, and a later `getContext` of a different type returns null. A failed WebGL2 request leaves the mode unset, so the 2D loop can still run. The reverse order would make the 3D context impossible for the life of the element.

The context is created with `antialias: true`, `depth: true`, `alpha: false`, `powerPreference: "default"`, `preserveDrawingBuffer: false`, and `failIfMajorPerformanceCaveat: false`. Antialiasing is a request; the spec allows an implementation to ignore it, which is why the ribbon also carries Rougier’s analytic coverage. Alpha is off because the sheet is opaque: the room color around the square is CSS, and the clear color paints the square. `preserveDrawingBuffer: false` is the default, and it matches the clock rule. The drawing buffer is not a trail. `failIfMajorPerformanceCaveat: false` keeps a software or integrated GPU in the audience; a refused context would drop that machine to the flat fallback for a performance hint, and the picture matters more than the hint. WebGPU is not a second context on this element and is not the base renderer. Coverage is still split by browser and OS, as the earlier note recorded.

If `getContext("webgl2")` returns null, the current 2D stroke loop remains: same clock, same prefixes, same round caps, the lamp color, and no orbit, because a 2D context has no camera. The room, the type, and the controls are the same either way.

On `webglcontextlost` the default is prevented, so the context is allowed to come back. On `webglcontextrestored` the resources are rebuilt and the current clock is redrawn. A lost context does not reset time and does not move the camera.

The bitmap is the CSS size times `min(devicePixelRatio, 2)`, and it is capped so the buffer stays within 3840×2160 pixels, the ceiling the three.js manual uses as its example. It is resized when the element’s size or the pixel ratio changes, not on every frame. The cap is what keeps a 3× display, or a fractional system scale, from handing the blur an enormous image. The current loop’s uncapped `devicePixelRatio` is the thing this replaces.

Each frame clears and redraws the revealed prefixes from the clock. Nothing is left in the buffer to remember how the clock got there. The existing `dt` cap of a tenth of a second stays, so a backgrounded tab cannot jump the drawing forward when it returns.

## The lamp

Five treatments, all functions of the current paths and the current clock. Playing forward, pausing, reversing, or editing the code and returning to the same time produces the same frame. A buffer that keeps the previous frame cannot do that. Kawase’s afterimage recurrence, a feedback glow, and three.js `AfterimagePass` are out for that reason, as the VFX note already concluded.

The work is done in linear light. The hex colors below are sRGB labels. They are converted to linear before the composite, the halo is added in linear, a shoulder compresses the top end, and the result is encoded back to sRGB for the canvas. Doing the add in sRGB would muddy the halo. Unreal and the three.js bloom example both run the blur on scene color and tone-map afterward. The shoulder is Reinhard’s simple operator, `L / (1 + L)`, applied per channel (Reinhard, Stark, Shirley, and Ferwerda, “Photographic Tone Reproduction for Digital Images,” SIGGRAPH 2002). Per channel, a hot amber core drifts toward white and the dimmer halo stays amber. That is the center of a lamp rather than a hard clip to a flat orange.

| Order | What | What the person sees |
| --- | --- | --- |
| 1 | The revealed ribbon, world-width, analytic coverage | The stroke, in the first frame |
| 2 | The same coverage, feathered by about one filter radius past the geometric edge | A soft brink on the stroke, in the first frame. Not a wide glow: Rougier’s cost grew linearly with pixel width, so a halo of many pixels is the blur’s job |
| 3 | A bloom of the stroke image just drawn | The halo, in the first frame |
| 4 | The round cap at the moving end | The nib. Present whenever `0 ≤ u < 1`. At `u = 1` it is only the stroke’s ordinary cap |
| 5 | Extra brightness on the part of a stroke revealed in the last five tenths of a second, falling linearly to zero at the trailing edge of that window, and multiplied by zero once `clock` reaches `endClock` | A hot tip through the first second and the build. The held frame is even |

Effect 4 is the cap the stroke already has, made hot by effect 5, not a second disc of a different radius. An extra sprite would be an object the path does not specify. While a line is growing, the hottest point is the cap at `penU`. When the clock clamps, the heat term is zero everywhere, so the end cap matches the ink behind it. That is the absorption the earlier draft asked for. Paths that are instant (`end <= start`) are born finished and have no traveling nib. On the fan, the first line is that case, and the other twenty-nine carry nibs for three seconds.

Five tenths is the heat window because it has to be visible inside the first second and it has to be a short band on a stroke that lasts three seconds. No paper measured the perfect band for this drawing. Five tenths is half a second, inside the first second, and one sixth of the fan’s reveal, so the heat reads as the nib and not as the whole line. Shorter than a frame, the band would flicker with frame timing; this window is far longer than a frame and is a function of the clock only, so reverse retraces it and pause holds it.

The bloom is a mask-and-blur, not a threshold on a photograph of the whole interface. The glow source is the stroke image: bright where ink was just drawn, empty on the field. GPU Gems isolates glow that way. A numeric threshold in the Unreal sense (default 1, meaning “only what is already at the top of the range”) would be the wrong tool, because this scene has no midtones to reject. The field is already absent from the mask. The blur is Kawase’s, as Oat describes it: a downsample to one sixteenth, then repeated 4-tap blurs. More iterations make a wider halo. The iteration count is the smallest one at which, on the opening fan at the opening camera, the halo is visibly wider than the one-radius geometric fringe, and a corner of the field that the drawing does not reach stays at the clear color. That is a width with a reason. A published “correct” iteration count for this picture does not exist.

The halo is added to the stroke image. It is not mixed with the previous frame’s halo. Under `prefers-reduced-motion` the halo’s strength does not pulse. Under `prefers-reduced-transparency` the halo and the geometric fringe are omitted and the solid ribbon remains. A bloom halo is a translucent layer; that preference asks for those layers to be reduced. The nib stays, without blinking. A blink is decorative motion, and the reduced-motion preference removes it. WCAG 2.3.1’s flash limits are the other reason nothing on the sheet pulses at full frame: the drawing brightens as it grows, and it does not strobe.

Vignette, film grain, chromatic aberration, depth of field, ambient occlusion, screen-space reflections, god rays, a particle nib, dust, and a feedback trail are not part of the lamp. The first three can change a still frame and are weaker than the ink and the halo. Depth of field, occlusion, and reflections need surfaces this sheet does not have. Particles and dust would be a second picture. A trail that remembers frames cannot rewind.

### The color of the lamp

The hue is the one both cited works actually used a name for, and the shade is the one that can be computed.

Tate calls Eliasson’s hall a monochrome landscape lit by mono-frequency lamps. His studio lists those lamps among the materials and describes about two hundred of them behind the semicircle. Boynton’s table gives low-pressure sodium, the practical mono-frequency lamp at 589.0 and 589.6 nm, the chromaticity x = 0.569, y = 0.421. Fong’s “jolt of yellow, the only color” names the same hue for a line that starts, builds, and resolves. Neither the Tate text nor the studio page prints a hex.

That chromaticity sits outside sRGB. The blue channel goes negative, and the red channel exceeds 1, before the color fits the display. The color used here is the brightest sRGB color on the segment from D65 white to that chromaticity, which is the displayable color of the same dominant wavelength. It encodes as `#ff8300`, a deep amber, WCAG relative luminance 0.375. A lemon yellow would be a shorter wavelength and would no longer be the lamp the installation uses. The arithmetic, the white point, and the scale factors are in the research note.

`path_color` becomes `#ff8300`. Every path is that one color. `Path` has no color field, and the app already paints every path with one constant. One ink is also the condition for “the only strong color.” Purple `#c792ea` stops being the accent anywhere on the page, including the editor’s keyword color.

The field, the room, and the controls are the same linear amber scaled down, which is what monochromatic light can do: change the amount, not the hue.

| Role | Hex | What it is |
| --- | --- | --- |
| Sheet, and the CSS background of the canvas | `#240d00` | Lamp linear RGB × 0.018. The clear color. Relative luminance 0.0066 |
| Animation column, the cast | `#3a1900` | × 0.042. Luminance 0.0159 |
| Control panel | `#441e00` | × 0.058. Luminance 0.0216 |
| Button and select fill | `#4f2400` | × 0.078. Luminance 0.0292 |
| Button hover fill | `#592a00` | × 0.10. Luminance 0.0378 |
| Editor, page, and code column | `#121214` | Neutral. Not on the sodium ray. Luminance 0.0061 |
| Text, focus ring | `#f3efe6` | Off-white. Luminance 0.865 |
| Secondary text, control borders, line numbers’ quieter sibling | `#bab09e` | Warm gray. Luminance about 0.44 |
| Code text | `#e2dcd0` | |
| Ink, slider accent, active-button border | `#ff8300` | The lamp |

No mix percentage for “how strong is the cast” was published for the installation or for the title sequence. The cast is the 0.042 step. It is visibly the lamp’s hue, it is still a dark room, and it sits one step above the sheet so the square reads as the darker interior where the light is. The control panel is one step above the column so the tools are a distinct band by proximity, without becoming a second bright object. The editor is held off the ray so the scaffolding reads as scaffolding. Tate’s point in leaving the machinery visible is that the visitor can tell the construction from the sun. Painting the editor amber would fold the instrument into the illusion.

Contrast, computed with the WCAG 2.2 sRGB formula, and not rounded up into a pass:

- `#f3efe6` on the column, the panel, the button, and the editor: 13.87, 12.78, 11.55, and 16.31. All above 4.5:1.
- `#bab09e` on the panel: 6.84. Above 4.5:1, so secondary labels and the escape sentence can use it.
- `#e2dcd0` on the editor: about 13.7.
- `#ff8300` on the field: 7.50. The stroke is bright enough that a mask blur has something to spread, and it is the brightest large color on the page. Text is brighter in luminance and much smaller in area; the hierarchy note’s rule is that the strongest value contrast belonging to the picture is the drawing against its field. A paragraph of off-white on a dark band does not outshine a luminous line with a halo.
- `#ff8300` on `#bab09e`: 1.15. Recorded because it forbids one particular focus treatment, below.

The page does not switch to a light theme under `prefers-color-scheme: light`. The lamp exists by being brighter than a dark field. A light field would remove the picture the rest of this plan is about. `color-scheme: dark` is set so native scrollbars, the select popup, and form controls match the room they sit in.

## The room around the sheet

The type, the column split, and the control row are designed so the sheet wins the first glance and the tools stay operable. The hierarchy research used here is the one already written down: the important region is the biggest, contrast spent everywhere cancels hierarchy, dynamic cues beat static ones in the early saccade, and a sidebar next to a visualization is legitimate if it does not become a second subject. Labels are words, in sentence case. Play versus Pause is weight as well as color, because color is not the only signal.

### Columns

The page is still two columns, full viewport, no document scroll.

The code column is `34vw`, at least 320 px and at most 480 px. Three hundred and twenty is the floor the stylesheet already uses, wide enough for a short line of the monospace at 13 px. Four hundred and eighty is that floor plus half of it again, enough for a longer line, and on a 1280 px window it leaves the room about 800 px, which is a majority rather than a second half-page. The current 42 percent with a 720 px cap can make the editor a peer of the sheet. A peer editor is a field of text, and the early-fixation finding on web pages is that text takes those fixations. The sheet is the one big element. The editor is the sidebar that stays.

The animation column is the rest. Its background is `#3a1900`. The canvas area is the flexible center, the square centered in it. The control panel is the band at the bottom. It does not shrink away and it does not cover the square; when the window is short, the square gives up size first. The panel may wrap its fields onto a second line, as it already can. It is never the resting state to hide the panel. The required controls live there. Hiding them would remove the things the page is graded for having, and it would remove Pause, which is the control WCAG 2.2.2 expects for motion that runs alongside other content. The drawing’s motion is the activity, so 2.2.2’s essential-exception applies to the sheet; Pause exists anyway, and it keeps working.

The code column stays in the DOM when hidden, as it does now, so the editor keeps its document. The reveal button stays at the top left of the canvas area. The gap between the two columns is the hue change itself, from `#121214` to `#3a1900`. A bright rule between them would be a third stripe. The regions are already different objects — a text instrument and a square of light — so the split does not depend on hue alone.

The page background and the code column are `#121214`, so a late first frame is never a white canvas. The canvas element’s CSS background is `#240d00`, the same hex as the clear color, so the square is already the field before the first WebGL frame.

### Type

Two families, two sizes.

- The interface is `system-ui` at 14 px, weight 400. That is the body size the hierarchy article treats as ordinary, and it is large enough that 4.5:1 applies in full. Eleven-pixel uppercase monospace does not survive that test and spends contrast on the chrome.
- The program, and any literal signature in the built-ins list, is `ui-monospace` at 13 px.
- The active transport button and the code-column title use weight 600. Weight is the emphasis, not a third size, not italics, not letterspacing, and not a display serif.

Georgia, uppercase labels, and tracked small caps leave. They are a second and a third voice beside the sheet. The visible title “Control Panel” leaves with them. Every control already has its own name — Drawing, Shape, Speed, Play, Pause, Reset — and a heading that repeats “controls” is a second subject in the band under the lamp.

The code-column title is “Drawing code.” Under it, in `#bab09e` at the same 14 px, one sentence: “Tab indents. Escape leaves the editor.” The editor binds Tab to indent today, via `indentWithTab`, which means Tab does not move focus. WCAG 2.1.2 allows that only if the way out is told. Escape blurs the editor so Tab can move on. The sentence is the telling. It sits in the instrument column, in the secondary color, and it is not on the sheet.

### Controls

The select, both sliders, and the three buttons stay native elements, with the same `data-test-id` values: `drawing-select`, `shape-slider`, `speed-slider`. Native range and select elements already expose name, role, and value, and they take the keyboard. The sliders are not replaced by custom-drawn thumbs.

- Labels stay “Drawing,” “Shape” plus the integer, and “Speed” plus the number. Sentence case, `system-ui`, 14 px, color `#f3efe6`.
- The select uses the button fill, the text color, and a 1 px border of `#bab09e`.
- Slider `accent-color` is `#ff8300`. Against the panel that amber is 5.94:1, which clears the 3:1 non-text requirement for the thumb wherever the browser honors `accent-color`. The track remains the native track. Replacing the input to paint a custom track would throw away the keyboard and the pointer behavior the accessibility note says to keep. The bounds stay −2 to 2 for speed and 0 to 100 for shape. The step and the parsing of the rate stay as they are.
- Play, Pause, and Reset are words, at least 44 px tall, with horizontal padding that keeps each word comfortable. Forty-four is the enhanced target size the interface note recommended so a quiet row does not become a row of tiny icons. The floor that must not be crossed is 24 CSS pixels. The buttons are `#4f2400` with a 1 px `#bab09e` border (6.18:1 against the fill, 6.84:1 against the panel) and `#f3efe6` text.
- Hover uses `#592a00`. Text on it stays above 4.5:1.
- The active transport button is weight 600 and a 2 px `#ff8300` border. Inactive buttons stay weight 400 and the 1 px gray border. Reset is never the active one, matching the view today. The active state is not color alone, and it is not a solid amber fill: a solid lamp-colored button would be a second light in the control band.
- Focus is a 2 px solid outline of `#f3efe6`, offset 2 px, on buttons, the select, both sliders, the editor, the reveal control, and the canvas. The outline pixels replace room or editor pixels, a change of about 12:1 or 16:1. The ring is not `#ff8300`, because amber against the gray border is only 1.15:1 and would fail the focus-appearance change if the ring were a recoloring of that border. A glow does not count as the perimeter. The outline is the perimeter.
- The built-ins disclosure stays. Its summary and descriptions use the interface face. Group titles are sentence case, not uppercase. Signatures stay monospace, in `#e2dcd0`. Descriptions use `#bab09e`.

### The editor, as an instrument

The editor’s ground is `#121214`. The text is `#e2dcd0`. The active line is `#1c1c1f`, a small lift, and the code on it still clears 4.5:1. Line numbers and the gutter text are `#a8a094`, which clears 4.5:1 on `#121214`. The gutter background matches the editor.

Syntax is one hue plus lightness, for the reason Boynton gives about this lamp: under a mono-frequency light, surfaces do not gain new hues, they only reflect more or less of that light. The editor is outside the hall, but a saturated purple keyword, a green string, an orange number, and a blue operator would put a second palette in the peripheral view, next to a picture whose entire claim is that amber is the only strong color. Token classes differ by lightness inside a warm neutral, and the one saturated token color is the lamp, darkened so it clears 4.5:1 on `#121214`.

| Token | Color | Contrast on `#121214` |
| --- | --- | --- |
| Keyword, type name | `#da6f00` (lamp linear × 0.70, encoded) | 5.57 |
| Number | `#e8d6b4` | above 4.5 |
| Variable, the default code color | `#e2dcd0` | about 13.7 |
| Operator | `#d2cec6` | above 4.5 |
| String | `#c4baa8` | above 4.5 |
| Comment, italic | `#948e84` | 5.76 |

Matching brackets are a background of `#612e00` (the lamp’s linear RGB at scale 0.12) with the code color left as is. That pair clears 8:1, and it replaces the green `#2a4a3a` the theme uses today. The editor’s focus outline is the same 2 px `#f3efe6` as the rest of the page, replacing the 1 px `#6a6aaa` ring.

### Errors

A failed edit keeps the last good frame, because a failure already skips `set_drawing` and the loop keeps drawing what it has. The message stays on the top edge of the canvas area, inset so the reveal button does not cover it, including the extra left inset when the code column is hidden.

The message is `#f3efe6` on `#2a1814`, with a 1 px border `#e25c4a`. The words clear 4.5:1. The border clears 3:1 against the column (it measures 4.45:1, which is a legal non-text boundary and is not used as the text color). The border is the only red on the page. It is reserved for the error, which is the role the hierarchy note gives a warm red, and it is absent whenever the drawing evaluates. The text of the message remains the diagnostic the app already produces, in ordinary language, without a second invented scolding. The element is a status: assistive technology can announce it, and focus stays in the editor. The person is already at the source of the error.

An empty drawing is an empty sheet. The camera still turns. The clock runs, and there is nothing to reveal. No placeholder illustration is added.

## Time

The clock is the one in `src/canvas.mjs` today, and this plan does not give it a second.

- Time is in tenths of a second, advanced by `dt × rate × 10`, with `dt` capped at 0.1 s.
- The rate starts at 1. The speed slider runs from −2 to 2. Negative rates rewind. The clock clamps at 0 and at `endClock`, the latest finish among the paths. An instant path finishes at its start. An empty path list does not define a finish, and time is unbounded, as it is now.
- At the clamp the frame holds. It does not loop back to empty, and the heat term is zero, so the hold does not shimmer.
- Pause sets the rate to 0 and does not move the speed slider. Play resumes at the slider’s rate. If the slider is sitting on 0, Play uses 1, which is the current behavior.
- Reset is the only control that sets the clock to 0. It does not move the camera and does not rebuild the drawing.
- Changing the code or the shape slider replaces the paths and leaves both the clock and the camera where they are. A finished drawing, with the slider moved, shows the new shape complete, because the clock is already past the new `endClock` or clamps to it on the next frame. That is the current comment on `setDrawing`, and it stays.
- The speed slider does not replace the drawing.

The local q9–q11 tests check that the canvas id, `#code-editor`, and the three `data-test-id`s exist on the first view. They do not run the clock, and they are worth no points locally. The tests that do score those problems are not in this repository. The plan’s promise is the one the source supports: those five selectors remain on the first view, and play, pause, reverse, and Reset keep the behavior above. Nothing here claims knowledge of what the remote tests click.

## Cost

Rougier’s 19.7 ms for 10,000 one-pixel segments was measured on a 2013 GeForce GT 650M. It is not a budget for this page, and no later source supplies the missing integrated-GPU number for ribbons plus bloom. The plan does not invent one.

What the sources do support is a bound on the pixels the blur reads, and an order of surrender if the machine falls behind.

- The bitmap is capped at two device pixels per CSS pixel and at 3840×2160 pixels.
- The halo is a sixteenth of that bitmap, which is Kawase’s downsample, in the range where James and O’Rorke say a low-frequency glow should live.
- The ribbon’s geometric fringe is about one filter radius, not tens of pixels, because his measured cost grew linearly with pixel width.

If the gap between animation-frame timestamps exceeds 25 ms — one and a half times a 60 Hz interval — three times in a row while the tab is visible, the bloom pass stops until the drawing is replaced or the canvas is resized. Twenty-five milliseconds is a missed refresh, not a claim about a particular GPU. Bloom is the pass that stops, because the sheet, the camera, and the clock are the picture, and the halo is the layer `prefers-reduced-transparency` already knows how to remove. The geometric fringe is the next surrender, and only if a later measurement on the running page says the ribbons themselves are the cost. The clock is not simplified and the camera is not disabled to buy frames.

## Where the design lives

These are the parts of the repository the design touches. The order is not a build sequence.

- `src/canvas.mjs` holds the clock, the WebGL2 context, the ribbons, the camera, the pointer and key map, the bloom, the 2D fallback, and the context-loss recovery.
- `animator.css` holds the room, the type, the column widths, the control band, the focus outline, `color-scheme: dark`, and the reduced-motion and reduced-transparency presentation that CSS can see. The canvas bitmap’s own halo and heat are not CSS.
- `src/app.gleam` holds `path_color`, the visible wording of labels and the code-column title, the status role on the error, the canvas’s name and hidden description, and Escape’s place in the page only insofar as the view marks the editor region. Slider limits, `parse_rate`, and the test ids stay.
- `src/examples.gleam` holds the fan’s timing only. The first path is instant. The later paths stay on 0 to 30. The name `fan` and the coordinates stay. The other examples stay.
- `src/editor_ffi.mjs` holds the theme colors, the focus outline, and Escape blurring the editor. Tab continues to indent.

Untouched: `test/`, the fields of `Point`, `Line`, and `Path`, and the evaluation core of `src/evaluator.gleam` (`eval`, `apply`, and the pattern match that implements them). No new `Shape` variant. A variant with a real `z` would be a later way for a program to leave the sheet, and it would have to land together in `src/shape.gleam`, the constructors list, `src/drawing.gleam`, and `src/render.gleam`. This picture does not need it. The interactive view is the camera.

## Left out

Each of these was a candidate and is excluded for a reason already measured or already ranked.

- An automatic camera move, `autoRotate`, and a timed intro. No duration was published, and the amazement ranking excludes a camera that moves by itself.
- three.js as a dependency. The build has nowhere to fetch it, and the contracts it would supply are the ones this plan states.
- WebGPU as the base context. It cannot share the element with WebGL2, and desktop coverage is still split.
- `gl.lineWidth` as thickness. Only width 1 is guaranteed.
- Using `Path.start` as depth. It is a time, in tenths of a second.
- A camera-facing billboard stroke. It would cancel foreshortening, which is the depth cue the opening view exists to show.
- A ground grid, a horizon, a starfield, a nebula, dust, or a HUD. Each is a second picture. Orientation comes from the stable up axis and from the foreshortened sheet.
- A history-buffer trail, a feedback bloom, and any effect that reads wall-clock velocity. They do not rewind and they do not hold still while paused.
- Vignette, grain, chromatic aberration, depth of field, ambient occlusion, reflections, and god rays. Weaker than the lamp, or dependent on surfaces the sheet does not have.
- A particle nib. The hot cap is the nib. Particles would be the first effect to reconsider only after the five treatments above are visible, and they are not part of this design.
- Lemon yellow, purple accents, Georgia, and uppercase tracked labels. They fight the single lamp or the hierarchy.
- A light-mode theme. It removes the field the lamp needs.
- A loading portal, autoplay sound, and a cleared `localStorage`. The first paint is the room. There is no soundtrack. Saved drawings survive.
