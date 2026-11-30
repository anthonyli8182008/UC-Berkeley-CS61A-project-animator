# Steps to build the plan

This is the order for building `docs/plan/plan.md`. The plan is the picture. These steps are the sequence. If a step and the plan disagree, the plan wins, and this file should be corrected in the same change.

Carry the steps out in order. A session may stop at the end of a step, or at the end of a lettered part inside a step, only when that part’s checks pass and the clock contract still holds. Do not start the WebGL work while the room or the clock checks are failing.

The app to look at is this one, at `gleam dev` and http://localhost:8000. Do not open animator.cs61a.org or any cs61a.org assignment page.

## Limits that apply to every step

- Do not edit `test/`. After any Gleam change, `gleam test` must pass. Those tests look for `<canvas id="animation-canvas">`, `#code-editor`, `data-test-id="shape-slider"`, `data-test-id="speed-slider"`, and `<select data-test-id="drawing-select">` in the view. The code column starts open, because Gradescope's graders click into the editor and type, and a closed column is inert. The editor stays in the view either way: a closed column has width 0 and stays mounted. Do not remove the node to close the column.
- Do not change the fields of `Point`, `Line`, or `Path`. Do not change `eval`, `apply`, or the pattern match that implements them in `src/evaluator.gleam`. This lamp build does not add a `Shape` variant. Solid shapes are the later language in `docs/plan/3d-language.md`, added as variants the way `AGENTS.md` allows.
- Do not clear `localStorage`, and do not rewrite drawings stored under `animator-library`. The retimed fan is only the source in `examples.all`, which loads when that key has never been stored.
- Do not add three.js, WebGPU, a bundler, or a package. Shaders live as strings in `src/canvas.mjs`. `render.gleam` already calls `setDrawing`, `setSpeed`, and `resetClock` by those export names. Keep the exports. Pointer motion stays inside `canvas.mjs` and does not become a Gleam message.
- Do not give the clock a second meaning. Time stays tenths of a second, `dt` capped at 0.1 s, rate starting at 1, clamp at 0 and at `endClock`, hold on the last frame, no loop back to empty. Reset sets the clock to 0, and it does not move the camera. Choosing a different drawing in the menu also sets the clock to 0 and plays that drawing from the start, without moving the camera. Code edits and the shape slider replace paths and leave the clock and the camera where they are. The speed slider does not replace the drawing. Pause calls `setSpeed(0)` and does not move the slider. Play resumes at the slider’s rate, or at 1 if the slider is on 0. `parse_rate` keeps accepting `"2"` and `"2.0"`.
- The heat’s amount and the bloom’s iteration count are not in the plan. Do not copy them from a paper and do not write them down before looking at the opening fan. Step 5 says how to settle them on the running page.
- The list under “Left out” in the plan is not a backlog.

## Where the work goes

| File | What this build changes |
| --- | --- |
| `animator.css` | The room, the type, the column width, the closed-column rule, the control band, the focus outline, `color-scheme` |
| `src/app.gleam` | `path_color`, the column that starts open, the Code button, the titles and sentences, the canvas name and description, the error status. Slider limits, `parse_rate`, and the test ids stay |
| `src/editor.gleam` | The column title, the Escape sentence, the close control’s size |
| `src/editor_ffi.mjs` | Token colors, the fault underline and tip, italic comments, Escape blurs the editor. Tab still indents |
| `src/examples.gleam` | The fan’s timing only |
| `src/canvas.mjs` | The shared clock, the bitmap cap, WebGL2, ribbons, camera, pointer and keys, the lamp, the 2D fallback, context loss |
| `src/render.gleam` | Comments that still say the clock-0 frame is an empty canvas |

`src/shape.gleam` already defines an instant path as `end <= start`. Use that. Do not extend it.

## Step 1. The room, before any new renderer

Do this first. The current 2D loop keeps drawing, so the page can be checked before the camera exists.

In `animator.css`:

