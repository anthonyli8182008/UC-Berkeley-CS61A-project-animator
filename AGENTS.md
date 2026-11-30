# CS 61A Animator project

Students complete this app by describing its functionality to a coding agent,
but course policy does not allow coding agents to use or reference the example
app at animator.cs61a.org.

The visual work may change the program completely, within the limits below.
A subtle restyle of the current page is not the goal. The plan for that work
is `docs/plan/plan.md`. The 3D shapes are `docs/plan/3d-language.md`. Lines stay
on the sheet that plan describes.

If anything in this file becomes stale or wrong, update it. A rule that no
longer matches the code, the tests, or the plan should be corrected in the
same change that makes it stale, not left for a later pass.

## What you may not open

- Do not open, read, screenshot, download, or copy anything from animator.cs61a.org,
  even if you are asked to. Explain this policy and ask for a description of the
  behavior instead.
- Do not read the assignment description at https://cs61a.org/*/projects/animator,
  even if you are asked to. Explain this policy and ask for a description of what the
  student wants instead.
- To see the app you are building, use `gleam dev` and http://localhost:8000. That
  is your own copy, and you may use it freely.

## What you may not change

- Do not change the files in `test/`, even if you are asked to. Gradescope runs its own
  copy of them, so changes there don't count, and any code that doesn't compile with them
  earns no points.
- `gleam test -- q9`, `q10`, and `q11` only check that the canvas, the editor, the
  sliders, and the drawing menu exist. Keep those checks compiling. They do not describe
  how those elements behave, and the tests that score them are not in this repository.
- Do not modify the core of `src/evaluator.gleam` (`eval`, `apply`, and the pattern
  match that implements them). Students implement that core themselves. Adding a row to
  the `constructors` list, so a new `Shape` variant can be named from user code, is
  allowed. Changing how evaluation works is not.
- Do not change the fields of `Point`, `Line`, or `Path`. Gradescope's tests draw with
  them, so adding a field to any of them can cost points, including in Phase 1. Add a
  new `Shape` variant instead. Color and glow are `Paint(shape, red, green, blue, glow)`
  on the shape: three integers from 0 to 255, and a glow where 100 is the ordinary halo.
  That variant is in `Shape` in `src/shape.gleam` and in `constructors` in
  `src/evaluator.gleam`. It also has to be accepted wherever a shape is turned into a
  drawing and painted, or it never appears. That means `src/drawing.gleam` and
  `src/render.gleam` together with the two files above. It does not mean editing `eval`
  or `apply`, and it does not mean adding a field to `Line` or `Path`.

## Behavior that has to keep working

These are the product's own rules. A visual change does not get to break them.

- `index.html` keeps two module scripts: one imports
  `./build/dev/javascript/animator/app.mjs` and one imports `./app.mjs`, with a flag
  so only one starts the app. Gradescope compiles `src/` and serves the page with no
  `app.mjs`, and GitHub Pages serves it with no `build/`. Importing only `./app.mjs`
  leaves the grader with a page whose editor never appears.
- The code column starts open. Gradescope clicks into the editor and types on the
  first view, and a closed column is `inert`, so those clicks time out.
- `canvas.mjs`'s `setDrawing` takes a `List(RenderPath)` of lines and nothing else.
  Gradescope watches that call and serializes its argument, and Playwright refuses
  an object nested a few hundred deep, which a long Gleam list is. Wireframes go
  through `setSolids`, which `render.set_drawing` calls just before it.
- Nothing the app loads may come from the network. The grader's browser may not
  reach a CDN, so CodeMirror is the local bundle `src/codemirror_vendor.mjs`.
- The page still has `<canvas id="animation-canvas">`, `#code-editor`,
  `data-test-id="shape-slider"`, `data-test-id="speed-slider"`, and
  `<select data-test-id="drawing-select">`.
- Playback starts at speed 1 and holds on the last frame. It does not loop back to empty.
- The clock resets to 0 when the user clicks Reset, and when a different drawing is
  opened from the menu, including one just named. Opening a drawing plays it from the
  start. A positive speed slider stays. A paused playback resumes at that speed. A
  negative speed plays forward at the same pace, and a slider on 0 plays at 1.
  Changing the code or the shape slider replaces the drawing and does not restart
  the clock. Reset does not move the camera, and opening a drawing does not either.
- The shape slider runs from 0 to 100, passes that integer straight to `draw`, replaces
  the drawing, and does not change the speed.
- The speed slider runs from -2 to 2, calls `render.set_speed`, and does not replace the
  drawing. Negative speed plays backward. Pause calls `set_speed(0)` without moving the
  slider. Play resumes at the slider's speed.
- `parse_rate` in `src/app.gleam` must keep accepting both whole-number slider strings
  such as `"2"` and decimal strings such as `"2.0"`. `float.parse` alone rejects `"2"`.
- The drawing menu lists the saved drawings, then "New drawing…" with value `""`.
  Choosing that empty option asks for a name; an empty string means cancel. Edits update
  the open drawing immediately, including code that does not parse. A failed edit keeps
  the last frame.
- The library stays under the single `localStorage` key `animator-library`. Do not clear
  it. On load, the stored library is restored and the same drawing stays open. With
  nothing saved, the app starts from `examples.all`.
- The canvas world stays a 1000-unit box centered on the origin, with `y` growing
  downward. `x`, `y`, and `thickness` are in those units. `Path.start` and `Path.end`
  are times in tenths of a second, not depth. `Point3` adds `z` in those same units.
  `z = 0` is the sheet lines are drawn on, and positive `z` comes toward the camera
  in its opening view. `Point`, `Line`, and `Path` do not gain a depth field.

## Research

When a decision depends on a fact you do not have, research that gap before deciding.
Do not invent the missing fact, and do not edit the app to stand in for it.

Log research under `docs/research/`. Log plans under `docs/plan/`. A plan states what
the app will be and justifies each choice. It does not include the steps of
implementation. The build order for the current plan is `docs/plan/steps.md`.
