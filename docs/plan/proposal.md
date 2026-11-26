# Proposal: one pen, one onset

First draft, for iteration. Nothing in the app has been changed yet.

The research notes are in `docs/research/`. The synthesis is in `reports/Animator visual experience.md`. This document is the plan those notes support. Where a choice was contested, the choice is written here and the alternative is parked at the end.

## What the first second has to do

A person opening the app should see one large mark already on the sheet, then watch a single stroke answer it before a second has passed. The next few seconds should turn that answer into a second figure and stop. The stopped picture has to be worth looking at, because the clock holds there and will not replay until Reset.

That is the whole visual idea. The chrome stays quiet so the pen can be the thing people remember.

## Decisions

1. **Stay on the one 2D canvas.** Perspective, thickness-by-depth, and a new `Shape` for color or depth are real later options. They are not this pass. WebGL and WebGPU are out: one canvas can hold one context, the loop already uses the 2D context, and thick lines are a poor fit for the GPU line APIs.
2. **One ink, one sheet.** Every path is blue-black `#1a2330` on a flat cool sheet `#d7dde6`. The current cream `#e8d8b0` on `#0a0a14` is replaced. Caps are butt, so a short stroke is the segment the program wrote and not a pair of round disks.
3. **The clock is the show.** Playback still starts at speed 1, pause still sets the rate to 0 without moving the slider, negative speed still retraces, and only Reset returns the clock to 0. Edits and the shape slider keep replacing the drawing at the current time. There is no page-load fade, no ambient motion, no sound, and no second clock.
4. **A new opening drawing carries the first five seconds.** `plate` is added at the front of `examples.all`. `fan`, `square_spiral`, `string_art`, and `tree` stay as they are. `fan` cannot open the app: it ignores the shape slider, and every stroke shares one window out to time 30, so the first glance is a blank that fills in all at once.
5. **The code column stays.** It becomes the same ink, inverted, so the page is one material in two values. Hiding it remains an explicit button.

## Visual system

The boldness is spent on the sheet and the pen. Labels, buttons, and the editor are there to be used.

| Token | Hex | Role |
| --- | --- | --- |
| Sheet | `#d7dde6` | Animation column, canvas ground, control row |
| Ink | `#1a2330` | Every stroke, control text, code-column ground |
| Sheet text | `#d7dde6` | Text on the ink column |
| Hairline | `#1a2330` at about 20% | The single rule between the sheet and the control row, and between the columns |
| Pencil | `#8c2f2a` | Error border only |
| Focus | `#1a2330` | A 2px outline on keyboard focus |

No accent purple, no gradient, no shadow, no translucent panel. The active Play or Pause state is an inverted button: sheet ground, ink text, while it is the current state. The error uses the pencil border together with the diagnostic words. Color is never the only signal.

Type is the system sans already on the machine (`ui-sans-serif, "Segoe UI", sans-serif`). A downloaded face would repaint the control row during the opening second, and the drawing has to be complete on the first frame. Monospace stays inside the editor and the built-in signatures. Labels are sentence case: Drawing, Shape, Speed, Play, Pause, Reset. The Georgia title "Control Panel" goes away. It names a region the controls already name.

CodeMirror's theme lives in `src/editor_ffi.mjs`, not in `animator.css`. It changes with the ink column: ink ground, sheet-colored text, and a small set of syntax colors mixed from the sheet and the pencil. The cyan, purple, and green token rainbow goes away, because once the editor finishes loading it is the other picture on the page.

## Layout

The sheet is the large region. The editor is a working strip with a cap, so a wide monitor does not grow a second hero. The current cap is 42% and 720px. This plan caps the code column at 480px, keeps the 320px minimum, and gives every leftover pixel to the animation column. That number should be looked at on a 1280px window and a 1920px window before it is treated as final. No published creative-tool spec gives a ratio to copy.

```
+------------------+----------------------------------+
| ink column       | sheet                            |
| Code             |                                  |
| editor           |         square canvas            |
| built-ins        |         (the pen)                |
|                  |                                  |
|                  +----------------------------------+
|                  | Drawing   Shape                  |
|                  | Speed     Play  Pause  Reset     |
+------------------+----------------------------------+
```

Picture controls (Drawing, Shape) sit together. Time controls (Speed, Play, Pause, Reset) sit together. Both groups stay in the first viewport, in one row that wraps only when the window is narrow. Buttons stay word labels, at least 24px on the short side. Native `range` and `select` elements stay, with the test ids they already have.

The canvas element keeps `id="animation-canvas"` and `class="canvas"`. The editor keeps `id="code-editor"`. The sliders keep `data-test-id="shape-slider"` and `data-test-id="speed-slider"`. The menu keeps `data-test-id="drawing-select"`. The code column stays in the document when it is hidden.

## The first five seconds

Times are the drawing clock. At speed 1, ten units are one second. `plate` authors these windows. The renderer already reveals a path linearly from `start` to `end`, and a path with `end` less than or equal to `start` is fully drawn the moment the clock reaches `start`.