- Page, code column, editor ground, and the canvas element’s background are `#000000`. The control panel is `#242424`. Buttons are `#2e2e2e`, and their hover fill is `#3a3a3a`. Text, icons, and control borders are `#e8e8e8`. Sentences that are not controls are `#9a9a9a`.
- Remove the navy grounds, the Georgia titles, the `#3a3a5e` rules, the uppercase labels, and the tracked small caps. Group titles in the built-ins list stay sentence case, which means taking `text-transform: uppercase` off `.reference-group-title` and off the control labels.
- Interface type is `system-ui`: the column title at 16 px weight 600, labels and controls at 14 px weight 500, and sentences at 13 px weight 400. The program and the built-in signatures are `ui-monospace` at 13 px. The active transport label is weight 600.
- The open code column is `34vw`, minimum 320 px, maximum 480 px. Opening and closing both ease the width over 360 ms and leave the node mounted. The closed rule does not set `max-width: 0`. The built-ins list eases between closed and `min(320px, 42vh)` over that same 360 ms, and scrolls inside the open height. `prefers-reduced-motion: reduce` makes those changes instant.
- The control panel stays a bottom band. It does not shrink away and does not cover the square. When the window is short, the square gives up size first. The panel may wrap.
- Play and Pause are one capsule at least 44 px tall. While the drawing runs it reads Pause and is filled white, with black text. While paused it reads Play and is outlined. The icon and the word crossfade in 200 ms. Reset, Code, and Hide stay their own capsules, with one 1 px stroke and a 16 px mark beside the word. Reset is never the filled transport button. The select stays in the page for `data-test-id="drawing-select"`. The menu a person opens is the styled list. The current drawing is a white fill with black text. The slider is an 8 px capsule: empty side black inside a 1 px `#e8e8e8` stroke, filled side white, thumb white with a 2 px black ring. The built-ins summary is a 44 px row with that same chevron, not the browser’s disclosure marker. The list under it eases open and closed.
- Focus is a 2 px solid white outline, offset 2 px, on buttons, the select, both sliders, the editor, the reveal control, and the canvas. Use `:focus-visible` so the ring is absent until focus moves. Do not use a glow. Hover of an outlined control turns its stroke and its words white.
- Set `color-scheme: dark`. Do not add a light theme.
- The error chip, when it is shown, is `#e8e8e8` on `#161616` with a 1 px white border. Keep the extra left inset when the column is hidden, so the Code button does not cover the message.

In `src/app.gleam`:

- `path_color` is `#ffffff`.
- `init` starts with `code_open: False`.
- Remove the visible “Control Panel” heading.
- The reveal button’s text is `Code`. It still calls `ToggleCode`.
- Put this sentence in the control band, in the interface face at weight 400: “Drag to turn the sheet. Scroll to move in or out.”
- The canvas is in the tab order, named “Drawing.” A visually hidden description carries the full map: drag to turn, scroll to come closer, right-drag to slide, Home or double-click to restore the view. Nothing is drawn on the sheet.
- The error element is a status. Its text stays the diagnostic the app already produces. Focus stays in the editor.

In `src/editor.gleam`, the column title is “Drawing code.” Under it, in the same face and color: “Tab indents. Escape leaves the editor.” The close control is at least 44 px.

In `src/editor_ffi.mjs`:

- Editor background `#000000`. Names, operators, line numbers, and gutter text are `#e8e8e8`. Language words are `#9dc1ff`. Shape and type names are `#f0c48a`. Numbers and strings are `#d4c2f5`. Comments are `#9a9a9a` in italic. The active line is `#161616`. Matching brackets are a `#242424` background and the code color is left as is. The gutter background matches the editor. A fault underlines its token, or the line’s code, with a white wave, and repeats the diagnostic under that line.
- The focused editor uses the same 2 px white outline as the page, in place of the 1 px `#6a6aaa` ring.
- Escape, while the editor is focused, blurs it so Tab can leave. `indentWithTab` stays. The keymap runs only while the editor is focused, so Escape elsewhere is left alone.

Done when, on a fresh load at http://localhost:8000:

- The code column is closed, the word Code is visible and at least 44 px, and choosing it shows the column and the Escape sentence. Choosing the close control hides the column again. `#code-editor` is in the DOM in both states.
- The page, the closed column’s page, and the square are black. The control band is `#242424`. Pause, while the drawing runs, is white. Language words are `#9dc1ff`, shape names are `#f0c48a`, and numbers are `#d4c2f5`. An unpainted stroke is white. `Paint` may still choose a color.
- The turn sentence is in the band. The drawing menu, both sliders, the Play/Pause button, and Reset are on screen.
- Tab still indents inside the editor. Escape returns focus to the page.
- `gleam test` passes.
- Playback still runs in the current 2D loop: speed starts at 1, Pause stops it without moving the slider, Play resumes, Reset returns to the start, and the shape slider does not change the speed.

## Step 2. The fan’s timing

Edit only the `fan` string in `src/examples.gleam`. The call is `fan(30, Point(-200, -200))`, and the list is built by cons, so the head is `n = 30`, the line from `Point(-200, -200)` to `Point(300, 200)`. That head path becomes instant: `start` 0 and `end` 0, which is `end <= start`. Paths for `n` from 29 down to 1 stay `0` to `30`. Thickness stays 3. Coordinates stay. The name stays `fan`. The other examples stay as they are.

Do not reverse the list. Do not make more than the head path instant. Do not write a migration for a stored library. To see the retimed fan, use a browser profile in which `animator-library` is absent. If the key is present, leave it, and check the stored drawing under the new room instead.

