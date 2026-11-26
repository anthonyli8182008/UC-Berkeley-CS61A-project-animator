# Proposal: a lit stage you can turn

This replaces the quiet-sheet drafts in `docs/plan/first-proposal.md` and `docs/plan/proposal.md` as the plan to iterate. Nothing in the app has been changed. The notes for this pass are in `docs/research/immersive-3d/`, and the synthesis is `docs/research/immersive-3d/synthesis.md`.

The page stops looking like a flat drawing beside a code editor. The canvas is a dark stage. The program’s lines are one yellow light in perspective, thick enough to read as a material, with a halo computed from the frame just drawn. The person can orbit that light with the pointer. The editor, the drawing menu, both sliders, and Play, Pause, and Reset stay on screen and keep their present jobs.

## What the first seconds are

The first paint is already an off-axis view of the plane the lines live on, so the square foreshortens before anything moves. One stroke of the open drawing is already complete at clock 0, bright on the dark ground. That is the abrupt onset the attention result supports: a new object, present, rather than a fade ([Yantis and Jonides, 1984](https://doi.org/10.1037/0096-1523.10.5.601)). Inside the first second the next stroke is being drawn, the pen head is on its moving end, and the newest part of the line is hotter than the ink behind it. Over the next few seconds the drawing builds and the clock holds, which is the start, build, and resolve Fong describes for a line that is the only strong color ([Art of the Title, *Rubicon*](https://www.artofthetitle.com/title/rubicon/)). At the hold, the extra heat is gone and the finished figure stays, because the clock already clamps and the effects are functions of that time.

The open drawing is still the first entry of `examples.all`, which is `fan` today. Its timing is the part that changes: the first path is complete at the start (`end` less than or equal to `start`, which `src/shape.gleam` already defines as instant), and the later paths follow on the same clock. The picture stays a fan. Saved libraries are not wiped. People who already have `animator-library` keep their open drawing. The stage, the camera, and the light apply to every drawing, including theirs.

There is no automatic dolly and no `autoRotate`. The amazement ranking leaves a moving camera off the list, and no source measured how long a tilt should last. Material’s 700–1000 ms band was retrieved only as an interface-token range, and using it here would be a borrowed number. Depth is in the first frame because the camera starts offset, not because it travels there.

## The 3D canvas

`#animation-canvas` stays the only canvas. `src/canvas.mjs` asks for WebGL2 before it ever calls `getContext("2d")`. The HTML rules make the second context type return null once the first has succeeded ([WHATWG](https://html.spec.whatwg.org/multipage/canvas.html#dom-canvas-getcontext)). The context options the notes specify are `antialias: true`, `depth: true`, `powerPreference: "default"`, `preserveDrawingBuffer: false`, and `failIfMajorPerformanceCaveat: false`. If WebGL2 is missing, the current 2D stroke loop remains.

Each revealed segment becomes two triangles on the plane `z = 0`. The centerline is the point’s `x` and `y`. Half the width is `thickness / 2` in the same 1000-unit world. Y is negated, or the camera’s up axis is chosen, so the picture still matches the y-down world the editor describes. Caps are resolved in the fragment shader, following Rougier’s expansion rather than `gl.lineWidth`, which guarantees only width 1 ([Rougier, 2013](https://jcgt.org/published/0002/02/08/paper.pdf); [glLineWidth](https://registry.khronos.org/OpenGL-Refpages/es3.0/html/glLineWidth.xhtml)). The frame is cleared and the prefix is redrawn from `penU` every frame, including when the rate is negative. Accumulation is out. The default WebGL drawing buffer will not hold a trail for us, and a trail that depended on it would not rewind.

The pointer map is the one `OrbitControls` documents, whether or not the library is imported: orbit on left mouse or one finger, dolly on the wheel or a two-finger spread, pan on right mouse, a modifier plus left mouse, the arrow keys, or a two-finger move ([OrbitControls](https://threejs.org/docs/pages/OrbitControls.html)). The up axis stays stable so the page does not roll. The view matrix lives beside the clock. A drag does not call `setDrawing`, `setSpeed`, or `resetClock`. Damping stays off in this draft. The notes say damping belongs to a pointer gesture, and they do not give a decay time. `autoRotate` stays off.

This draft builds that renderer in `canvas.mjs`, which already owns the loop. three.js r187, on this same canvas, is the sourced upgrade if the hand-written ribbons or the orbit misbehave: `Line2` with world-unit width, `OrbitControls`, and the existing clock inside the render loop rather than `THREE.Clock`. The measured package cost cited for three@0.187.0 is 190 kB minified and gzipped ([BundleCheck](https://bundlecheck.dev/package/three)). WebGPU is not the base renderer.

A `Shape` variant that carries a `z` the program writes is the later way off the plane. `Point` stays `x, y`. Existing `Line` stays the ribbon at `z = 0`. Adding the variant means `src/shape.gleam`, the `constructors` list, `src/drawing.gleam`, and `src/render.gleam` together, and it does not include the evaluator’s `eval` or `apply`. This draft does not add that variant. The interactive view does not need it.

On context loss, the frame prevents the default, rebuilds its resources when the context returns, and redraws at the current clock. The backing store stays the CSS size times `devicePixelRatio`, updated on resize, not every frame.

## The light

Five effects, all functions of the current segments and the current clock ([the VFX note](docs/research/immersive-3d/line-art-vfx.md)):

| Order | Effect | When it reads |
| --- | --- | --- |
| 1 | Camera-facing thick stroke of the revealed prefix | First frame |
| 2 | Soft edge a few pixels wider than the antialias, on those same triangles | First frame |
| 3 | Thresholded bloom: blur the current stroke image and add it back. Kawase’s repeated 4-tap, or a short mip sum. No previous frame mixed in | First frame, and it is the halo |
| 4 | A disc at the point the pen has reached. It is absorbed into the last cap when the clock clamps | Dot on the first frame, motion in the first second |
| 5 | Extra brightness on the part of a stroke drawn in the last few tenths, multiplied down to zero as the clock reaches the end | The next few seconds. The held frame is even |

Vignette, film grain, and chromatic aberration can change a still frame and are weaker than the ink and the halo. They are not in this draft. Depth of field, SSAO, screen-space reflections, god-ray sweeps, feedback trails, and a field of dust are out. The first needs surfaces or a history buffer. Dust would be a second picture. Particles from the nib, born and aged from the clock, are the first effect to consider after this stack, and only after the five are visible. Under `prefers-reduced-motion`, effects 1, 2, 3, and a steady pen head stay, because the reveal is the drawing and Pause already stops it. Effect 5’s traveling heat drops. Under `prefers-reduced-transparency`, the halos drop and the thick stroke stays.

The hue is yellow. Tate calls Eliasson’s hall a large yellow arc turned into a monochrome landscape ([Tate, 2003](https://www.tate.org.uk/press/press-releases/unilever-series-olafur-eliasson-weather-project)). Fong calls the *Rubicon* line a jolt of yellow and the only color. The canvas ground is dark, which is the window-scale reading of a light that has to be brighter than its field. The animation column around the canvas takes a static cast of that same yellow, so the page changes because of the drawing, and the editor stays an unpainted instrument, the way Eliasson leaves the scaffolding visible. No source prints a hex, a mix percentage, or a lamp wavelength for those works. This draft does not invent them. When the renderer exists, the yellow and the dark are chosen by looking, under two tests the research does state: the stroke is bright enough that a thresholded bloom has something to blur, and the control labels meet the 4.5:1 text floor already recorded in `docs/research/ui-ux.md`. Purple (`#c792ea`) stops being the accent. A second saturated hue would no longer make yellow the only strong color.

## The desk around the stage

The canvas column is the large region. The code column stays, with its existing hide button, and it is not covered by the yellow cast. `.control-panel` remains the sibling of `.canvas-area` and keeps the drawing select, both sliders, and Play, Pause, and Reset. That is the Figma minimize pattern the notes allow: the work is large, the tools stay operable. A full hide of those controls is not the resting state.

Labels stay words, in sentence case. The uppercase monospace on `.control-field` and the Georgia “Control Panel” title stop competing with the stage. The active transport state is shown by weight as well as by color. Focus rings stay. Pause still sets the canvas rate to 0 without moving the speed slider. Play still resumes at the slider’s speed. Reset is still the only control that sets the clock to 0. The shape slider still replaces the drawing and leaves both the clock and the camera where they are. The speed slider still does not replace the drawing.

Errors keep the last frame, because a failed edit already skips `set_drawing`. The message sits on the edge of the stage in ordinary language plus the diagnostic, and it does not take focus from the editor.

## What the build is allowed to touch

- `src/canvas.mjs`: WebGL2 first, ribbons, camera, pointer map, bloom passes, the existing clock.
- `src/app.gleam`: the stroke color constant, once a measured yellow exists. Slider bounds, `parse_rate`, and the test ids stay.
- `animator.css`: the dark stage, the static yellow cast on the animation column, quieter controls.
- `src/examples.gleam`: timing of the first drawing only, so one path is complete at clock 0. Names stay.
- `src/editor_ffi.mjs` only if the current dark theme fails contrast against a changed page. It is not a second design.

Untouched: `test/`, the fields of `Point`, `Line`, and `Path`, and the evaluation core of `src/evaluator.gleam`.

## Left out on purpose

An automatic camera move, `autoRotate`, WebGPU as the base, `gl.lineWidth` as thickness, `Path.start` used as depth, a history-buffer trail, a rushing grid, a starfield, a nebula, a HUD, glass panels, autoplay sound, and a loading portal. Each of those is either unmeasured, a second picture, or a break in pause and reverse.

## Gaps that are still open

These are not decided, because the notes do not contain the fact.

1. The sRGB yellow and the dark field. Choose them on the running canvas. The tests are brightness against the field, and 4.5:1 for the labels.
2. How strong the yellow cast on `.anim-col` should be. No mix ratio was published for the installation or the title sequence. Set it by looking, with the editor left neutral.
3. Frame cost of bloom plus a few thousand ribbons on an integrated GPU. Rougier’s 2013 figure is not that measurement. If a machine drops frames, the first thing to remove is the bloom pass, not the camera and not the clock.
4. Whether hand-written orbit is worth it, or the 190 kB three.js upgrade is the shorter path, once a first ribbon is on screen. The ranking says to start without the library.
5. Gradescope’s behavior tests are not in this repo. The local q9–q11 checks are presence checks and are worth 0 points here. Keeping the five selectors, and keeping play, pause, reverse, and Reset as they work now, is the contract the source actually shows.
