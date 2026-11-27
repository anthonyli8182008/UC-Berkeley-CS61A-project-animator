# Review of the critique of the final plan

Retrieved 26 November 2026. This note records the arithmetic and the decisions behind the revision of `docs/plan/plan.md`. The plan it revises is kept, unchanged, at `docs/plan/old-plans/plan-before-critique.md`. The critique at `docs/plan/plan-critique.md` was not edited. No assignment page and no copy of the hosted animator were opened. The app was not run. The picture under review is the plan’s, and the facts used to check it are the plan, the notes it cites, and the local source and stylesheet those notes already describe.

`AGENTS.md` was read against the revised plan. No rule there contradicts the revision. The playback contract, the fields of `Point`, `Line`, and `Path`, the evaluator core, `test/`, and the `localStorage` key are unchanged. Nothing in that file was edited.

## What was read, and what was retrieved for this note

Read in full before any decision: `AGENTS.md`, `docs/plan/plan.md`, `docs/plan/plan-critique.md`, `docs/research/final-plan/color-camera-and-cost.md`, the five notes in `docs/research/immersive-3d/`, `docs/research/ui-ux.md`, `docs/research/aesthetics-of-attention.md`, `animator.css`, `src/examples.gleam`, the clock and stroke functions in `src/canvas.mjs`, the initial model in `src/app.gleam`, and the editor theme in `src/editor_ffi.mjs`. `docs/research/immersive-3d/renderer-limits.md` had already quoted the same source; the lines used below were read again so a number was not taken from the critique.

Retrieved for gaps the earlier notes do not close:

