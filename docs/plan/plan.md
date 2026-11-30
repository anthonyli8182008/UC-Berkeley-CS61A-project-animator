# The Animator

This is the plan to build. It replaces `docs/plan/old-plans/plan-before-critique.md`. The record of which criticisms were taken is `docs/research/final-plan/critique-review.md`. The notes in `docs/research/immersive-3d/` still hold for the WebGL rules, the reversible-clock rule, and the attention and amazement ranking. Nothing in the app has been changed by writing this.

The page is black, white, and gray. An unpainted drawing is white on that black, with a white halo. A drawing that uses `Paint` keeps the colors written in its code. The code column starts open, because Gradescope clicks into the editor and types on the first view. It eases closed and open. The editor stays in the page, on the same ground as the sheet, and a control labeled Code brings it back. Play and Pause are one button, Reset stays its own, and both sliders and the drawing menu stay on screen and keep the jobs they have now.

## The first seconds

The opening stance is already the close one, off the sheet’s normal, on a ground that continues past the edge of the square. A sheet has extent in two directions. There is no introductory dolly and no automatic orbit. A moving camera was left off the amazement ranking, and no source measured how long a tilt should last.

On a browser with no saved library, the open drawing is `beacon`, the first entry of `examples.all`. `fan` stays in that list. The fan's geometry is unchanged: thirty lines from `Point(-200, -200)` fanning toward `y = 200`, thickness 3. Its timing is the part that changes. The first of those lines is complete at clock 0, which `src/shape.gleam` already defines as a path whose `end` is less than or equal to its `start`. The other twenty-nine still run from time 0 to time 30, three seconds at speed 1. At the opening instant the page shows one finished stroke and the shared start of the rest, a single cap where those twenty-nine lines coincide. Stacked caps do not add. That finished ray is an object already present, which is the abrupt onset Yantis and Jonides measured, rather than a fade-in. Through the first second the twenty-nine lines leave the point, each hottest at the end that is moving. At speed 1 the clock is then at 10, one third of the way from 0 to 30, and the partial fan is the first figure the isometric view can foreshorten. Over the next two seconds the fan finishes and the clock holds. The extra heat drops to zero at the hold, and the finished figure stays.

The timing stays one instant path and twenty-nine paths from 0 to 30. Completing more of the fan at clock 0 would spend the motion that happens inside the first second. The finished ray is the object already there. The lines leaving the point are that motion. Playback starts at speed 1, so the page does not wait for a click, and the first second is not a held still.

A browser that already has `animator-library` in `localStorage` keeps every saved drawing and whichever one was open. The plan does not clear that key and does not rewrite anyone’s source. The stage, the camera, and the lamp apply to that drawing too. Its first frame is whatever that program has revealed at the clock it opens on. Paths that start at 0 and are unfinished are caps. `beacon` is what opens when the library has never been stored. The retimed fan stays in the list.

The animation is already running at speed 1 when the page appears. Pause is available. The motion is the drawing itself, which is the activity of the page, so it continues under `prefers-reduced-motion`. What that preference removes is described with the lamp and with the camera.

## The sheet

`#animation-canvas` remains the only canvas, and it remains a square. The square is what keeps a drawing from being stretched. The page, the code column, the editor, the canvas element’s CSS background, and the clear color are one hex, so the square is not a frame set into a lighter niche. The control panel is the one lighter band, and it sits under the sheet.

### What a stroke is

Each revealed segment is a flat ribbon on the plane `z = 0`. The centerline is the point’s `x` and the negation of its `y`. Negating `y` is required by the world the editor already describes: `src/canvas.mjs` runs positive `y` toward the bottom of the bitmap, and `src/shape.gleam` measures `x`, `y`, and `thickness` in a 1000-unit box centered on the origin. World `+Y` is up, so a program’s downward `y` still points down the screen when the camera is in front of the sheet.

Half the ribbon’s width is `thickness / 2` in that same 1000-unit world. Width is not a pixel count and not `gl.lineWidth`. OpenGL ES 3.0 guarantees only line width 1, so the stroke is two triangles per segment, with round caps and round joins resolved from the fragment’s distance to the centerline, the expansion Rougier published. Round caps and round joins are the cap and join the 2D loop already sets. A `RenderPath` with only the two endpoints of a `Line` has no join to compute; a path with three or more points gets round joins, because the renderer consumes the point list, not the Gleam variant.

The ribbon lies in the sheet. It is not a camera-facing billboard. A billboard keeps a constant screen width and cancels the thing orbit is for: as the sheet turns, a line foreshortens and a grazing line thins, which is the material reading as a sheet of light rather than as a screen-space stroke. Rougier separates those two cases. When perspective shrinks a line below one pixel, the footprint stays one pixel and the coverage drops, which is his rule for thin lines, so a grazing view dims the drawing and does not erase it.

The first ray is about 640 units long and thickness 3, an aspect of about 213 to 1. The geometric ribbon stays narrow. The lamp’s area is the halo. The numbers are in the camera section.