In `src/canvas.mjs` and `src/render.gleam`, correct comments that say Reset shows an empty canvas. At clock 0 an instant path is complete, and any other path with `clock >= start` shows its start cap.

Done when a browser with no stored library shows one finished stroke of the fan at the first paint, and the other strokes then grow from the shared start. A browser that already has a library still opens the stored drawing. `gleam test` passes.

## Step 3. Rules both renderers share

Stay in `src/canvas.mjs`. Keep `frame`, `penU`, `setSpeed`, `resetClock`, and the clock half of `setDrawing` as they are. `penU` already returns 1 for `end <= start` once `clock >= start`.

- At `u = 0`, draw the start cap. A `moveTo` plus `stroke` of a single point does not show one. In the 2D loop, fill a round dot of the path’s thickness at the start point. Between 0 and 1, keep the current prefix, including the partial last segment. At `u = 1`, stroke the whole path with its round caps.
- Size the bitmap from the CSS size times `min(devicePixelRatio, 2)`. If either side would pass 3840 by 2160, scale that device-pixel size down uniformly so width stays at most 3840 and height at most 2160. Resize when the element’s size or the pixel ratio changes, not on every frame.
- The 2D clear stays transparent over the canvas CSS background `#000000`, so the square matches the page before the first stroke.

Done when the 2D fan still plays, Reset still only moves the clock, and a just-started path shows a dot rather than nothing. The bitmap on a normal window is not larger than the CSS size times 2.

## Step 4. The sheet

This step replaces the successful paint path. The 2D loop from step 3 remains the fallback. Read “What a stroke is,” “The camera,” and “Turning it” in the plan before writing. The research notes describe a camera-facing impostor of Rougier’s. This picture does not use it. The ribbon lies in `z = 0`.

### 4a. The context

On a new canvas element, call `getContext("webgl2", …)` before any call to `getContext("2d")`. A canvas has one context mode. The attributes are `antialias: true`, `depth: true`, `alpha: false`, `powerPreference: "default"`, `preserveDrawingBuffer: false`, and `failIfMajorPerformanceCaveat: false`. If WebGL2 returns null, run the step 3 loop on a 2D context and do not invent a perspective for it. If Lustre replaces the canvas node, choose the context again on the new node.

On `webglcontextlost`, prevent the default so the context may return. On `webglcontextrestored`, rebuild the GPU resources and redraw the current clock. Do not reset the clock and do not move the camera.

Clear the WebGL buffer to `#000000`. Each frame clears and redraws the revealed prefixes. `preserveDrawingBuffer` stays false.

### 4b. The camera

Keep the camera in `canvas.mjs`, beside the clock. `setDrawing`, `setSpeed`, and `resetClock` do not read or write it.

Opening pose, fixed, not fitted to the current paths:

- Perspective, vertical field of view 50°. Aspect is the bitmap’s width over its height, and it is 1 while the layout keeps the canvas square.
- Distance `1035.57` along the diagonal. Position `(d, d, d) / √3`, about `(598, 598, 598)`. Target the origin. Up `(0, 1, 0)`.
- Near 50. Far 12000. Dolly-in stops at 900. Dolly-out stops at 6000.
- Polar angle may approach the poles and may not cross them. Azimuth is unlimited.

Home, and double-click on the canvas, restore that pose and do not move the clock. They restore this pose, not a frame around whatever drawing is open.

### 4c. The ribbon

A program point `(x, y)` is world `(x, -y, 0)`. Half the width is `thickness / 2` in that world. Expand each segment into triangles in the sheet. Round caps and round joins come from the fragment’s distance to the centerline, as in Rougier’s coverage, including his rule that a line below one pixel of screen width keeps a one-pixel footprint and drops coverage. A path of two points has caps and no join. A path of three or more points gets round joins. Do not use `gl.lineWidth`. Do not face the quads at the camera.

Draw only once `clock >= start`, in path order, later paths covering earlier ones, with the depth test off. Overlapping caps do not add. The prefix rule matches `penU` and step 3, including the start cap at `u = 0`.

### 4d. Turning

Follow the OrbitControls map without importing it. Speeds of orbit, dolly, and pan are 1. Damping is 0.05. `autoRotate` stays off. There is no opening dolly and no camera motion once the pointer is up and damping has settled.

- Left button, or one finger, orbits.
- The wheel dollies. A two-finger gesture dollies and pans.
- Right button, or middle button, pans in screen space, and the sheet follows the pointer.
- Arrow keys pan at 7 pixels per keydown, and only while the canvas itself has focus. Listen on the canvas, not on the document, so the editor’s arrows stay on the code.
- The right button does not open the browser menu on the canvas. The wheel over the canvas does not scroll the page and does not move a slider. Pointer events on the panel, the editor, and the sliders stay as they are.