- Reinhard, Stark, Shirley, and Ferwerda, “Photographic Tone Reproduction for Digital Images,” University of Utah UUCS-02-001, 14 January 2002, equations 3 and 4 in section 3.1. Equation 3 is \(L_d = L / (1 + L)\). Equation 4 is \(L_d = L (1 + L / L_{white}^2) / (1 + L)\), and \(L_{white}\) is the smallest luminance mapped to pure white. Setting \(L_{white}\) to infinity returns equation 3. — [Utah tech report](https://www-old.cs.utah.edu/docs/techreports/2002/pdf/UUCS-02-001.pdf)
- Selig Hecht and Esther U. Mintz, “The visibility of single lines at various illuminations and the retinal basis of visual resolution,” *Journal of General Physiology* 22 (1939): 593–612. The abstract’s range is a just-resolvable opaque line against a bright field, about 10 minutes of arc at the lowest illuminations and 0.5 second of arc at the highest. — [PMC2142007](https://pmc.ncbi.nlm.nih.gov/articles/PMC2142007/)
- The CSS reference pixel, as quoted by NIST IR 8456 from CSS Values and Units: about 0.0213 degrees at a nominal arm’s length of 28 inches on a 96 dpi device. — [NIST IR 8456](https://nvlpubs.nist.gov/nistpubs/ir/2023/NIST.IR.8456.pdf)

Hecht’s range is a detection threshold for a dark line. It is not a width at which a luminous stroke reads as a body, and it is not used as a target. The CSS reference pixel is used only to keep a camera angle from being treated as an angle at the eye. No photometry of these hexes was found, and none was invented. No paper found here gives a bloom iteration count, a heat ratio, or an elevation for this fan.

## Arithmetic

Relative luminance uses the WCAG coefficients on linear sRGB, \(0.2126 R + 0.7152 G + 0.0722 B\). Contrast is \((L_1 + 0.05) / (L_2 + 0.05)\) with the lighter value on top. Decoding `#ff8300` gives linear RGB \((1, 0.22697, 0)\) and luminance \(0.37493\). The earlier note’s \(0.22853\) is the pre-rounding green of the in-gamut sodium point; the 8-bit hex decodes to \(0.22697\). Contrast of `#ff8300` on `#240d00` (luminance \(0.00663\)) is \(7.504\). The critique’s \(7.50\), \(0.375\), and \(0.0066\) match.

The same decode reproduces the plan’s other grounds: `#3a1900` luminance \(0.01595\), `#441e00` \(0.02157\), `#4f2400` \(0.02924\), `#592a00` \(0.03780\), `#121214` \(0.00612\), `#f3efe6` \(0.86501\). Contrast of `#f3efe6` is \(13.87\) on `#3a1900`, \(12.78\) on `#441e00`, \(11.55\) on `#4f2400`, \(16.31\) on `#121214`, and \(16.16\) on `#240d00`. `#bab09e` on `#441e00` is \(6.84\). `#da6f00` on `#121214` is \(5.57\). `#ff8300` on `#bab09e` is \(1.15\). `#ff8300` on `#441e00` is \(5.94\). `#e25c4a` on `#3a1900` is \(4.45\), and on `#240d00` it is \(5.18\). `#e2dcd0` has luminance \(0.719\) and contrast \(13.71\) on `#121214\). The critique’s contrast list matches. Field against column is \((0.01595 + 0.05) / (0.00663 + 0.05) = 1.16\).

`src/examples.gleam` builds `fan` by cons, so the first path is \(n = 30\): `Line(Point(-200, -200), Point(300, 200))`, thickness \(3\), times \(0\) to \(30\). The other paths are \(n = 29\) down to \(1\), ending at \((n \cdot 10,\ 200)\). World \(+Y\) is up, so a program point \((x, y)\) is world \((x, -y, 0)\). The first ray runs from \((-200, 200, 0)\) to \((300, -200, 0)\). Its length is \(\sqrt{500^2 + 400^2} = \sqrt{410000} = 640.31\). The critique’s “about 640 units” matches. Length over thickness is \(640.31 / 3 = 213.4\). The farthest fan point from the origin is \((300, -200, 0)\) at distance \(360.56\).

The box sphere is \(500\sqrt{2} = 707.11\). The archived plan’s opening distance is \(707.11 / \sin 20^\circ = 2067.44\). A face-on width of \(3\) at that distance is \(3 / 2067.44\) radians \(= 0.08314^\circ\), which is \(1/12.03\) of a degree and \(1/601\) of a \(50^\circ\) field. At distance \(900\) the same face-on width is \(0.191^\circ\), \(1/262\) of the field. Those two critique figures match, and they are face-on. They are angles inside the camera, not angles at the eye: a CSS reference pixel is about \(0.0213^\circ\) only when the pixel itself is that angular size, and the square does not subtend the camera’s \(50^\circ\).

The opening direction is \((1,1,1)/\sqrt{3}\), target the origin, up \((0, 1, 0)\), vertical field \(50^\circ\), square aspect. Screen size is the projected NDC length divided by 2, because NDC runs from \(-1\) to \(1\) across the square. The width vector is perpendicular to the first ray in the plane \(z = 0\), placed at the ray’s midpoint, and half of thickness \(3\) long on each side. That projection gives a foreshortened fraction of the square of \(0.00093\) at distance \(2067.44\), \(0.00190\) at distance \(1035.57\), \(0.00221\) at distance \(900\), and \(0.00250\) at distance \(800\). The face-on fraction at \(2067.44\) is \(0.00166\), so the oblique ribbon is about \(0.56\) of the face-on figure. On a square \(720\) CSS pixels tall, an example and not a measured window, the foreshortened width is about \(0.67\) CSS pixels at \(2067\) and about \(1.4\) CSS pixels at \(1036\). One CSS pixel is a square about \(1074\) CSS pixels tall at the far pose and about \(525\) CSS pixels tall at the close pose. Rougier’s one-pixel floor, already in the notes, drops coverage below one pixel and keeps a one-pixel footprint. At \(2067\) that floor applies to the example square. The critique’s “hairline” holds, and the face-on twelfth of a degree understates how thin the oblique ribbon is.

The distance at which every fan point lies at \(20^\circ\) or less from the view axis is \(1035.57\). The camera position is that distance along the diagonal, component \(597.89\), about \((598, 598, 598)\). At that pose the first ray’s screen length is \(0.68\) of the square’s height. At distance \(900\) the farthest fan point is at \(22.9^\circ\), radial NDC \(0.91\), still inside the field. At distance \(800\) it is at \(25.6^\circ\), radial NDC \(1.03\), so it has left a \(50^\circ\) field, while the width fraction is still \(0.00250\) (about \(1.8\) CSS pixels on the \(720\)-pixel example). The ribbon cannot become a wide bar while the whole ray stays in frame. The aspect ratio \(213\) is why. The corners of the sheet’s square, \((\pm 500, \pm 500, 0)\), are at \(41.7^\circ\) from the axis at distance \(1035.57\) (radial NDC \(1.91\)) and at \(6.7^\circ\) at distance \(6000\) (radial NDC \(0.25\)).

A \(1280\) px window at the plan’s `34vw` column is \(0.34 \times 1280 = 435.2\) px, under the \(480\) px cap, so the animation column is \(844.8\) px. The archived plan’s “about \(800\)” is a loose rounding. The \(480\) cap binds above \(480 / 0.34 = 1412\) px. The current stylesheet is \(42\%\), minimum \(320\), maximum \(720\), navy grounds, Georgia titles, \(11\) px uppercase monospace labels in `#b8a888`, a `#3a3a5e` rule, and `#c792ea` on the active button and the slider. `src/app.gleam` starts `code_open: True` and `paused: False`. Those parts of the critique match the source.

At speed \(1\), one second advances the clock by \(10\) tenths. A path from \(0\) to \(30\) is then at \(u = 1/3\). Five tenths is half a second and \(5/30\) of the fan’s reveal. Those timing claims match the plan and `src/canvas.mjs`.

Text is a uniform scale of the linear RGB of `#f3efe6`. The brightest 8-bit encoding of that scale whose contrast on `#240d00` stays under the stroke’s \(7.504\) and whose contrast on the hover fill `#592a00` stays at or above \(4.5\) is `#a7a49e`, luminance \(0.372\). Its contrasts are \(7.46\) on the field, \(4.81\) on the hover fill, \(5.33\) on the button `#4f2400`, \(5.90\) on the panel `#441e00`, \(6.40\) on `#3a1900`, and \(6.82\) on `#2a1814\). The quietest encoding in that same legal band is `#a19f98`, hover contrast \(4.515\). The next darker encoding, `#a19e98`, is \(4.48\) on the hover fill and fails. `#2a1814` is not on the sodium ray: its blue channel is nonzero, and its red and green are different scales of the lamp. It is not used.

## Decisions

### 1. The first frame is one ray, not a sheet

Claim. The first painted frame is one finished ray and one cap. A sheet needs extent in two directions. Until the other lines leave the point, the camera has nothing to foreshorten, and a slanted stroke in a square is a drawing.

What the sources say. The plan’s timing is the one the claim describes, and `penU` plus the plan’s \(u = 0\) rule do produce a cap rather than a hidden path. Yantis and Jonides, as the amazement and attention notes use them, give the abrupt object its advantage over a fade. The attention schedule wants one figure in the first fifth of a second and one motion onset inside the first second. The fan’s source confirms the ray is \(640\) units long and the other twenty-nine share its start.

Decision. Justified. The plan’s sentence that the first frame is already a foreshortened sheet does not survive the geometry. Kept the timing: one instant path, twenty-nine paths from \(0\) to \(30\). Changing that to a finished fan at clock \(0\) would spend the motion onset the attention note is using. The plan now says the first paint is one ray and a cap, and the sheet is what the first second builds.

### 2. Thickness 3 at the opening distance is a hairline

Claim. Distance about \(2067\) makes thickness \(3\) about a twelfth of a degree, a six-hundredth of the field, and a hairline. The one-pixel floor then drops coverage, so the ink can arrive dimmer than `#ff8300`. Dolly-in at \(900\) is still about a two-hundred-sixtieth of the field. The prose says “thick strokes.” The Reinhard shoulder needs a core with area, and a hairline’s core is the pixel.

What the sources say. The face-on fractions match the arithmetic above. The oblique projection is thinner, about \(0.67\) CSS pixels on a \(720\)-pixel square, so the floor applies. Rougier’s rule is already in the VFX note. Reinhard’s equation 3 applied to the lamp’s red channel of \(1\) yields \(1/2\), so a shoulder of that form also moves the body off `#ff8300`, core or not. Equation 4 maps its white point to \(1\) and every lower luminance to less than \(1\), so it cannot hold the body at the lamp and also carry a brighter tip to white. Hecht’s paper does not supply a “body” width. No source here measures one.

Decision. Justified on the hairline, the coverage drop, and the word “thick.” Justified in part on the shoulder: the missing area is real, and applying either published operator to the whole sample would also darken a wide stroke. Not taken as a demand for a new pixel count. The opening distance changes, in item 17, to the fan’s own \(20^\circ\) frame. That clears one CSS pixel on a square taller than about \(525\) CSS pixels and leaves the ribbon about \(1.4\) CSS pixels on the \(720\)-pixel example. Past that, the ray leaves the field before the width becomes a bar. The lamp’s area is the halo. The plan stops calling the ribbons thick. The shoulder, in item 3, is equation 3 on the excess above the lamp only. An input at or below the lamp is unchanged, so the body encodes `#ff8300` and the dim halo stays on the sodium ray. An input far above the lamp approaches white.

### 3. The heat has no amount, and the halo is only “present”

Claim. Five tenths will read as a tip if the extra light is large and will be invisible if it is a nudge. The halo’s iteration count is the smallest at which the glow is wider than the one-radius fringe, with a corner kept clear. That tests “there is a halo,” not “this is a lamp.”

What the sources say. The five-tenths window is the plan’s own fraction of the fan, and no paper in the notes measures a better band. Kawase, as Oat describes him, ties width to iteration count and does not give a count for this picture. GPU Gems isolates glow from the ink. None of those sources gives a mix for “plainly hotter” or “lights the air.”

Decision. Justified. The window of five tenths stays, because it is still half a second inside the first second and one sixth of this reveal, and because inventing a different duration would be the unmeasured number the plan refused. The amount of excess does not become a constant. The shoulder is the one in item 2: Reinhard’s equation 3 on the excess above the lamp, so the body is a fixed point. The test is the picture: after that shoulder, the moving end is nearer white than the body, higher in luminance and lower in saturation, the body stays `#ff8300`, and at the clamp the excess is zero so they match. A tip that stays the body’s amber fails. The halo’s count is the one that lifts the field beside the opening fan off the clear color, wider than the one-radius fringe, with a corner the fan does not reach left at the clear color. The smallest detectable count fails that test. Both tests are criteria. No mix and no iteration integer were published, so neither is written down.

### 4. The room scales are near-black, and nobody viewed them

Claim. `#ff8300` on `#240d00` is the right hue and barely a room. The column, the panel, and the buttons are three near-black browns. In the first second the page is a dark theme that has gone from navy to brown. The research inferred the steps were visible and recorded no viewing.

What the sources say. The luminances match. Column against field is \(1.16:1\). The color note says no mix was published for the hall and calls \(0.042\) an inference. No viewing of these hexes is recorded there. No source retrieved for this note measures the luminance at which this amber is recognized as hue.

Decision. Justified as a challenge to the word “visibly.” Not taken as a license to raise the scales. A brighter cast would be another unmeasured mix, and text still has to clear \(4.5:1\) on it. The scales \(0.018\), \(0.042\), \(0.058\), \(0.078\), and \(0.10\) stay. The plan stops saying the \(0.042\) step is known to read as a room. The field, the column, and the editor use \(0.018\). The panel and the buttons keep the higher steps so the tools remain a band of the same ray.

### 5. Off-white type is the bright object, and the layout is the current page

Claim. The deletions of Georgia, small caps, the rule, and the purple are right, and they leave an ordinary dark tool. On a \(1280\) px window the editor is still open. Early fixations land on text, and the important region has to be the biggest. The square is almost empty. `#f3efe6` at luminance \(0.865\) is \(12.78:1\) on the panel and \(16.31:1\) on the editor. The stroke is \(7.50:1\) and a hairline. Fourteen-pixel off-white labels are brighter chrome than the \(11\) px `#b8a888` labels they replace.

What the sources say. The contrasts match. The \(1280\) px column is \(435\) px, not a room of \(800\) px. `ui-ux.md` reports the NN/g result that \(78\%\) of the first three fixations on web pages were on text, and it says the strongest value contrast should be the drawing against its field. The same note’s first-second list includes the source in the editor. The stylesheet confirms the current voices the critique names.

Decision. Justified on the contrast and on the open column. The “about \(800\)” figure is corrected to \(845\) px when that column is open; the opening view no longer uses it, because the column starts closed. Text at luminance \(0.865\) is removed. The replacement is `#a7a49e`, the bright end of the legal band in the arithmetic above. Sitting on \(4.5\) was not taken. `#a19f98` clears the hover fill by \(0.015\), and the next encoding fails. The plan already refuses to shave a computed ratio into a pass, and this text has to clear \(4.5\) on the hover fill as well as stay under the stroke on the field. One text color is used for labels, sentences, and code. A second lightness would be a mix no source measures. Comments are the same color in italic, which is a distinction that does not invent a luminance.

### 6. The lamp color is also the chrome

Claim. Play starts active, so the first frame includes a \(44\) px button with a \(2\) px `#ff8300` border. Both sliders use that hex. Keywords are `#da6f00`, the lamp at \(0.70\), \(5.57:1\) on `#121214`. The plan refuses a solid amber button and then paints the lamp on the edge, the thumbs, and `fn` and `case`.

What the sources say. `paused: False` is the initial model. The keyword hex is the lamp’s linear RGB at \(0.70\), and the \(5.57\) contrast matches. The focus ring and the error border are absent in the resting, successful picture, as the critique says.

Decision. Justified. `#ff8300` leaves the controls, the slider accent, and the syntax colors. The active button keeps weight \(600\) and gains a \(2\) px border in `#a7a49e`, which is \(5.33:1\) on the button fill. The slider accent is that same text color, \(5.90:1\) on the panel, above the \(3:1\) non-text floor. Keywords, code, comments, and line numbers are `#a7a49e`, and comments are italic. The active line is `#3a1900` and matching brackets are `#441e00`, the existing scales \(0.042\) and \(0.058\). Code on them is \(6.40:1\) and \(5.90:1\). The error chip uses `#3a1900` as well. `#2a1814` is off the ray, as the arithmetic records, so it is dropped. The error border stays `#e25c4a`: \(4.45:1\) on `#3a1900` and \(5.18:1\) on `#240d00`, both above the \(3:1\) non-text floor. The focus ring stays `#f3efe6` and stays off until focus moves.

### 7. A stored library does not get the retimed fan

Claim. The designed onset exists only when `animator-library` has never been stored. A saved fan is still thirty lines from \(0\) to \(30\). For paths that all start at \(0\), time \(0\) is caps. The plan does not describe that frame.

What the sources say. The plan already refuses to clear the key or rewrite source. `AGENTS.md` requires that. The cap at clock \(0\) follows from the plan’s own \(u = 0\) rule. What a particular browser has stored is not in the repository.

Decision. Justified as a description of the limit. Not taken as a reason to rewrite saved drawings. The plan now says the retimed fan is the unstored start only, and that a stored drawing opens as stored, at the current clock, under this camera and this lamp. It does not describe anyone’s source.

### 8. The turn is unpublished

Claim. The orbit, the dolly, the pan, and the grazing thin-out are a place, and the first seconds do not enter it. Coplanar lines do not parallax. Foreshortening of a finished fan is a perspective drawing, which people already know how to file. The canvas is named “Drawing.” The gesture map is a description that is not drawn. Nothing tells a sighted person that the square turns.

What the sources say. The amazement note excludes a camera that moves by itself, and no duration was measured. Slater’s desktop limit is the same note’s boundary. The plan’s hidden description is for the accessible name, and the plan refuses a HUD on the sheet. The attention note’s accommodation is a revision of what the mark is. The critique is right that a hidden description does not show a sighted person the drag.

Decision. Justified. Taken as a sentence in the control band, in `#a7a49e` at weight \(400\), not as a mark on the ink: “Drag to turn the sheet. Scroll to move in or out.” A quieter hex was not taken. The band has one derived text color, and a second luminance is an unmeasured mix. The sentence is secondary by being prose in the band, the same wording job as the Escape sentence, rather than by a second brightness. Home and double-click stay in the accessible description. An automatic turn stays out. No duration was measured, and the ranking that left a self-moving camera off the list still holds.

### 9. The square is a niche, and the editor is a second light

Claim. The halo is kept local, so the lamp does not light its air. The sodium cast is a flat step of CSS, lighter than the square, and the margin is a frame. The plan builds two illuminants: the column at luminance \(0.016\), and the editor at `#121214`, luminance \(0.0061\). Boynton’s point is that one mono-frequency light changes amount, not hue. Keywords then put the lamp’s hue back on the foreign ground.

What the sources say. The color note put the editor off the ray so the scaffolding would read as scaffolding, from Tate’s exposed machinery. The amazement note’s transferable slice is one hue changing the surroundings, with the type still readable. Boynton, as that color note quotes him, is about amount rather than new hue. A neutral editor is a second chromaticity. Tate’s text does not say the scaffolding has to be a different hue. The \(1.16:1\) step between column and field is a hard edge at a small ratio. Whether that edge reads as a frame was not viewed.

Decision. Justified in part. The column, the page, the editor, and the clear color become one ground, `#240d00`. The square’s edge is no longer a step. The panel stays one step lighter, on the same ray, so the tools are a band and not a mat around the picture. The editor moves onto that ground. The “off the ray” choice was a reading of Tate that his text does not require, and it fought Boynton once the editor was a third of the view. The halo’s new test is what lights the air. No new scale was added.

### 10. Orbit is unused in the opening, and an empty field cannot be inhabited

Claim. The plan obeys Slater and then leaves orbit, dolly, and pan out of the opening, so the first seconds stay a picture in a window. With no ink, the camera turns and nothing is drawn. An invisible plane cannot be inhabited. The world is the drawing, and the drawing sits in a viewport.

What the sources say. Slater’s sentence is that a desktop does not yield place illusion by ordinary looking. The amazement ranking therefore aims at an event in the picture, not at place illusion. The plan already refuses a ground grid, a horizon, and a starfield as a second picture. An empty path list is a real state of the clock.

Decision. Justified as a cap, and the wrong edit if the cure is a self-moving camera or a ground drawn under the strokes. The opening stays a fixed stance. The sentence in item 8 is how a person finds the orbit. An empty drawing still turns, and it still shows nothing in place of the sheet. The plan says so. The world of this picture is the sheet of strokes.

### 11. Keeping the column open makes a restyle

Claim. The required controls explain the band. They do not explain an open code column, a band that never yields, \(44\) px buttons, and near-white labels. Figma’s minimize collapses sidebars while the work stays reachable. Navy, purple, a square, and transport were already the page. Amber, `system-ui`, and a tilt change the costume.

What the sources say. `ui-ux.md` says the artifact is the only large region, hiding the column is an explicit control, and the first second contains the source in the editor. The amazement note says Hydra’s hide-as-normal does not transfer, and that Figma’s minimize does: the canvas takes the window, and the tools stay reachable. It also says Eliasson’s exposed rig is the closer model. `src/app.gleam` starts with the column open. The editor id stays in the view when the column is hidden, which is what the local presence checks look for. The \(44\) px target is the enhanced size `ui-ux.md` already recommended, above the \(24\) px floor.

Decision. Justified on the open column and the near-white labels. The column starts closed. The editor stays in the document, the reveal control is a visible “Code” of at least \(44\) px, and the menu still shows the drawing’s name. That is the minimize the amazement note allows, not a deleted instrument. The ui-ux sentence that the source is on screen in the first second is the part not taken: the same note says text takes the early fixations, and an open column of the fan is that text. The band stays, including the \(44\) px buttons, because Pause and the graded controls are the product’s floor. The labels change color, in item 5. They do not shrink.

### 12. The 2D fallback is a recolor

Claim. The room, the type, and the controls are the same either way, and the picture is today’s stroke loop in the lamp color, with no camera. That session is a recolor. The spatial work sits in the other context, inside the same frame.

What the sources say. The interactive-3D note treats a 2D context as unable to be the perspective camera, and it calls a faked perspective in that context a restyle of the same loop. Thickness \(3\) in the current 2D mapping is \(3/1000\) of the square, about \(2.2\) CSS pixels on a \(720\)-pixel square. The fallback was already a thin stroke.

Decision. Justified as a cap. The room, the type, and the closed column are shared, so the fallback is not the navy page with an amber stroke. It still has no camera and no halo. The plan says the spatial picture is the one WebGL2 creates, and the 2D loop does not grow a pretend one.

### 13. The isometric citation is doing work the sheet has not earned

Claim. The cube diagonal is the published direction in which a solid with a boundary reads as spatial in one still. This sheet has no boundary. The square that dominates the canvas is the clear color, until the fan has spread.

What the sources say. The color note cites the isometric direction as \(45^\circ\) about the vertical and \(\arctan(1/\sqrt{2})\) up, and it says the projection here is perspective, not parallel. The fan at clock \(0\) is one segment. One segment does not show a plane. By one second, twenty-nine paths are at \(u = 1/3\) and the directions differ.

Decision. Justified about the first frame. The direction stays. No source in the notes, and none retrieved here, names a better elevation for a planar fan. Item 17’s closer pose is what makes the spread fan occupy the field. The plan no longer says the first frame is that solid’s still view. It says the direction is the one the notes had, used so that once the fan has spread the plane is foreshortened.

### 14. The camera stored beside the clock cannot supply the first second

Claim. The split between stance and clock is the strongest architectural choice in the plan. The first second is defined as the opening stance with no motion of its own, so the split cannot be the opening’s astonishment.

What the sources say. The playback contract requires the clock to move only as it does now, and a drag must not restart it. The amazement ranking excludes `autoRotate` and an unmeasured intro.

Decision. The praise is fair, and the limit is fair. Kept the split. The opening’s event is the lamp and the fan’s spread at that fixed stance, not a camera move. The stance is changed in item 17 so the fixed view is the close one.

### 15. Clock-pure effects can rewind a lamp, and have not been told to show one

Claim. The ribbon, the fringe, the mask-and-blur, the nib, and the five-tenth heat are functions of the paths and the clock. Refusing a history buffer is what keeps the hold still. The corner rule and the smallest iteration count then spend that structure on the smallest halo that counts as present. The heat’s cutoff is equally unscaled.

What the sources say. This is item 3, read from the architecture. The VFX note’s reason for refusing feedback still holds: a history buffer does not rewind and does not hold.

Decision. Justified. The architecture stays clock-pure. The tests in item 3 replace “smallest” and “no amount.” No trail, feedback glow, or velocity buffer is added.

### 16. One path color is right, and the volume on offer is a card

Claim. A `ColorLine` or a variant with \(z\) is allowed, and this opening does not need either. Every stroke shares one \(z\), so orbit never shows one line passing in front of another. Turning the card shows that it is flat. Afrum’s second reading is a solid that turns out to be planes. Here the second reading is the same fan on edge. That is a smaller revision than a space.

What the sources say. `Path` has no color field. The app paints every path with one constant. `AGENTS.md` allows a new `Shape` variant and forbids new fields on `Point`, `Line`, and `Path`. The NVIDIA note, as the plan uses it, says coincident surfaces should not be ordered by the depth buffer. Afrum, in the amazement note, is a cube that resolves into planes when the viewer approaches. This fan’s geometry is coplanar even if a \(z\) variant exists, unless the source changes.

Decision. The critique agrees with the plan, and the agreement is kept. A variant is not added. The limit is stated as a cap: the turn shows a sheet, including the edge-on thinning, and it does not show one stroke passing in front of another. That edge-on thinning is the second reading this picture has. Adding \(z\) would not move the fan off the plane.

### 17. The opening frames the empty box

Claim. Framing the whole box sets the distance from the corners, not from the fan. The fan occupies roughly the middle of the box, and only one line at the first instant. A fixed closer pose would still leave the camera unmoved by an edit. Dolly-out already stops at \(6000\). The far pose can exist without being the first one. The recommendation is to open closer, and more on the slant, framing the fan with a margin of dark field, so thickness \(3\) reads as a body above the one-pixel floor.

What the sources say. The \(20^\circ\) margin and the isometric direction are the plan’s. Refitting the camera to the current paths would move the view when the shape slider or the code changes, which the playback contract forbids. The arithmetic above shows that the fan’s own \(20^\circ\) frame is distance \(1036\), and that a pose close enough to make a wide ribbon pushes the farthest fan point out of the field. A lower elevation would foreshorten the width further. No measured elevation replaces the diagonal.

Decision. Justified on framing the fan, and on keeping that pose fixed. Taken: the opening puts every point of the fan at or inside \(20^\circ\), target still the origin, distance about \(1036\), position about \((598, 598, 598)\). Dolly-in stays \(900\), outside the box sphere by about \(193\). Dolly-out stays \(6000\), so the box is still reachable. Edits and the shape slider do not move the camera. “More on the slant” is not taken. It would thin the ribbon the same criticism says is too thin, and no source gives the replacement angle. “A body of light” is not taken as a pixel target. No source measures one, and the aspect ratio makes it unavailable inside the frame. The body is the halo around a ribbon that clears one CSS pixel on a square taller than about \(525\) CSS pixels, and is about \(1.4\) CSS pixels on the \(720\)-pixel example. Other drawings can cross this opening frame. Home restores this stance, not a frame fitted to whatever is open.

### 18. Even the successful path is a picture set into a page

Claim. The context is opaque, the clear color paints the square, and the room color is CSS outside it. The two contexts share a frame and do not share a world. The one everyone can be promised is the recolored Animator.

What the sources say. Alpha is off because the sheet is opaque, which is the plan’s reason. Item 9 removes the color step at the square’s edge. Item 12 is the fallback.

Decision. Justified about the fallback, addressed about the frame. The canvas remains a square bitmap. Its CSS background, the clear color, the column, and the page are one hex, so the rectangle is not a contrasting niche. The bitmap is still a bitmap. The plan does not pretend the page has become a volume outside the sheet.

## The four recommended changes

**Open closer, and more on the slant, framing the fan.** Closer and framed to the fan: taken, item 17. More on the slant: not taken, same item. Thickness \(3\) as a wide body: not available inside the frame, item 2. Dolly-out and a fixed camera: kept.

**Let the body light the air.** Taken as tests, not as constants, item 3. The mask stays a function of this frame. A corner may stay dark. The smallest detectable halo is rejected.

**Make the page one dark room, with type near the \(4.5:1\) floor, and stop painting the controls with full `#ff8300`.** The one ground and the removal of `#ff8300` from the chrome: taken, items 6 and 9. Type near the floor: not taken. The text is the bright end of the band that stays under the stroke’s contrast and still clears \(4.5\) on the hover fill, item 5.

**Tell the person the sheet turns, and start with the code column closed.** Both taken, items 8 and 11. The sentence is in the control band, because the column starts closed and a sentence inside it would be hidden in the first second. The controls underneath stay.

## What is still unknown

No one has viewed these hexes. Whether `#240d00` is recognized as amber in the first second, rather than as near-black, is unmeasured. The heat ratio and the bloom iteration count are unmeasured; the plan states the tests they have to pass and does not supply the missing numbers. The CSS pixel height of the square depends on the window and the control band, and the band’s pixel height is not fixed by the stylesheet, so the pixel examples above are examples. Hecht’s detection threshold was not converted into a design width. Gradescope’s remote tests remain unread, as the earlier note left them.