Every stroke shares one `z`. Orbit shows the sheet, including the thinning when the sheet goes edge-on, and it does not show one line passing in front of another. That edge-on thinning is the second reading this picture has. A variant with a real `z` would not move this fan off the plane unless the source changed, and this opening does not need one. `Path` has no color field. A path is white `#ffffff` unless its shape is a `Paint`, which carries red, green, blue, and a glow. The fan paints nothing, so the opening picture is white on black.

The color pass paints in path order, later paths covering earlier ones, with depth testing off. Every ribbon is coplanar. A depth test on coincident triangles z-fights as the camera moves; the NVIDIA depth-precision note treats coincident surfaces as the case the depth buffer should not be asked to order. Covering in list order is also what the current 2D loop does. Overlapping caps, such as the fan’s shared start, do not add their color together. Addition is reserved for the halo. Thirty stacked caps would otherwise burn a white hole, and Unreal’s bloom article already warns that bloom itself is not energy-conserving.

A path is drawn only once `clock >= start`, which is the current rule. The revealed fraction is the current `penU`: 0 before the path’s start, 1 at its end, a linear fraction between, and 1 for the whole path when `end <= start`. At `u = 0` only the start cap is drawn, so a path is present the moment it starts. Between 0 and 1 the prefix is drawn, including the partial last segment interpolated in `x` and `y`. At `u = 1` the whole stroke is drawn, with its ordinary round caps.

### The camera

The projection is perspective, vertical field of view 50°, which is the three.js `PerspectiveCamera` default and the projection those docs describe as mimicking the eye. The canvas is square, so the aspect is 1 whenever the layout is doing its job; if the bitmap is ever not square, the aspect is the bitmap’s width over its height. An orthographic camera would keep parallel lines parallel and would make dollying a zoom with no change in depth. The stage is something you approach, so the projection is perspective.

The camera does not refit to whichever drawing is open. Every drawing, including one a person writes, lives in the 1000-unit box. Refitting the camera to the current paths would move the view when the shape slider or the code changes, and both of those are required to leave the view where it is. The opening pose is fixed. It frames the fan, with the same 20° margin the earlier pose used for the empty box, now measured on the ink. Every point of the fan lies at or inside 20° of the view axis. The distance is 1035.57, about 1036. The direction is the isometric one: 45° around the vertical and `arctan(1/√2)` (about 35.264°) up, the direction along the cube diagonal. Along that diagonal the position is `(d, d, d) / √3`, about `(598, 598, 598)`, looking at the origin, with up `(0, 1, 0)`.

That direction is the published orientation in which a solid with a boundary reads as spatial in a single still view. It is used here as a direction. The projection is perspective, not a parallel isometric. One ray does not yet show a plane, so the first frame is not that still. The direction earns the citation once the fan has spread, by the end of the first second, when several directions are on screen. At the opening distance the first ray’s screen length is 0.68 of the square’s height, and the partial fan at one second is the figure that foreshortens. A lower elevation stays out. It would foreshorten the ribbon further, and no source names another angle for a planar fan.

The foreshortened width of that ray, at its midpoint, is 0.0019 of the square. On a square about 525 CSS pixels tall the width reaches one CSS pixel. On a square 720 CSS pixels tall, an example and not a measured window, it is about 1.4 CSS pixels. Below one pixel, Rougier’s floor holds the footprint and drops the coverage, so the ink arrives dimmer than white and the halo does more of the work. These are fractions of the square. They are angles inside the camera, not angles at the eye: the square does not subtend the camera’s 50°. At distance 800 the farthest fan point has already left the 50° field, and the width is still only 0.0025 of the square. Thickness 3 cannot become a wide bar while the whole ray stays in frame. The aspect ratio is why. The body of the lamp is the halo around this ribbon.

The corners of the 1000-unit square sit outside this opening field, about 42° from the axis. Dolly-out to 6000 brings them in, about 6.7°. Other drawings can cross the opening frame. The camera does not chase them. Home and double-click restore this close stance. They do not fit a frame to whatever drawing is open, and they do not move the clock.

The near plane is 50 and the far plane is 12000. three.js’s default near of 0.1 is the wrong scale for a scene 1000 units wide: perspective depth precision is spent near the eye, and a near plane three orders of magnitude inside the sheet buys nothing, because the ribbons are not being depth-sorted. Dolly-in stops at distance 900, which still leaves about 193 units between the camera and the box’s bounding sphere. At that distance the fan is still inside the field, about 23° at the farthest point, and the near plane of 50 sits inside the gap, so the sheet is not clipped and the camera cannot fly through it. Dolly-out stops at 6000, and the far plane sits past 6000 plus the sphere radius. The opening distance is inside those stops.

The polar angle may approach the poles and may not cross them, so the up axis never flips and the page never rolls. That is the pole guard OrbitControls already applies. Azimuth is unlimited: the sheet can be turned all the way around, and the one-pixel footprint keeps a grazing pass from deleting the drawing. No tighter elevation limit is set. No study in the notes measured a comfortable maximum tilt, and a limit invented for taste would be an unmeasured number.

### Turning it