Under `prefers-reduced-motion`, damping is off and the view stops with the pointer. Playback is not paused by that preference.

Done when, with WebGL2 available and no stored library:

- The first paint is one ray and a cap, off axis, on black, with no camera move of its own. Over the next second the other lines leave the point. The clock holds when the fan finishes.
- Dragging turns the sheet, the wheel moves in and out and stops at 900 and 6000, and a grazing turn thins the lines without deleting them. Home and double-click return to the opening pose and leave the clock where it is.
- Reset replays from clock 0 and leaves the pose. The shape slider and an edit replace the drawing and leave both the clock and the pose.
- Arrow keys pan only while the canvas is focused. Arrow keys in the editor move in the code.
- Forcing the 2D fallback, or a browser where WebGL2 is missing, still shows the lamp-colored stroke loop, the same room, and no handmade perspective.
- `gleam test` passes.

## Step 5. The lamp

Stay on functions of the current paths and the current clock. Do not keep the previous frame, do not run a feedback glow, and do not read wall-clock velocity. Work in linear light: decode the sRGB hexes, add the halo in linear, apply the shoulder, then encode back to sRGB.

The shoulder leaves every sample at or below white unchanged. Only the excess above white is compressed, per channel, by `e / (1 + e)`. The unpainted body is `#ffffff`. Excess above white encodes back to white. Do not run that operator on the whole sample.

Paint in this order:

1. The revealed ribbon, with analytic coverage.
2. The same coverage, feathered by about one filter radius past the geometric edge. This fringe stays about one radius. The wide light is the blur, because a wide geometric fringe is the cost that grew with pixel width.
3. A bloom of the stroke image just drawn. The mask is the ink. The field is empty in that mask. Downsample to one sixteenth of the area of the capped bitmap, which is one quarter on each side, then repeat Kawase’s 4-tap blur. Add the result to the stroke image. Do not mix it with the previous frame’s halo.
4. The round cap at the moving end is the cap the stroke already has. Do not add a second disc. It is present while `0 ≤ u < 1`. An instant path has no traveling nib.
5. Extra brightness on the part of a stroke revealed in the last five tenths of a second, falling linearly to zero at the trailing edge of that window. Multiply it by zero once `clock` reaches the drawing’s `endClock`.

The five-tenth window is fixed. The unpainted body is white, so a hot tip stays white rather than picking up a hue.

The iteration count is not fixed. On the opening fan at the opening camera, raise it until the field beside the strokes is lifted off black, the glow is wider than the one-radius fringe, and a corner the fan does not reach stays at the clear color. The smallest count that is merely detectable is not done. Then stop, and comment the count the same way. If the page cannot be viewed, leave both values unset and say so. Do not substitute a number from a paper.

Under `prefers-reduced-transparency`, omit the halo and the geometric fringe and keep the solid ribbon. The nib stays, and it does not blink. There is no pulse under `prefers-reduced-motion`.

If the raw gap between animation-frame timestamps exceeds 25 ms three times in a row while the tab is visible, stop the bloom pass until `setDrawing` runs or the canvas is resized. Use the raw gap, not the clock’s capped `dt`. Do not drop the fringe for that test, and do not simplify the clock or disable the camera to buy frames.

Done when forward, pause, reverse, and a return to the same time show the same frame; the held fan does not shimmer; a corner of the opening view stays the clear color; the moving ends are plainly hotter than the ink and match it at the hold; and the 2D fallback still has no halo.

## Step 6. Check the whole picture

Run `gleam test`. Then, at http://localhost:8000, with WebGL2 available:

- No stored library: one finished ray and a cap, then the fan opening over about three seconds at speed 1, hottest at the moving ends, then a still hold. The column starts open. The turn sentence is readable. The only saturated amber is the drawing.
- Drag, wheel, right-drag, arrows while the canvas is focused, Home, and double-click behave as step 4, and none of them restart the clock or move the speed slider.
- Pause, Play, Reset, a negative speed, the shape slider, and a code edit keep the contract in the Limits section. A failed edit keeps the last good frame, shows the status message, underlines the fault, and repeats that message under the line. An empty drawing turns the camera and draws nothing.
- A stored library is unchanged. Its drawing opens as stored, under this camera and this lamp.
- The 2D fallback is the same room and the same controls, with the lamp-colored stroke loop and no camera.

Do not claim anything about what the remote grader clicks. Those tests are not in this repository.

## After the last step

The plan’s “Left out” list stays out, including an automatic camera move, a lower elevation, a `z` or color variant, a cleared library, a faked 2D perspective, a ground grid, a HUD, a history trail, a particle nib, and a second text color. If a check fails, fix the implementation. Do not edit the plan to match a shortcut.
