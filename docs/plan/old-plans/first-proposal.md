# First proposal: the plotting desk

This is the first draft of the visual plan. Nothing in the app has been changed. The research it follows is in `docs/research/`, and the synthesis is `docs/research/Animator visual experience.md`. The next step is to revise this draft. Implementation waits until the choices below are settled.

The memorable thing is the pen. Everything else on the page is the desk it draws on.

## What the first five seconds are

A browser with no saved library opens `fan` today. All thirty of its segments run from time 0 to time 30, and the shape slider is unused. At the first paint the square is empty. A moment later thirty lines start together. That fails the sequence the research supports: a figure already readable within about a tenth of a second, one motion onset inside the first second, a second relation by a few seconds, and a hold.

This draft changes which drawing opens, and how that drawing is timed. `string_art` becomes the first entry in `examples.all`, so a new library opens on it. `fan`, `square_spiral`, and `tree` stay in the menu. The name `string_art` stays. Its rule stays one rule: straight chords whose count the slider sets. Its timing changes so the looking has a shape.

| Moment | What is on the sheet |
| --- | --- |
| First paint, clock 0 | One long chord is already complete (`end` less than or equal to `start`). It is long enough to read as a single mark from across the page. The other chords have not started. |
| Inside the first second | The next chord starts. That is the only onset. |
| About 1 second | Further chords are underway, overlapping the one before them by a little, so the pen does not stop dead between segments. The curve those chords suggest is starting to be visible. |
| About 3 to 5 seconds | The figure resolves and the clock holds. The held frame is the curve, which was not legible in the first chord. Nothing pulses to keep it alive. |

The slider remains the count of chords, the job it already has (`8 + shape_slider / 10` at the bottom of the range). Dragging it replaces the geometry and leaves the clock and the speed where they are. At 0 the figure is the strict, sparse case. At 100 it is the same procedure with more chords. Neighbors on the slider stay neighbors.

`fan` is the wrong opener because its lines share a start time. It can stay in the library. If this draft’s timing for `string_art` feels too slow or too thin once it is on the canvas, the alternate opener is a retimed `fan`: one radius complete at clock 0, later radii staggered, and the slider finally controlling how many radii there are. That alternate is a stronger first silhouette and a weaker “second idea,” because a fan is easier to guess from the first ray.

Saved libraries are left alone. The app restores `animator-library` from localStorage, so people who already have a library will not suddenly see the new opener. Changing the storage key would discard their drawings. The sheet, the ink, and the type will still apply to every visit, because those live in CSS and in the stroke, not in the saved source.

## The desk

The animation column is one flat sheet, edge to edge, including the control row. The square canvas sits on that sheet with no card, no shadow, and no extra frame. The code column is the same sheet, capped at 400px and never wider, with a minimum of 320px so the editor can still be used. Hiding it stays an explicit button. The built-ins reference stays collapsed until it is opened.

The control row is one strip on the sheet, left aligned with the square, in two groups separated by a gap:

- Picture: the drawing menu, then the shape slider, with the integer visible.
- Time: the speed slider, with the signed number visible and with 0 and 1 marked, then Play, Pause, and Reset.

Play, Pause, and Reset stay separate buttons with those words. The active one is shown by weight, and the word remains, so state is not color alone. Reset remains the only control that returns the clock to 0. Pause still sets the canvas speed to 0 without moving the slider. Play still resumes at the slider’s speed.

Labels are sentence case, in the interface face: “Drawing”, “Shape”, “Speed”. The uppercase monospace treatment on `.control-field` and `.reference-group-title` goes away. The Georgia title and its letterspacing go away. If a title remains, it is the same face as the labels, only slightly larger, and it is not allowed to compete with the square.

The editor uses the same sheet and the same ink, in IBM Plex Mono. Keywords, strings, and comments are distinguished by weight and by lightness of that ink, not by the current purple (`#c792ea`). A black editor rectangle on this sheet would be a second picture, and the eyetracking result on web text says that picture would take the first look. Comments and other secondary editor text have to be checked at 4.5:1 against the sheet before the theme is locked. Focus rings stay: 2px, solid, at least 3:1 against the control. Slider thumbs, select borders, and button borders meet the same 3:1 boundary. Play, Pause, and Reset are at least 24px, and 44px if the row has the room.

Errors keep the behavior the code already has: a failed edit does not call `set_drawing`, so the last frame stays. The overlay becomes a short strip along the top edge of the square, in the interface face, with the diagnostic in the mono face under one plain sentence. It does not take keyboard focus from the editor. It does not cover the drawing.

There is no entrance animation. The sheet is simply there. People who have asked for reduced motion get the same still chrome, because there is no chrome motion to remove. The drawing keeps playing, and Pause remains.

## Tokens