The pointer map is the OrbitControls map, followed without importing three.js. `gleam.toml` has no JavaScript bundler and no `three` package, and `index.html` loads only the compiled Gleam module. The library’s line primitive and controller exist to supply behaviors that are already specified in public docs. Those behaviors are the spec. The package stays out. The 190 kB minified-and-gzipped figure cited for three@0.187.0 is the cost that decision avoids.

On the canvas:

- Left button, or one finger, orbits.
- The wheel, or a two-finger gesture, dollies. Two fingers also pan, which is the control’s published two-finger behavior (`DOLLY_PAN`), not a separate gesture invented here.
- Right button, or middle button, pans. Panning is in screen space, the control’s default, so the sheet follows the pointer.
- Arrow keys pan, at the published `keyPanSpeed` of 7 pixels per keydown, and only while the canvas itself has focus. `listenToKeyEvents` attaches to a chosen element. Attaching it to the canvas, and not to the document, is what keeps the code editor’s arrows on the code.
- Speeds of orbit, dolly, and pan stay at the published defaults of 1.

The view is stored beside the clock. A drag, a wheel, a pan, or a key does not call `setDrawing`, `setSpeed`, or `resetClock`. The shape slider, the speed slider, and edits to the code do not move the camera. Reset restarts the clock and does not restore the camera. Those are different acts: Reset is “play the drawing again,” and the view is “where I am standing.” The first second is the lamp and the fan’s spread at the fixed opening stance. The split is what lets a later turn leave the clock alone. The opening does not ask the camera to move by itself.

The way back to the opening view is an endpoint, so it has a keyboard form as well as a pointer form. While the canvas has focus, Home restores the opening position, the origin as target, and the opening distance. Double-click on the canvas does the same. Neither one moves the clock. The canvas is in the tab order, named “Drawing.” A visually hidden description carries the full map: drag to turn, scroll to come closer, right-drag to slide, Home or double-click to restore the view. That description is how the keyboard path is announced. Nothing is drawn on the sheet to say it. A HUD would be a second picture on top of the lamp.

A sighted person is told in the control band, in the quieter sentence color, at 13 px and weight 400: “Drag to turn the sheet. Scroll to move in or out.” The sentence is prose in the band. It is the same job as the sentence about Escape, and it is not a mark on the ink. The column can be closed, so a sentence inside the column could be absent. The band is where the sentence can be read whether or not the column is open.

The right button does not open the browser menu on the canvas, because that button is pan. The wheel does not scroll the page and does not move a slider; the page already hides document overflow, and the wheel listener belongs to the canvas only. Pointer events on the control panel, the editor, and the sliders are untouched.

Damping is on, at the published factor 0.05, which the OrbitControls docs describe as the inertia that gives the controls weight. Weight is what makes a drag feel like turning an object rather than like scrubbing a scrollbar. The inertia is the tail of the person’s gesture. It is not an automatic camera move, and `autoRotate` stays off. Under `prefers-reduced-motion`, damping is off and the view stops with the pointer. The W3C reduced-motion examples treat motion that a gesture starts as part of what that preference removes. The drawing’s own playback is not part of that removal.

`autoRotate`, an opening dolly, and any camera motion while the pointer is up and damping has already settled are out. The amazement ranking excluded a camera that moves by itself. Slater’s limit, which the notes accept, is that a desktop does not yield place illusion by ordinary looking. The opening is an event in the picture at a fixed stance. The sentence is how a person finds the orbit. With no ink, the camera still turns and nothing is drawn in place of the sheet. An empty path list is a real state of the clock. No ground grid is added under it. The world of this picture is the sheet of strokes.

### The context

`src/canvas.mjs` asks for WebGL2 before it ever asks for `"2d"`. The HTML rule is that a canvas has one context mode, and a later `getContext` of a different type returns null. A failed WebGL2 request leaves the mode unset, so the 2D loop can still run. The reverse order would make the 3D context impossible for the life of the element.

The context is created with `antialias: true`, `depth: true`, `alpha: false`, `powerPreference: "default"`, `preserveDrawingBuffer: false`, and `failIfMajorPerformanceCaveat: false`. Antialiasing is a request; the spec allows an implementation to ignore it, which is why the ribbon also carries Rougier’s analytic coverage. Alpha is off because the sheet is opaque: the clear color paints the square, and the same hex paints the page around it. `preserveDrawingBuffer: false` is the default, and it matches the clock rule. The drawing buffer is not a trail. `failIfMajorPerformanceCaveat: false` keeps a software or integrated GPU in the audience; a refused context would drop that machine to the flat fallback for a performance hint, and the picture matters more than the hint. WebGPU is not a second context on this element and is not the base renderer. Coverage is still split by browser and OS, as the earlier note recorded.

If `getContext("webgl2")` returns null, the current 2D stroke loop remains: same clock, same prefixes, same round caps, and no orbit, because a 2D context has no camera. A painted path keeps its color there. An unpainted path is still the lamp color. The room, the type, the closed column, and the controls are the same either way. There is no halo and no perspective drawn by hand in that loop, so a painted glow does not appear. A faked perspective there would still be the flat loop. The spatial picture is the one WebGL2 creates. On a machine where that context never arrives, the page is the same room with a flat drawing. That is a cap, and the plan leaves it in place.