| Clock | Real time at speed 1 | What is on the sheet |
| --- | --- | --- |
| 0 | the first frame | One vertical bar, already complete. Thick, long, left of center. |
| 2 → 10 | 0.2s → 1.0s | One arm draws from that bar toward the right. This is the only onset. |
| 10 → 38 | 1.0s → 3.8s | A square spiral grows off the arm. Segments overlap, so the pen does not stop dead between them. |
| 38 and after | from about 3.8s | The bar and the finished spiral hold. No pulse, no loop. |

The bar is the announcement. The spiral is the second idea, and it is illegible in the opening glance. The hold is the relation between them.

The shape slider is one quantity: the length of the spiral's step.

- At 0 the spiral is a small square construction sitting on the arm.
- At 100 the same twelve segments reach across the sheet.
- Each integer changes that length by a small constant step, so 47 and 48 are neighbors.

The number of segments stays fixed, so the timeline does not jump when the slider moves. Exact coordinates are checked at 0, 50, and 100 on the real square before they are kept. The world is still 1000 units, origin in the center, y downward, and the program can only use the integer operations the language already has. A 90-degree turn is the rotation `square_spiral` already uses. This pass does not add trigonometry.

`plate` is expressible as ordinary `Path` values. It does not need a new `Shape`.

A browser that already has an `animator-library` entry will reopen the saved drawing, not `plate`. The first-run path is an empty library. Checking the opening means using a clean profile, or clearing that key, and then confirming a returning library still restores its own open drawing.

## What would change, once this plan is accepted

Presentation:

- `animator.css` — the tokens above, the column cap, sentence-case fields, the hairline, the inverted active button, focus outlines, and an error that sits in the top-left of the sheet. The error keeps the diagnostic text, uses an opaque sheet panel with a pencil border, and stays narrow enough that the bar and the spiral remain visible.
- `src/app.gleam` — `path_color` becomes `#1a2330`. The "Control Panel" title is removed. Class names on the two control groups can be added so CSS can group them. The required ids and test ids stay.
- `src/canvas.mjs` — fill the sheet before stroking, use butt caps, and keep the linear reveal. The frame stays a pure function of the paths and the clock, so reverse playback undraws by redrawing.
- `src/editor_ffi.mjs` — the ink theme described above.

The opening drawing:

- `src/examples.gleam` — `plate` inserted as the first pair in `all`. The other four sources stay.

Left untouched:

- `test/`
- The fields of `Point`, `Line`, and `Path`
- The evaluation functions in `src/evaluator.gleam` (`eval`, `apply`, `match_pattern`, `run`, and the rest of that core)
- `src/parser.gleam`
- Play, Pause, Reset, and `parse_rate`
- The rule that `SetCode` and `SetShape` do not call `reset_clock`

Reduced motion: decorative motion is not added, so there is nothing extra to strip. The drawing still autoplays at speed 1. Pause and the speed slider remain for everyone. A later choice could start paused when `prefers-reduced-motion: reduce` matches. That choice is not in this draft, because it would change the clock's start state.

## How we would know the pass worked

After implementation, on a clean library, at `http://localhost:8000`:

- The first painted frame already shows the vertical bar on the sheet. The square is not blank, and the page is not a purple IDE with a cream line.
- Before one second, the arm is visibly drawing. By about four seconds the spiral has stopped, and it stays stopped.
- Dragging Shape changes the spiral's size and does not replay from the beginning.
- Speed at −2 retraces the arm and the spiral. Pause holds the frame and leaves the speed slider where it was. Play resumes at that slider. Reset plays the bar, the arm, and the spiral from the start.
- A syntax error leaves the last good frame up, with the diagnostic in the corner.
- Hiding and showing the code column does not remount a broken editor, and the sheet fills the width.
- `gleam test -- q9`, `q10`, and `q11` still compile and pass. Those checks look for the canvas, the editor, the sliders, and the drawing menu.

## Parked on purpose

These were real recommendations in the notes. They lose to the clock, the single canvas, or the wish to have one idea in the first second.

| Idea | Why it waits |
| --- | --- |
| Night sheet, `#e4dfd4` on `#14181f` | A true plotter alternative. The cool sheet is the one that separates the drawing from a dark editor by value. |
| Perspective, depth fade, thickness by distance | Usable later as a render of the same paths. Using `start` as depth would dim the spiral, which is the second idea the hold is supposed to reveal. A real z needs a new `Shape`, registered in `constructors`, and accepted in `to_shape` and `render_path`. |
| A 300–400ms fade of the chrome | It spends the gist window on the frame instead of the bar. |
| Start paused under reduced motion | Compatible with the clock, and a fair revision. It is a product change, so it should be chosen on its own. |
| Sound, fullscreen-by-default, ambient light that travels | Fullscreen can be an explicit later control. Autoplay sound is blocked, and traveling light beside the editor is the motion that competes with reading. |
| Taper, glow, bloom, particle fields, a spinning camera | They add a mark the path data does not contain, or a clock that pause and reverse cannot own. |

## What to push on in the next pass

The draft is wrong if any of these feel wrong:

- The sheet is too quiet, and the night pair should open instead.
- The bar-and-spiral is too plain, and the opening figure should be a different rule that the integer language can still express.
- The code column should stay visually distinct from the ink, rather than the same color inverted.
- Reduced motion should start paused.
- Depth should be in the first pass, as a viewing transform of the student's paths, with the shape slider left as an argument to `draw`.