| Role | Value | Where it goes |
| --- | --- | --- |
| Sheet | `#d7dde6` | `.app`, `.code-col`, `.code-editor`, `.canvas-area`, `.control-panel`, the canvas behind the strokes |
| Ink | `#1a2330` | Strokes (`path_color` in `src/app.gleam`), control text, editor text |
| Interface type | IBM Plex Sans | Labels, buttons, the drawing menu, error prose |
| Program type | IBM Plex Mono | CodeMirror, built-in signatures, the diagnostic |
| Stroke cap | `butt` | `ctx.lineCap` in `src/canvas.mjs` |
| Stroke join | `butt` | `ctx.lineJoin`, for the same reason: the segment is the segment |
| Time law | linear `u` | Leave `penU` as it is |

The ink on the sheet is the pair specified in the motion note, about 11.6:1 before anti-aliasing. Thin strokes look fainter than the ratio, which is why the margin is wide and why the pair should be looked at on the real canvas at thickness 2 and thickness 3 before it is treated as final. The font files should be stored with the project. A lab machine may not reach a font CDN. If the files fail to load, the fallback is a single sans and a single mono already on the machine, still in these two roles.

The current purple accent, the cream ink `#e8d8b0`, the near-black panels, and the round caps are the costume this draft replaces.

## What a later build would touch

These are the extension points the constraints note allows. This draft does not edit them yet.

- `animator.css`, for the sheet, the type, the column width, the control row, and the error strip.
- `src/editor_ffi.mjs`, for a light editor theme in the same ink.
- `src/app.gleam`, only to change `path_color` to `#1a2330`. The slider bounds, `parse_rate`, and the test ids stay.
- `src/canvas.mjs`, only to set butt caps and joins. The clock, `penU`, pause, reverse, and the hold stay.
- `src/examples.gleam`, to put `string_art` first and to retune its start and end times as in the table above. The other three drawings stay available under their names.

Untouched: `test/`, the fields of `Point`, `Line`, and `Path`, and the evaluation core of `src/evaluator.gleam`. No new `Shape` variant in this draft. One ink does not need a colored line. A depth variant can wait until a drawing asks for depth in the program, where the reader can see it.

## Left for a later draft

These were researched and they are real options. They are not in this draft, because each one spends the first second on something other than the pen, or makes the picture disagree with the program.

- WebGL, WebGPU, bloom, ambient occlusion, and a lighting model. The 2D canvas already strokes a few thousand segments, and a second context would replace the loop that pause and reverse depend on.
- A camera, fog, or thickness-by-depth applied to every path. Occlusion and perspective are strong layout cues. Applied in secret, they move coordinates the function returned. A later draft can add them as an explicit shape the program constructs.
- A global ease-in-out. Slow in and slow out is a real principle. Here it would override the times the program wrote. A student can already ease one segment by splitting it into collinear pieces. Reverse stays a rewind of the same linear law.
- A second ink, a taper, a dry-brush texture, an amber tip on the moving end, and particle dust. The moving segment is the accent. The data does not contain pressure.
- A glow or a wash sampled from the drawing onto the chrome. The immersion notes rank a still wash highly. A second field of color next to the pen is the thing this draft refuses, because the sheet’s job is to be quieter than the ink.
- Sound, fullscreen as the default, a portal, a starfield, a perspective floor, and a frame fade on load. Arrival is silent. Fullscreen can be a later, optional way to look, entered on purpose.

## Disagreements this draft resolves

The notes do not say one thing. These are the choices, so a later pass can reverse them on purpose.

**Already moving, or just starting.** Carmi and Itti’s dynamic scenes pull early saccades toward motion. Abrams and Christ find that motion which is already underway does not capture the way an onset does, and that the onset’s advantage is gone within about a second. This draft uses both: one chord is complete at the first paint, and the next chord starts inside the first second. The clock is already running at speed 1, which is what the product does today.

**Character timing, or machine timing.** Disney’s slow in and slow out transfers to a pen. Dehlinger’s machine pen holds a constant speed, and the stored path has one start and one end. This draft leaves `u` linear. The opening drawing gets its rhythm from staggered start times, not from a renderer curve.

**Reduced motion.** One reading of the attention research would skip the onset and show the held frame. The interface, immersion, and motion notes treat the drawing as the content, and they treat Pause as the control WCAG 2.2.2 already asks for. This draft does not jump the clock to the end when reduced motion is set. There is no chrome animation to disable.

**Depth in the first frame.** The 3D note ranks perspective and thickness-by-depth as the cheapest strong cues. This draft leaves them out of the default, because a hidden projection breaks the match between the program and the picture. The first-second impact is asked to come from the size of the mark, the emptiness around it, and the onset.

## Questions for the next pass

1. Is `string_art`, retimed, the opener you want, or is the retimed `fan` (one radius, then the rest) a clearer first second?
2. Should the code column be exactly the sheet color, or one step darker so the editor reads as a tool resting on the desk? Either way it stays light. A dark editor is the option this draft is rejecting.
3. Butt caps follow the segment the program wrote. On very short chords they can look harsh. If a look at thickness 2 on the real canvas is too sharp, round caps can return without reopening the rest of the draft.
4. The pair `#d7dde6` / `#1a2330` is a research judgment, not a photograph of this canvas. The first thing to do when we build is to look at it at the thicknesses the examples use, and to measure the editor’s secondary colors. If the sheet feels cold or the ink feels faint, we adjust the pair before any other idea comes back in.