On `webglcontextlost` the default is prevented, so the context is allowed to come back. On `webglcontextrestored` the resources are rebuilt and the current clock is redrawn. A lost context does not reset time and does not move the camera.

The bitmap is the CSS size times `min(devicePixelRatio, 2)`, and it is capped so the buffer stays within 3840×2160 pixels, the ceiling the three.js manual uses as its example. It is resized when the element’s size or the pixel ratio changes, not on every frame. The cap is what keeps a 3× display, or a fractional system scale, from handing the blur an enormous image. The current loop’s uncapped `devicePixelRatio` is the thing this replaces.

Each frame clears and redraws the revealed prefixes from the clock. Nothing is left in the buffer to remember how the clock got there. The existing `dt` cap of a tenth of a second stays, so a backgrounded tab cannot jump the drawing forward when it returns.

The canvas remains a square bitmap inside a page. One hex on both sides of its edge keeps that rectangle from reading as a niche. The page does not become a volume outside the sheet.

## The lamp

Five treatments, all functions of the current paths and the current clock. Playing forward, pausing, reversing, or editing the code and returning to the same time produces the same frame. A buffer that keeps the previous frame cannot do that. Kawase’s afterimage recurrence, a feedback glow, and three.js `AfterimagePass` are out for that reason, as the VFX note already concluded.

The work is done in linear light. The hex colors below are sRGB labels. They are converted to linear before the composite, the halo is added in linear, and the result is encoded back to sRGB for the canvas. Doing the add in sRGB would muddy the halo. Unreal and the three.js bloom example both run the blur on scene color and tone-map afterward.

The shoulder leaves every sample at or below white unchanged. The unpainted body is `#ffffff`. Only the excess above white is compressed, per channel, by Reinhard’s simple operator on that excess, `e / (1 + e)` (Reinhard, Stark, Shirley, and Ferwerda, “Photographic Tone Reproduction for Digital Images,” 2002, equation 3). That excess then encodes back to white, so a hot tip does not become a second color.

`Paint(shape, red, green, blue, glow)` is the way a path leaves that lamp. The three color numbers are 0 to 255. `glow` is a percent of the ordinary halo: 0 leaves the stroke out of the bloom, 100 is the halo an unpainted path already has, and a higher number is hotter, clamped at 400. The ink of a painted path is still its own color. The bloom is a second image of the same strokes, each multiplied by its glow, and that image is what the blur reads. An unpainted drawing’s bloom is still the stroke image, and its shoulder is white. A drawing that paints any path shoulders against white as well, so a chosen color is left alone and only light above 1 is compressed. The 2D fallback still draws the chosen color and still draws no halo, so glow is the WebGL halo only.

| Order | What | What the person sees |
| --- | --- | --- |
| 1 | The revealed ribbon, world-width, analytic coverage | The stroke, in the first frame |
| 2 | The same coverage, feathered by about one filter radius past the geometric edge | A soft brink on the stroke, in the first frame. The wide light is the blur’s job. Rougier’s cost grew linearly with pixel width |
| 3 | A bloom of the stroke image just drawn | The halo, lifting the air beside the strokes, in the first frame |
| 4 | The round cap at the moving end | The nib. Present whenever `0 ≤ u < 1`. At `u = 1` it is only the stroke’s ordinary cap |
| 5 | Extra brightness on the part of a stroke revealed in the last five tenths of a second, falling linearly to zero at the trailing edge of that window, and multiplied by zero once `clock` reaches `endClock` | A hot tip through the first second and the build. The held frame is even |

Effect 4 is the cap the stroke already has, made hot by effect 5, not a second disc of a different radius. An extra sprite would be an object the path does not specify. While a line is growing, the hottest point is the cap at `penU`. When the clock clamps, the heat term is zero everywhere, so the end cap matches the ink behind it. Paths that are instant (`end <= start`) are born finished and have no traveling nib. On the fan, the first line is that case, and the other twenty-nine carry nibs for three seconds.

Five tenths is the heat window because it has to be visible inside the first second and it has to be a short band on a stroke that lasts three seconds. No paper measured a better band for this drawing. Five tenths is half a second, inside the first second, and one sixth of the fan’s reveal, so the heat reads as the nib and not as the whole line. Shorter than a frame, the band would flicker with frame timing; this window is far longer than a frame and is a function of the clock only, so reverse retraces it and pause holds it.

The amount of the excess is not a published ratio, and the plan does not invent one. The test is the picture. The unpainted body is white on black. A tip does not pick up a hue.

The bloom is a mask-and-blur of this frame only, not a threshold on a photograph of the whole interface. The glow source is the stroke image: bright where ink was just drawn, empty on the field. GPU Gems isolates glow that way. A numeric threshold in the Unreal sense (default 1, meaning “only what is already at the top of the range”) would be the wrong tool, because this scene has no midtones to reject. The field is already absent from the mask. The blur is Kawase’s, as Oat describes it: a downsample to one sixteenth, then repeated 4-tap blurs. More iterations make a wider halo. The iteration count is the one at which, on the opening fan at the opening camera, the field beside the strokes is lifted off the clear color, the glow is wider than the one-radius geometric fringe, and a corner the fan does not reach stays at the clear color. The smallest count that is merely detectable fails that test. A published count for this picture does not exist, so the plan states the test and does not write down an integer. The halo is added to the stroke image. It is not mixed with the previous frame’s halo.

Under `prefers-reduced-motion` the halo’s strength does not pulse. There is no pulse to remove. Under `prefers-reduced-transparency` the halo and the geometric fringe are omitted and the solid ribbon remains. A bloom halo is a translucent layer; that preference asks for those layers to be reduced. The nib stays, without blinking. A blink is decorative motion, and the reduced-motion preference removes it. WCAG 2.3.1’s flash limits are the other reason nothing on the sheet pulses at full frame: the drawing brightens as it grows, and it does not strobe.

Vignette, film grain, chromatic aberration, depth of field, ambient occlusion, screen-space reflections, god rays, a particle nib, dust, and a feedback trail are not part of the lamp. The first three can change a still frame and are weaker than the ink and the halo. Depth of field, occlusion, and reflections need surfaces this sheet does not have. Particles and dust would be a second picture. A trail that remembers frames cannot rewind.

### Black, white, and gray

The page, the controls, and an unpainted drawing are black, white, and gray. No hue is part of the chrome, and the default ink is not a hue either. `Paint` still carries its own red, green, and blue, so a drawing can leave the palette on purpose. The clear color is black, the same hex as the page and the canvas background. The draw code is the exception: its tokens use the three hues in the editor section, and only there.

`path_color` is `#ffffff`. A path that is not a `Paint` is that white. The shoulder for that ink is white, so light above white clamps back to white. A painted drawing still shoulders against white, which leaves its chosen color alone. The contrast figures are in `docs/research/grayscale.md`.

| Role | Hex | What it is |
| --- | --- | --- |
| Sheet, page, code column, editor, canvas background, clear color | `#000000` | Black |
| Control panel, menu, matching brackets | `#242424` | The gray band. Luminance 0.018 |
| Button fill | `#2e2e2e` | Luminance 0.027 |
| Hover fill | `#3a3a3a` | Luminance 0.042 |
| Active editor line, outlined press, error chip | `#161616` | Luminance 0.008 |
| Text, icons, outlined borders | `#e8e8e8` | Luminance 0.807 |
| Sentences that are not controls, comments | `#9a9a9a` | Luminance 0.323. 5.52:1 on the panel, 4.83:1 on a button |
| Reference rules | `#6e6e6e` | 3.04:1 on the panel |
| White | `#ffffff` | The playing transport, the slider’s filled side, the current drawing, the focus ring, hover, and the error border |
| Filled hover | `#e0e0e0` | Black text on it is 15.91:1 |
| Filled press | `#cfcfcf` | Black text on it is 13.48:1 |
| Text on white | `#000000` | 21:1 |
| Ink | `#ffffff` | An unpainted stroke |

Contrast, with the WCAG 2.2 formula:

- `#e8e8e8` on the field, the panel, the button, and the hover fill: 17.14, 12.67, 11.08, and 9.28. On the active line: 14.77. All above 4.5:1.
- `#9a9a9a` on the field and the panel: 7.46 and 5.52. It is the turn sentence, the editor hint, built-in descriptions, and comments.
- `#ffffff` on the field and on the panel: 21 and 18.42. On the hover fill: 11.37. Black on white is 21.
- The error border is white, not a red. It is 21:1 on the field.

The page does not switch to a light theme under `prefers-color-scheme: light`. The drawing is white on black. A light field would remove that. `color-scheme: dark` is set so native scrollbars and form controls match the page.

## The room around the sheet

The type, the column, and the control row are designed so the sheet wins the first glance and the tools stay operable. The hierarchy research used here is the one already written down: the important region is the biggest, contrast spent everywhere cancels hierarchy, dynamic cues beat static ones in the early saccade, and a sidebar next to a visualization is legitimate when it does not become a second subject. The same notes say that early fixations on web pages land on text. An open column of the fan’s source would be that text, beside a ray, and the plan once started the column closed for that reason. It starts open now: Gradescope's graders click into the editor and type on the first view, and a closed column is inert, so every one of those checks timed out. The sheet still takes the larger share of the window. Labels are words, in sentence case. The active transport control is a filled capsule and weight 600, because color is not the only signal.

### Columns

The page is two columns, full viewport, no document scroll. The code column starts open. The local presence checks only look for `#code-editor`, but Gradescope's graders click it and type into it, which an inert, closed column refuses. The editor stays in the document when the column is closed. The reveal control sits at the top left of the canvas area. It is a button labeled Code, at least 44 px tall, in the same fill and text as the transport buttons. The control that closes the column is also at least 44 px. The drawing menu still shows the open drawing’s name while the column is closed. This is the minimize in which the work takes the window and the instrument stays reachable. The editor is not deleted, and it is not hidden only on hover.

When the column is open it is `34vw`, at least 320 px and at most 480 px. Three hundred and twenty is the floor the stylesheet already uses, wide enough for a short line of the monospace at 13 px. Four hundred and eighty is that floor plus half of it again. On a 1280 px window, 34 percent is 435 px, under the cap, so the animation column is 845 px. The 480 px cap binds above about 1412 px. The current 42 percent with a 720 px cap can make the editor a peer of the sheet. A peer editor is a field of text. The opening view does not spend the window on it.

The animation column is the rest of the window when the code column is closed, and the rest beside that column when it is open. Its background is `#000000`, the same hex as the page, the editor, and the clear color. The canvas area is the flexible center, the square centered in it. The control panel is the band at the bottom, `#242424`. It does not shrink away and it does not cover the square; when the window is short, the square gives up size first. The panel may wrap its fields onto a second line, as it already can. It is never the resting state to hide the panel. The required controls live there. Hiding them would remove the things the page is graded for having, and it would remove Pause, which is the control WCAG 2.2.2 expects for motion that runs alongside other content. The drawing’s motion is the activity, so 2.2.2’s essential-exception applies to the sheet; Pause exists anyway, and it keeps working.

The page background is `#000000`, so a late first frame is never a white canvas. The canvas element’s CSS background is the same hex as the clear color.

### Type

Two families. The interface face has three sizes. Labels stay one color; sentences that are not controls are one step quieter. The program in the editor uses the token colors in the editor section.

- The column title is `system-ui` at 16 px, weight 600, color `#e8e8e8`.
- Labels and controls are `system-ui` at 14 px, weight 500, color `#e8e8e8`. Fourteen is large enough that 4.5:1 applies in full. Weight 500 is Medium. The active transport label is weight 600. Eleven-pixel uppercase monospace does not survive the contrast test and spends contrast on the chrome.
- The turn sentence, the editor hint, and built-in descriptions are `system-ui` at 13 px, weight 400, color `#9a9a9a`, line height 1.45. Thirteen is the macOS default.
- The program is `ui-monospace` at 13 px. Names and operators are `#e8e8e8`. The other token colors are in the editor section. A literal signature in the built-ins list stays `#e8e8e8`. Comments are `#9a9a9a` in italic. Slider readouts use tabular figures.

Georgia, uppercase labels, and tracked small caps leave. They are a second and a third voice beside the sheet. The visible title “Control Panel” leaves with them. Every control already has its own name — Drawing, Shape, Speed, Play, Pause, Reset — and a heading that repeats “controls” is a second subject in the band under the lamp.

The turn sentence sits in the control band. The code-column title is “Drawing code.” Under it, one sentence: “Tab indents. Escape leaves the editor.” The editor binds Tab to indent today, via `indentWithTab`, which means Tab does not move focus. WCAG 2.1.2 allows that only if the way out is told. Escape blurs the editor so Tab can move on. The sentence is the telling. It sits in the instrument column, and it is not on the sheet. It is visible when the column is open, which is when Tab is inside the editor.

### Controls

The select stays in the page, with `data-test-id="drawing-select"`, so a test can still read it. It is not the menu a person opens. The platform popup cannot take this room’s type, radius, or hover, so the visible menu is a list drawn in the page: the same capsule as the buttons, opening upward, with the open drawing in the lamp and dark text. Choosing a row still runs the same selection as the select, including “New drawing…”.

- Labels stay “Drawing,” “Shape” plus the integer, and “Speed” plus the number. Sentence case, `system-ui`, 14 px, weight 500, color `#e8e8e8`.
- The buttons and the drawing trigger are capsules: the corner radius is half of their 44 px height. The sheet and the editor stay square. The menu list uses a 16 px radius. Outlined controls share one stroke, 1 px `#e8e8e8`.
- The sliders stay native `input` elements. The track and the thumb are painted on the element’s own pseudo-elements, so the keyboard and the click on the track stay with it. The track is an 8 px capsule: a 1 px `#e8e8e8` stroke around black. The side from the minimum to the thumb is white. The thumb is a 22 px white disc with a 2 px black ring. The hit box stays 44 px tall. The bounds stay −2 to 2 for speed and 0 to 100 for shape. The step and the parsing of the rate stay as they are, including whole-number strings such as `"2"` and decimal strings such as `"2.0"`.
- Play and Pause are one button. While the drawing runs, the button reads Pause and is the filled capsule. While it is paused, the button reads Play and is outlined. The icon and the word crossfade over 200 ms, in one grid cell, so the button does not change width. Reset, Code, and Hide keep their own words, each with a 16 px mark in `currentColor`. The mark is hidden from the accessibility tree. The word is the name. The buttons are at least 44 px tall. The buttons are `#2e2e2e` with a 1 px `#e8e8e8` border and `#e8e8e8` text at weight 500. The border does not change width.
- Hover, only when the primary pointer can hover, turns an outlined control’s stroke and its words white and its fill to `#3a3a3a`. White on that fill is 11.37:1. A menu row uses the same fill and white words. The current drawing is a white fill with black text. The slider thumb grows slightly. While the pointer is down, an outlined button’s fill is `#161616`. The playing button presses to `#cfcfcf`, and black text on that is 13.48:1.
- The playing transport button is the filled one: white with black text at weight 600. Hover moves that fill to `#e0e0e0`. The code column’s width eases over 360 ms in both directions. Closing changes width only, so a max-width of 0 cannot cancel that travel. The built-ins list eases between closed and `min(320px, 42vh)` over the same 360 ms, and scrolls inside that height so the editor stays above it. The built-ins chevron and the menu chevron rotate in 200 ms. `prefers-reduced-motion: reduce` drops these motions, and the state remains. Reset is never the filled transport button. Playback starts running, so the first frame’s button reads Pause and is white.
- Focus is a 2 px solid white outline, offset 2 px, on buttons, the select, both sliders, the editor, the reveal control, and the canvas. On the panel that outline is 18.42:1. On the field it is 21:1. The ring is absent until focus moves. A glow does not count as the perimeter. The outline is the perimeter.
- The built-ins disclosure stays. Its summary uses the interface face at 14 px, weight 500. Group titles are 13 px, weight 600, sentence case, not uppercase. Signatures stay monospace, in `#e8e8e8`. Descriptions are 13 px in `#9a9a9a`.

### The editor, as an instrument

The editor’s ground is `#000000`, the same ground as the sheet. Names, operators, line numbers, and the gutter text are `#e8e8e8`, 17.14:1 on that ground. The active line is `#161616`, and that same ink on it is 14.77:1. The gutter background matches the editor.

The other tokens are how the drawing language is told apart. Each one clears 4.5:1 on the ground and on the active line. The figures are in `docs/research/code-color.md`.

- Language words, including `fn`, `let`, `case`, `True`, and `False`, are `#9dc1ff`.
- Shape and type names, including `Point`, `Path`, and `Paint`, are `#f0c48a`.
- Numbers and strings are `#d4c2f5`.
- Comments are `#9a9a9a` in italic.

The column starts open.

Matching brackets are a background of `#242424` with the code color left as is. The editor’s focus outline is the same 2 px white as the rest of the page.

### Errors

A failed edit keeps the last good frame, because a failure already skips `set_drawing` and the loop keeps drawing what it has. The message stays on the top edge of the canvas area, inset so the reveal button does not cover it, including the extra left inset when the code column is hidden.

The message is `#e8e8e8` on `#161616`, with a 1 px white border. The words are 14.77:1. The border is white, so the page stays inside black, white, and gray. It is absent whenever the drawing evaluates. The text of the message remains the diagnostic the app already produces, in ordinary language, without a second invented scolding. A syntax failure names the token that stopped the parse, as in `Unexpected }`. The element is a status: assistive technology can announce it, and focus stays in the editor.

The same sentence is repeated under the line it names, in the interface face at 13 px, `#e8e8e8` on the editor ground. The code that sentence is about is underlined with a white wave, 21:1 on the ground. When the sentence names a variable, a function, or the unexpected token, the wave sits under that token. Otherwise it sits under the line’s code. A sentence with no line, such as a drawing that is too large, is the sentence under the first line, with no wave. The tip is absent whenever the drawing evaluates.

An empty drawing is an empty sheet. The camera still turns. The clock runs, and there is nothing to reveal. No placeholder illustration, and no ground grid, is added.

## Time

The clock is the one in `src/canvas.mjs` today, and this plan does not give it a second.

- Time is in tenths of a second, advanced by `dt × rate × 10`, with `dt` capped at 0.1 s.
- The rate starts at 1. The speed slider runs from −2 to 2. Negative rates rewind. The clock clamps at 0 and at `endClock`, the latest finish among the paths. An instant path finishes at its start. An empty path list does not define a finish, and time is unbounded, as it is now.
- At the clamp the frame holds. It does not loop back to empty, and the heat term is zero, so the hold does not shimmer.
- Pause sets the rate to 0 and does not move the speed slider. Play resumes at the slider’s rate. If the slider is sitting on 0, Play uses 1, which is the current behavior.
- Reset sets the clock to 0. It does not move the camera and does not rebuild the drawing. Choosing a different drawing in the menu also sets the clock to 0 and plays that drawing from the start. A positive speed stays. A paused playback resumes at that speed. A negative speed plays forward at the same pace, and a slider on 0 plays at 1. The camera stays where it is.
- Changing the code or the shape slider replaces the paths and leaves both the clock and the camera where they are. A finished drawing, with the slider moved, shows the new shape complete, because the clock is already past the new `endClock` or clamps to it on the next frame. That is the current comment on `setDrawing`, and it stays.
- The speed slider does not replace the drawing.

The local q9–q11 tests check that the canvas id, `#code-editor`, and the three `data-test-id`s exist on the first view. They do not run the clock, and they are worth no points locally. The tests that do score those problems are not in this repository. The plan’s promise is the one the source supports: those five selectors remain on the first view, and play, pause, reverse, and Reset keep the behavior above. Nothing here claims knowledge of what the remote tests click.

## Cost

Rougier’s 19.7 ms for 10,000 one-pixel segments was measured on a 2013 GeForce GT 650M. It is not a budget for this page, and no later source supplies the missing integrated-GPU number for ribbons plus bloom. The plan does not invent one. The halo’s test asks the blur to lift the field beside the opening fan. The pixels that blur reads are still a sixteenth of the capped bitmap. A wider halo is not a license to blur the full buffer, and no new millisecond number is stated.

What the sources do support is a bound on the pixels the blur reads, and an order of surrender if the machine falls behind.

- The bitmap is capped at two device pixels per CSS pixel and at 3840×2160 pixels.
- The halo is a sixteenth of that bitmap, which is Kawase’s downsample, in the range where James and O’Rorke say a low-frequency glow should live.
- The ribbon’s geometric fringe is about one filter radius, not tens of pixels, because his measured cost grew linearly with pixel width.

If the gap between animation-frame timestamps exceeds 25 ms — one and a half times a 60 Hz interval — three times in a row while the tab is visible, the bloom pass stops until the drawing is replaced or the canvas is resized. Twenty-five milliseconds is a missed refresh, not a claim about a particular GPU. Bloom is the pass that stops, because the sheet, the camera, and the clock are the picture, and the halo is the layer `prefers-reduced-transparency` already knows how to remove. The geometric fringe is the next surrender, and only if a later measurement on the running page says the ribbons themselves are the cost. The clock is not simplified and the camera is not disabled to buy frames.

## Where the design lives

These are the parts of the repository the design touches. The order is not a build sequence.

- `src/canvas.mjs` holds the clock, the WebGL2 context, the ribbons, the camera and its opening stance, the pointer and key map, the bloom, the 2D fallback, and the context-loss recovery.
- `animator.css` holds the room, the type, the column widths, the closed-column rule, the control band, the focus outline, `color-scheme: dark`, and the reduced-motion and reduced-transparency presentation that CSS can see. The canvas bitmap’s own halo and heat are not CSS.
- `src/app.gleam` holds `path_color`, the visible wording of labels, the code-column title, the turn sentence, the initial open column, the reveal control’s label, the status role on the error, and the canvas’s name and hidden description. Escape’s place in the page is only that the view marks the editor region. Slider limits, `parse_rate`, and the test ids stay.
- `src/examples.gleam` holds the fan’s timing only. The first path is instant. The later paths stay on 0 to 30. The name `fan` and the coordinates stay. The other examples stay.
- `src/editor_ffi.mjs` holds the theme colors, the token colors, the fault underline and the tip under it, the focus outline, and Escape blurring the editor. Tab continues to indent.

Untouched by this picture: `test/`, the fields of `Point`, `Line`, and `Path`, and the evaluation core of `src/evaluator.gleam` (`eval`, `apply`, and the pattern match that implements them). This picture adds no `Shape` variant and does not recolor a line. The ink is one color, and the interactive view is the camera. Solid shapes are a later language, `docs/plan/3d-language.md`. They are variants, landed together in `src/shape.gleam`, the constructors list, `src/drawing.gleam`, and `src/render.gleam`. They do not move this fan off the sheet.

## Left out

Each of these was a candidate and is excluded for a reason already measured or already ranked.

- An automatic camera move, `autoRotate`, a timed intro, and a lower opening elevation. No duration and no replacement angle were published. A steeper slant would thin the ribbon. The amazement ranking excludes a camera that moves by itself.
- Opening on the empty box’s corners. That pose makes thickness 3 a coverage-dropped hairline. Dolly-out still reaches the box. The opening frames the fan and stays fixed.
- A new `Shape` variant on the fan, for color or for `z`. One path color and the camera already answer this picture. The fan stays on the plane. Solids, which are not this fan, are specified separately in `docs/plan/3d-language.md`.
- Clearing or rewriting `animator-library`. Saved drawings stay as stored.
- A perspective faked inside the 2D fallback. That loop has no camera.
- three.js as a dependency. The build has nowhere to fetch it, and the contracts it would supply are the ones this plan states.
- WebGPU as the base context. It cannot share the element with WebGL2, and desktop coverage is still split.
- `gl.lineWidth` as thickness. Only width 1 is guaranteed.
- Using `Path.start` as depth. It is a time, in tenths of a second.
- A camera-facing billboard stroke. It would cancel foreshortening.
- A ground grid, a horizon, a starfield, a nebula, dust, or a HUD. Each is a second picture. Orientation comes from the stable up axis, from the foreshortened sheet, and from the sentence in the band.
- A history-buffer trail, a feedback bloom, and any effect that reads wall-clock velocity. They do not rewind and they do not hold still while paused.
- A guessed heat multiplier or a guessed bloom iteration count. The tests those have to pass are stated with the lamp. The missing numbers are not.
- Text at luminance 0.865, text sat on 4.5:1, and a second text lightness. The legal text color is the bright end of the band under the stroke.
- A hue on the chrome, or an unpainted stroke that is not white. `Paint` may still choose a color.
- Vignette, grain, chromatic aberration, depth of field, ambient occlusion, reflections, and god rays. Weaker than the lamp, or dependent on surfaces the sheet does not have.
- A particle nib. The hot cap is the nib.
- Lemon yellow, purple accents, Georgia, and uppercase tracked labels. They fight the single lamp or the hierarchy.
- A light-mode theme. It removes the field the lamp needs.
- A loading portal, autoplay sound, and a cleared `localStorage`. The first paint is the room. There is no soundtrack. Saved drawings survive.
