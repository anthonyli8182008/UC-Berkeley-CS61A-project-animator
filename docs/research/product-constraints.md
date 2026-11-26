# Animator visual redesign constraints

Local source only, read from `c:\Users\antho\Desktop\Class files\cs61a\proj\animator`. No assignment page and no copy of the hosted animator app were opened. Line numbers are from these files as read on 26 Nov 2026. This brief did not run the app or the tests.

## How is the page structured?

### Takeaway

`index.html` is a shell that mounts a Lustre app on `#app`. Every control is created in Gleam. The elements Gradescope’s local stand-ins look for are `#animation-canvas`, `#code-editor`, `data-test-id="shape-slider"`, `data-test-id="speed-slider"`, and a `<select data-test-id="drawing-select">`.

### Cited Findings

- The only HTML file found in the repo is `index.html` at the repository root. Its body is a `<div id="app"></div>` plus a module script that imports `main` from `./build/dev/javascript/animator/app.mjs` and calls it. The stylesheet link is `./animator.css`. The title is `Animator`. (`index.html` lines 1–16)
- `app.main` builds `lustre.application(init, update, view)` and starts it with `lustre.start(app, "#app", Nil)`. (`src/app.gleam` lines 457–460)
- `gleam dev` serves that root `index.html` directly. A publish path reads the same `index.html`, requires it to still import `./build/dev/javascript/animator/app.mjs`, writes `public/index.html` with that import rewritten to `./app.mjs`, and copies `animator.css` to `public/animator.css`. (`dev/animator_dev_ffi.mjs` lines 49–76)
- The view tree, with the class names and ids Gleam attaches:

```
div.app                         (or "app code-hidden" when code_open is False)
  div.code-col
    div.code-panel
      div.code-header
        span.code-title         text "draw code"
        button.icon-btn         title "Hide code", text "⟨"
      div.code-editor-wrap
        div#code-editor.code-editor
      details.reference
        summary.reference-summary   text "Built-ins"
        div.reference-body
          div.reference-group
            div.reference-group-title
            div.reference-rows
              div.reference-row
                code.reference-sig
                span.reference-desc
  div.anim-col
    div.canvas-area
      button.icon-btn.reveal-code   only when code is hidden; title "Show code", text "⟩"
      pre.draw-error                 only when model.output is non-empty
      canvas#animation-canvas.canvas
    div.control-panel
      span.control-title             text "Control Panel"
      label.control-field.drawing-field
        span                         text "Drawing"
        div                          keyed wrapper, no class
          select.drawing-select[data-test-id=drawing-select]
            option per saved drawing
            option value=""          text "New drawing…"
      label.control-field
        span                         text "Shape " plus the integer
        input[type=range][data-test-id=shape-slider]
      label.control-field
        span                         text "Speed " plus float.to_string(speed)
        input[type=range][data-test-id=speed-slider]
      div.control-actions
        button.icon-btn or button.icon-btn.is-active   "Play", "Pause", "Reset"
```

  (`src/app.gleam` lines 286–452; `src/editor.gleam` lines 31–144)

- Ids attached by the app: `animation-canvas` on the canvas (`src/app.gleam` lines 306–309) and `code-editor` on the editor mount (`src/editor.gleam` lines 49–53). The mount id `#app` is only in `index.html`.
- `data-test-id` values attached in `src/`: `shape-slider` and `speed-slider` on the two range inputs (`src/app.gleam` lines 396–417), and `drawing-select` on the `<select>` (`src/app.gleam` lines 442–446). A search of `src/**/*.gleam` for `data-test-id` found only those three.
- Play, Pause, and Reset are `<button type="button">` with titles `"Play from the current time"`, `"Pause the animation"`, and `"Restart the animation from the beginning"`. The visible labels are the words `Play`, `Pause`, and `Reset`. The active one gets class `icon-btn is-active`; Reset is passed `False` and so never gets `is-active`. They have no id and no `data-test-id`. (`src/app.gleam` lines 362–394)
- The code column stays in the DOM when hidden. `view` always renders `div.code-col`; CSS hides it with `.app.code-hidden .code-col { display: none; }`. (`src/app.gleam` lines 286–293; `animator.css` lines 29–31)
- The drawing `<select>` is wrapped in `keyed.element` keyed by `menu_key`, so cancelling the new-drawing prompt rebuilds the select. (`src/app.gleam` lines 420–428)
- Test files under `test/` (names only; nothing here was modified):
  - `test/animator_test.gleam`
  - `test/test_ids_test.gleam`
  - `test/evaluator_test.gleam`
  - `test/interpreter_questions.gleam`
  - `test/extension_test.gleam`
  - `test/extension_ffi.mjs`
  - `test/autograders.gleam`
  - `test/autograders_ffi.mjs`
  - `test/grader.gleam`
  - `test/grader_ffi.mjs`
- `test/animator_test.gleam` assigns the local q9–q11 checks. The file says problems 9 to 11 are scored on Gradescope by tests that are not distributed, and that the copies here only check that the elements exist and are worth no points locally. (`test/animator_test.gleam` lines 5–8 and 26–36)

| Question | Check name | Function | What the panic text says must be present when the app opens |
| --- | --- | --- | --- |
| q9 | `canvas_id_test` | `test_ids.canvas_id_test` | a `<canvas id="animation-canvas">` |
| q9 | `code_editor_id_test` | `test_ids.code_editor_id_test` | an element with id `code-editor` |
| q10 | `shape_slider_id_test` | `test_ids.shape_slider_id_test` | an element with `data-test-id="shape-slider"` on the slider that sets `shape_slider` |
| q10 | `speed_slider_id_test` | `test_ids.speed_slider_id_test` | an element with `data-test-id="speed-slider"` |
| q11 | `drawing_select_id_test` | `test_ids.drawing_select_id_test` | a `<select>` with `data-test-id="drawing-select"` |

  (`test/animator_test.gleam` lines 26–36; `test/test_ids_test.gleam` lines 27–65)

- Those tests render `app.init` / `app.update` / `app.view` through `lustre/dev/simulate` and do not run Effects. The file says they check nothing about how the elements behave. (`test/test_ids_test.gleam` lines 1–8 and 13–24)
- `test/evaluator_test.gleam` builds a Point as `VData("Point", [VInt(x), VInt(y)])` and expects `Point(10, 20)` to evaluate to that value. (`test/evaluator_test.gleam` lines 518–532)

### Inferences

- Rearranging wrappers around the canvas, the two sliders, and the drawing `<select>` is compatible with the local q9–q11 tests as long as those five selectors still match on the first view. The tests do not require the Play, Pause, or Reset buttons, the class names, or the control-panel text.
- The keyed `div` around the select has no class, so a CSS redesign cannot target that wrapper by class today.

### Gaps

- The tests that earn points for problems 9–11 are not in this repository. The comment says they run only on Gradescope (`test/animator_test.gleam` lines 5–8; `test/test_ids_test.gleam` lines 1–4). This brief cannot say what those remote tests click, type, or measure.
- The page was not opened in a browser, so focus order, default slider appearance, and the exact pixels of the first frame were not observed.

## How is a frame produced?

### Takeaway

A frame is not drawn by Lustre. Gleam parses and evaluates the `draw` function into `Path` values, converts each `Line` into a two-point `RenderPath`, and pushes that list through `render.set_drawing`. `canvas.mjs` keeps one `requestAnimationFrame` loop that advances a clock and strokes polylines.

### Cited Findings

- The canvas module’s own header says Gleam computes every path’s points when the code or `shape_slider` changes, pushes them with `setDrawing`, and a single `requestAnimationFrame` loop reveals a prefix of those points on a 2D context. It says values cross the Gleam/JS boundary as objects and lists, not JSON. (`src/canvas.mjs` lines 1–10)
- Entry from the editor: `editor.mount` calls `mountEditor`. The CodeMirror update listener sends the whole document string to the Gleam callback on every document change. (`src/editor.gleam` lines 14–24; `src/editor_ffi.mjs` lines 99–102 and 163–187)
- `app.init` loads the library, then batches `editor.mount(source, SetCode)` with an immediate `SetCode(source)`, so the open drawing is evaluated at startup. (`src/app.gleam` lines 96–116)
- `SetCode` writes the text into the open library drawing even when it does not parse, then calls `evaluated`. (`src/app.gleam` lines 172–179)
- `evaluated` calls `run_source(model.shape_slider, source)`. Success clears `model.output` and runs `render_paths`. Failure stores the message and returns `effect.none()`, and the comment says a failure keeps the previous drawing. (`src/app.gleam` lines 137–146)
- `run_source` calls `parser.parse_program(source, builtins.global_frame())`, then `drawing.try_draw(shape_slider, program)`, and maps an `EvalError` through `errors.error_message`. (`src/app.gleam` lines 119–128)
- `parser.parse_program` takes the source and a `GlobalFrame` and returns `Result(GlobalFrame, String)`. (`src/parser.gleam` lines 22–25)
- `drawing.try_draw` calls `evaluator.run("draw", [VInt(shape_slider)], global)`. The result must be a `VList`. If its length is greater than `limits.path_limit`, the error is `PathLimit`. Otherwise each item is `to_path`. A non-list is `BadDrawing("return value of draw is not a list")`. (`src/drawing.gleam` lines 16–31)
- `path_limit` is `100_000`. (`src/limits.gleam` lines 8–9)
- `to_path` accepts only `VData("Path", [shape, VInt(start), VInt(end), VInt(thickness)])` and converts the three ints with `int.to_float`. `to_shape` accepts only `VData("Line", [start, end])`. `to_point` accepts only `VData("Point", [VInt(x), VInt(y)])`. Any other shape tag becomes `BadDrawing("a Path's shape must be a recognized shape")`. (`src/drawing.gleam` lines 34–65)
- `render_paths` maps `render.render_path(path, path_color)` and calls `render.set_drawing`. `path_color` is the string `"#e8d8b0"`. (`src/app.gleam` lines 51 and 131–135)
- `render.render_path` matches `Line(a, b)` and builds `RenderPath(points: [a, b], thickness, color, start, end)`. (`src/render.gleam` lines 40–44)
- `RenderPath` fields are `points: List(Point)`, `thickness: Float`, `color: String`, `start: Float`, `end: Float`. The comment says `canvas.mjs` `setDrawing` consumes those fields and that the clock needs no shape knowledge. (`src/render.gleam` lines 5–16)
- Gleam bindings: `set_drawing` → `setDrawing`, `set_speed` → `setSpeed`, `reset_clock` → `resetClock`. (`src/render.gleam` lines 26–38)
- `setDrawing` flattens each path’s points into a `Float64Array` of `[x0, y0, ...]`, copies `thickness`, `color`, `start`, and `end`, replaces `drawing`, and if `running` is false sets it true and calls `requestAnimationFrame(frame)`. (`src/canvas.mjs` lines 31–53)
- `frame` computes `dt`, updates `clock`, calls `render()`, then schedules itself again. `render` looks up the canvas, sizes it, clears it, sets the world transform, and strokes each path. (`src/canvas.mjs` lines 78–90 and 123–147)
- User-facing error strings include `"bad drawing: "` plus the message, and `"too many paths in the drawing"`. (`src/errors.gleam` lines 54–58)
- The step ceiling for one evaluation is `STEP_LIMIT = 250000` in `src/limits_ffi.mjs` lines 4–7. The comment says that budget is sized so spending all of it still finishes in well under a tenth of a second.

### Inferences

- The function chain for a new picture is: `mountEditor` callback or the init `SetCode` → `app.update` → `app.evaluated` → `app.run_source` → `parser.parse_program` → `drawing.try_draw` → `evaluator.run` → `drawing.to_path` / `to_shape` / `to_point` → `app.render_paths` → `render.render_path` → `render.set_drawing` → `canvas.mjs` `setDrawing` → `frame` → `render` → `drawUpToU`.
- A failed edit does not clear the canvas, because `evaluated` does not call `set_drawing` on `Error`. The loop, once started, keeps stroking the previous `drawing`.

### Gaps

- `evaluator.run`’s body was not traced instruction by instruction. This brief identifies it as the call that evaluates `draw` (`src/evaluator.gleam` lines 299–308) and does not describe the evaluation core.
- No frame was timed. The “under a tenth of a second” remark is the comment on `STEP_LIMIT`, not a measurement of this redesign.

## What are the fields of Point, Line, Path, and Shape?

### Takeaway

`Point`, `Line`, and `Path` have the fields below, and those fields must not change. The only `Shape` variant is `Line`. A new shape name is registered by adding a row to `evaluator.constructors`; the drawing and render cases still have to accept it before it appears on the canvas.

### Cited Findings

- World-geometry comment: the canvas maps a 1000-wide box centred on the origin onto its full size, and `x`, `y`, and `thickness` are in those units. (`src/shape.gleam` lines 1–5)

```8:21:src/shape.gleam
pub type Point {
  Point(x: Float, y: Float)
}

pub type Shape {
  Line(start: Point, end: Point)
}

pub type Path {
  // start and end are the times (in tenths of a second) between which the path is
  // drawn: the reveal runs linearly from nothing at start to the complete shape at
  // end. A path with end <= start appears complete the moment it starts.
  Path(shape: Shape, start: Float, end: Float, thickness: Float)
}
```

- Constraint for the redesign: the fields of `Point`, `Line`, and `Path` must not change. The same four `Path` slots and the two `Point` slots are repeated in the interpreter and in the converter: `VData("Point", [VInt(x), VInt(y)])`, `VData("Line", [start, end])`, and `VData("Path", [shape, VInt(start), VInt(end), VInt(thickness)])`. (`src/drawing.gleam` lines 34–65; `src/evaluator.gleam` lines 30–34)
- The interpreter does not declare Gleam types for these records. It uses one table:

```25:34:src/evaluator.gleam
/// A record type has a constructor name and a list of field names.
pub type Constructor =
  #(String, List(String))

/// Rather than supporting new types, this interpreter uses a fixed set.
pub const constructors: List(Constructor) = [
  #("Point", ["x", "y"]),
  #("Line", ["start", "end"]),
  #("Path", ["shape", "start", "end", "thickness"]),
]
```

  That list is where a new `Shape` constructor would be registered: one `#(tag, field names)` row. The comment says the interpreter uses a fixed set rather than supporting new types.

- `builtins.constructors` maps every row of `evaluator.constructors` to a built-in of that arity whose body is `Ok(VData(tag, args))`. It does not special-case `Point`, `Line`, or `Path`. (`src/builtins.gleam` lines 61–69)
- Field reads use the same table. `get_field` looks up the tag in `constructors` and zips those names with the value list. (`src/evaluator.gleam` lines 208–216)
- The user language’s drawing operations, from `builtins` plus that table, are the constructors `Point`, `Line`, and `Path`, and the other built-ins `random`, `abs`, `==`, `!=`, `&&`, `||`, `+`, `-`, `*`, `/`, `%`, `<`, `>`, `<=`, `>=`, `list.map`, `list.filter`, `list.append`, `list.length`, and `list.flatten`. (`src/builtins.gleam` lines 34–58 and 93–170)
- The reference panel describes the same drawing operations and says a point’s `x` and `y` run from -500 to 500 with `y` growing downward, and that `Path` times are in 1/10 s. (`src/editor.gleam` lines 74–87)
- `render.render_path` has a single `Shape` case, `Line(a, b)`, and stores exactly those two points. (`src/render.gleam` lines 40–44)
- Parser and constructor calls: `order_record_args` looks up the callee name in `evaluator.constructors` and reorders labelled arguments to field order. The comment says this needs no change to the evaluator, and gives `Point(y: 1, x: 0)` as the example. (`src/parser.gleam` lines 366–378)
- Parser and patterns: `convert_pattern` accepts `True`, `False`, ints, `_`, variables, and list patterns. Every other pattern, including a constructor pattern, hits `fail("Pattern type not supported", ...)`. (`src/parser.gleam` lines 565–588)
- `match_pattern` in the evaluator matches bools, ints, wildcard, lists, and a variable. It has no `VData` arm. (`src/evaluator.gleam` lines 262–274)
- Float literals are rejected with `"Only whole numbers are allowed (this language has no decimals)"`. (`src/parser.gleam` lines 257–262)
- `is_record_field` treats a name as a record field if any constructor lists it. For a receiver named `list`, a field name that is also a record field is parsed as field access; otherwise `list.map` becomes the variable `"list.map"`. (`src/parser.gleam` lines 299–317)
- Current constructor field names are `x`, `y`, `start`, `end`, `shape`, and `thickness` (`src/evaluator.gleam` lines 31–33). The list built-in suffixes are `map`, `filter`, `append`, `length`, and `flatten` (`src/builtins.gleam` lines 95–148). None of the current field names are those suffixes.
- The four built-in examples (`fan`, `square_spiral`, `string_art`, `tree`) construct only `Point`, `Line`, and `Path`. (`src/examples.gleam` lines 4–95)

### Inferences

- A new shape that is only a new constructor call, such as `Circle(...)` inside `Path(...)`, does not need a parser change if its name and field names are added to `evaluator.constructors`. Labelled arguments and `.field` reads follow that table.
- The same shape still will not draw until `shape.Shape`, `drawing.to_shape`, and `render.render_path` accept it. `to_shape` is the runtime gate; its current fallback is the “recognized shape” error. `render_path` cases on `Shape`, so Gleam’s exhaustiveness check will force that case to be updated once the variant exists.
- A user `case` that matches `Line(...)` or a new constructor is outside the language today, on both the parser side and `match_pattern`. Supporting that would mean editing the evaluation core. Field access (`p.x`, `line.start`) is the mechanism the current language has.
- A new field named `map`, `filter`, `append`, `length`, or `flatten` would make `list.map` (and the matching list call) parse as field access, because `is_record_field` would return true. That collision does not exist with the current six field names.

### Gaps

- This file does not restate how `eval` or `apply` reduce a call. The constructor row and `VData(tag, args)` are the registration mechanism that was identified.
- No comment in `src/shape.gleam` names a future variant besides `Line`. “Every Shape variant” today means that one variant only.

## How do time, speed, pause, play, reset, and the shape slider work?

### Takeaway

The drawing clock lives only in `canvas.mjs`. It starts at 0, advances by frame delta times speed times 10, and is clamped to `[0, endClock]`. The only app message that sets it back to 0 is `Reset`. Pause writes speed 0 to the canvas and leaves the speed slider where it is. Negative slider values play backward until time hits 0.

### Cited Findings

- Shape slider constants: `shape_min = 0`, `shape_max = 100`. The comment says the number sent to `draw` is the slider value itself. (`src/app.gleam` lines 37–41)
- Speed constants: `speed_min = -2.0`, `speed_max = 2.0`, `normal_speed = 1.0`. The comment says the left endpoint plays backward and the right endpoint is faster than normal. (`src/app.gleam` lines 43–49)
- Model fields that matter: `shape_slider` starts at `shape_min`; `speed` starts at `normal_speed`; `paused` starts `False`. The comment on `speed` says pausing does not move the slider and only passes 0 to the renderer until play or another speed change. (`src/app.gleam` lines 69–74 and 100–106)
- The shape slider is `<input type="range">` with `min` 0, `max` 100, `step` `"1"`, both `on_input` and `on_change` mapped to `SetShape`. Its label is `"Shape "` concatenated with `int.to_string(model.shape_slider)`. (`src/app.gleam` lines 344–351 and 396–417)
- The speed slider uses `min`/`max` from the constants, `step` `"0.1"`, and `SetSpeed`. Its label is `"Speed "` concatenated with `float.to_string(model.speed)`, and the input’s value attribute is that same string. (`src/app.gleam` lines 353–360)
- `gleam/float.to_string` is implemented as JavaScript `term.toString()`. (`build/packages/gleam_stdlib/src/gleam_stdlib.mjs` lines 49–51)
- `SetShape` parses an int, stores it, and calls `evaluated`. The comment says a new shape replaces the drawing and does not touch the speed. The case does not call `reset_clock` or `set_speed`. (`src/app.gleam` lines 182–189)
- `SetSpeed` parses with `parse_rate` (float, or an integer string such as `"2"` / `"-2"`), stores the rate, sets `paused` to `rate == 0.0`, and calls `render.set_speed(rate)`. The comment says speed changes the clock rate only. (`src/app.gleam` lines 153–163 and 192–199)
- Play, pause, and reset:

```238:255:src/app.gleam
    Play -> {
      let rate = case model.speed == 0.0 {
        True -> normal_speed
        False -> model.speed
      }
      #(
        Model(..model, speed: rate, paused: False),
        effect.from(fn(_) { render.set_speed(rate) }),
      )
    }

    Pause -> #(
      Model(..model, paused: True),
      effect.from(fn(_) { render.set_speed(0.0) }),
    )

    Reset -> #(model, effect.from(fn(_) { render.reset_clock() }))
```

- `SetCode`’s comment says the clock is left alone, so the drawing restarts only from the reset button. (`src/app.gleam` lines 172–174)
- `open_drawing` and `CreateDrawing` also call `evaluated` and `editor.mount` and do not call `reset_clock`. (`src/app.gleam` lines 213–235 and 258–277)
- Searching `src/app.gleam` for `reset_clock` finds the call in the `Reset` arm only.
- Renderer comments on the same contract:

```21:37:src/render.gleam
/// Replace the drawing being animated in the page's
/// `<canvas id="animation-canvas">` element. ... This keeps the
/// current time, so a drawing that replaces a finished one appears complete. To
/// animate it from the start, also call reset_clock.
...
/// Set the animation's speed, as a multiple of its normal speed: 1.0 is normal and
/// is where it starts, 0.0 pauses, and a negative rate plays it backward.
/// Time stops at the start of the drawing and when its last path finishes, so
/// playing a finished drawing again takes a call to reset_clock.
```

- Canvas state: `rate = 1`, `clock = 0`, `running = false`. The comment says `rate` is a multiple of normal speed and negative plays backward, and `clock` is in tenths of a second in `[0, endClock]`. `TENTHS_PER_SECOND = 10`. (`src/canvas.mjs` lines 16–26)
- `setDrawing` keeps the current clock. Its comment says dragging the shape slider on an already-finished drawing shows the new shape complete rather than restarting, and that `endClock` is the moment the last path finishes, past which the frame loop holds time still. (`src/canvas.mjs` lines 44–48)
- `drawingEndClock` uses `Infinity` for an empty path list. For each path the finish is `Math.max(p.start, p.end)`, and `endClock` is the max of those finishes. The comment says an empty drawing has nothing to finish, so time runs on unbounded. (`src/canvas.mjs` lines 56–67)
- `setSpeed` assigns `rate = r` with no clamp. `resetClock` sets `clock = 0` and does not change `rate`. (`src/canvas.mjs` lines 69–76)
- The clock step:

```78:90:src/canvas.mjs
function frame(ts) {
  // Cap dt so a backgrounded/paused tab can't jump the clock far ahead.
  const dt = Math.min((ts - lastTs) / 1000, 0.1);
  lastTs = ts;
  // The clock runs forward, each path drawing in over its window and then
  // staying; there is no loop back to an empty canvas. It is bounded at both
  // ends: reverse rewinds only as far as the start (0), and forward stops the
  // instant the last path has fully drawn (endClock), so time never runs on past
  // a finished drawing.
  clock += dt * rate * TENTHS_PER_SECOND;
  clock = clamp(clock, 0, drawing.endClock);
  render();
  requestAnimationFrame(frame);
}
```

- `running` is set true when the loop starts and is never set false anywhere in `src/canvas.mjs`. Pause is a rate of 0, not a stopped loop.
- Reveal math: `penU` returns 0 before `start`, 1 at or after `end`, and a linear fraction between them. If `end - start <= 0`, it returns 1 once `clock >= start`, else 0. The comment matches `Path`’s comment: a non-positive duration appears complete the moment it starts. (`src/canvas.mjs` lines 150–158; `src/shape.gleam` lines 17–19)
- A path is stroked only when `clock >= p.start`. The comment says `u` is also 0 at the instant a path starts, and the start check exists so a just-begun path is drawn at rest at `u = 0` instead of staying hidden. (`src/canvas.mjs` lines 140–146)
- At `u = 0`, `drawUpToU` does `moveTo` the first point, the segment loop does not run, and the partial-segment `lineTo` is skipped because `frac` is 0. (`src/canvas.mjs` lines 167–184)
- Switching drawings does not reset the clock. Choosing `""` from the select prompts with `window.prompt("Name for the new drawing:")`. An empty or cancelled name bumps `menu_key` and does not change the drawing. (`src/data_ffi.mjs` lines 24–28; `src/app.gleam` lines 202–216)

### Inferences

- At rate 1, `clock` increases by about 10 per real second, because `dt` is in seconds and it is multiplied by `TENTHS_PER_SECOND` (10). A path with `start` 0 and `end` 10 therefore finishes in about one second at normal speed, unless a frame’s `dt` is capped at 0.1 s.
- `Pause` leaves `model.speed` unchanged, so the slider and its label keep showing the old speed while the canvas rate is 0. `Play` sends `model.speed` unless that value is 0, in which case it stores and sends `1.0`. `Play` does not set `clock` to 0. The button title “Play from the current time” matches that.
- `Reset` is the only message that restarts the clock. After a reset, the rate is whatever it already was. A paused reset leaves the rate at 0 and the clock at 0, so time stays at the start until a later `set_speed`. A negative rate after reset stays at 0 because of the clamp. A positive rate plays forward from empty.
- Replacing the path list does not assign `clock`. On the next frame, `clamp(clock, 0, drawing.endClock)` can move the clock down if the new `endClock` is smaller. That is the “already finished, so the new shape looks complete” case in the `setDrawing` comment. If the new drawing is longer, the clock stays in the middle and the new paths are revealed at that time. That is not a restart at 0.
- JavaScript `toString` of the number 1 is `"1"`, and of -2 is `"-2"`. The initial speed label is therefore expected to be `Speed 1`, and the slider’s min/max attributes `"-2"` and `"2"`. The page was not rendered to confirm the text.
- `drawUpToU` at `u = 0` submits a path with no `lineTo`. This repo does not say whether that stroke is visible.

### Gaps

- The phrase “hold last frame” does not appear in the source. The related behavior is the clamp to `endClock` plus a loop that keeps redrawing. For an empty path list, `endClock` is `Infinity`, so the clock is not held.
- Nothing in `setSpeed` documents a speed outside the slider’s -2..2 range. The slider’s `min` and `max` are the only limits found.

## What does the canvas draw?

### Takeaway

Each frame clears the bitmap, maps a 1000-unit box centered on the origin onto the canvas with y downward, and strokes each visible polyline in `#e8d8b0` with round caps and joins. Line width is the path’s `thickness` in that same unit system. The backing store is CSS size times `devicePixelRatio`. A finished non-empty drawing stays on screen because time stops at `endClock` while the loop keeps redrawing it.

### Cited Findings

- `findCanvas` uses `document.getElementById("animation-canvas")` and `canvas.getContext("2d")`. If the element is missing for 600 frames it logs ``The page has no <canvas id="animation-canvas"> element to draw on.`` (`src/canvas.mjs` lines 24–26 and 107–120)
- `ensureSize` reads `window.devicePixelRatio || 1`, sets the bitmap width and height to `Math.round(clientWidth * dpr)` and `Math.round(clientHeight * dpr)`, and only writes them when both are greater than 0 and different from the current bitmap size. (`src/canvas.mjs` lines 93–102)
- `render` resets the transform, `clearRect`s the whole bitmap, then:

```130:147:src/canvas.mjs
  // Draw functions work in a 0..1000 world centred on the origin: scale it to
  // fill the canvas and translate (0, 0) to the middle, so positive coordinates
  // run toward the bottom-right corner.
  ctx.setTransform(w / 1000, 0, 0, h / 1000, w / 2, h / 2);
  ctx.lineCap = "round";
  ctx.lineJoin = "round";
  for (const p of drawing.paths) {
    const u = penU(p);
    if (clock >= p.start) {
      drawUpToU(p, u);
    }
  }
```

- `drawUpToU` skips polylines with fewer than 2 points. It strokes a prefix of the segments and interpolates the last partial segment. Then `ctx.lineWidth = p.thickness` and `ctx.strokeStyle = p.color`, then `stroke()`. (`src/canvas.mjs` lines 165–187)
- Every `RenderPath` is given the same color, `path_color` = `"#e8d8b0"`. (`src/app.gleam` lines 51 and 131–134)
- A `Line` becomes exactly two points, so it is one segment, revealed by interpolating the end point. (`src/render.gleam` lines 40–44; `src/canvas.mjs` lines 167–184)
- The full `src/canvas.mjs` file never assigns `fillStyle`, never calls `fill` or `fillRect`, never sets `globalAlpha`, line dash, shadow, font, or a path filter, and never calls `getContext` with any string other than `"2d"`.
- A search of `src` for `WebGL` / `webgl` found no matches. The only `getContext` in `src` is the `"2d"` call above.
- CSS does not paint the canvas bitmap. `.canvas` sets only width and height. `.canvas-area` and `.anim-col` set `background: #0a0a14`. (`animator.css` lines 140–147 and 193–198)
- `.canvas` is sized with `width: min(100cqw, 100cqh)` and the same for height. `.canvas-area` sets `container-type: size`, which is what makes `cqw` / `cqh` refer to that area. The comment says the class exists so drawings are not stretched. (`animator.css` lines 149–160 and 193–198)
- After the last path finishes, `frame` holds `clock` at `endClock` and still calls `render`, which `clearRect`s and strokes again. The comment says there is no loop back to an empty canvas. (`src/canvas.mjs` lines 82–90)
- Paths that have reached `u = 1` stay fully stroked on later frames because `penU` clamps at 1 and the draw condition is `clock >= start`, not “still inside the window”. (`src/canvas.mjs` lines 144–158)

### Inferences

- With the transform arguments `(w/1000, 0, 0, h/1000, w/2, h/2)` and the comment that the origin is the middle, a point at `(500, 0)` lands on the right edge and `(0, 500)` lands on the bottom edge when the bitmap is square. The editor’s “-500 to 500” text matches that square box (`src/editor.gleam` lines 78–81). The renderer does not clamp coordinates to that range; points outside it are still transformed and may fall outside the bitmap.
- `clearRect` leaves the bitmap transparent, and `.canvas` has no background of its own, so the color behind the strokes is the CSS background of `.canvas-area` (`#0a0a14`), including the area around the centered square. That compositing was not checked in a browser.
- `lineWidth` is set after `setTransform`, so `thickness` is in world units, as `src/shape.gleam` lines 3–5 state. A thickness of 3 is 3/1000 of the bitmap width. Device pixel ratio changes the bitmap size, and the transform uses that bitmap size, so the stroke tracks the CSS square rather than a fixed pixel width.
- “Hold last frame” for a non-empty drawing means: time stops at `endClock`, and every later frame redraws the completed polylines. The loop does not stop, and the bitmap is not left untouched.

### Gaps

- Whether a `u = 0` stroke (moveTo only, round cap) shows a dot was not determined from this repo.
- `getContext("2d")` is not null-checked. What a browser does if that returns null is not specified here.
- No screenshot was taken, so the perceived background is the CSS plus `clearRect` behavior, not an observed pixel.

## What does CSS control, and which classes does Gleam attach?

### Takeaway

`animator.css` is the page stylesheet. Gleam only attaches the class names listed below. The code editor’s colors are a second theme inside `editor_ffi.mjs`, not in the CSS file.

### Cited Findings

- The CSS file opens with: “All styling for the Animator app. Its code only attaches class names.” (`animator.css` line 1)
- Rules that exist, and what they set:
  - `*`, `html`, `body`: margin and padding reset, `box-sizing`, full width and height, `overflow: hidden`. (`animator.css` lines 3–4)
  - `.app`: horizontal flex, `100vw` by `100vh`, background `#1a1a2e`, text `#d4c5a0`, `system-ui` at 14px. (`animator.css` lines 7–16)
  - `.code-col`: width 42%, min 320px, max 720px, background `#0f0f1e`, right border `#3a3a5e`. (lines 19–27)
  - `.app.code-hidden .code-col`: `display: none`. (lines 29–31)
  - `.icon-btn` and `:hover`: inline flex, background `#2a2a4a`, border `#4a4a8a`, radius 4px, padding `5px 8px`. The comment calls this the collapse toggle and the playback controls. (lines 33–48)
  - `.code-panel`, `.code-header`, `.code-title`: column layout and a Georgia title. (lines 52–73)
  - `.code-editor-wrap`, `.code-editor`, `.code-editor .cm-editor`: the editor fills the pane; `.cm-editor` is forced to 100% width and height. (lines 76–90)
  - `.reference`, `.reference-summary`, `.reference-body`, `.reference-group`, `.reference-group-title`, `.reference-row`, `.reference-sig`, `.reference-desc`: the built-ins disclosure. (lines 93–135)
  - `.anim-col`, `.canvas-area`: column, canvas area centered, background `#0a0a14`, `container-type: size`. (lines 139–160)
  - `.draw-error`: absolute overlay, top/left/right 12px, max-height 38%, monospace, pink on a dark red panel. `.app.code-hidden .draw-error` moves `left` to 52px. (lines 163–183)
  - `.reveal-code`: absolute, top 12px, left 12px, `z-index: 10`. (lines 186–191)
  - `.canvas`: square `min(100cqw, 100cqh)`. (lines 193–198)
  - `.control-panel`, `.control-title`, `.control-field`, range inputs (`width: 148px`, `accent-color: #c792ea`), `.drawing-field`, `.drawing-select`, `.control-actions`, `.icon-btn.is-active`. (lines 202–264)
- There is no `.reference-rows` rule. Gleam still attaches that class (`src/editor.gleam` lines 131–132).
- Class names Gleam attaches, from `src/app.gleam` and `src/editor.gleam` only:
  - `app`, `code-hidden`, `code-col`, `anim-col`, `canvas-area`, `canvas`, `draw-error`, `reveal-code`, `control-panel`, `control-title`, `control-field`, `drawing-field`, `drawing-select`, `control-actions`, `icon-btn`, `is-active`
  - `code-panel`, `code-header`, `code-title`, `code-editor-wrap`, `code-editor`, `reference`, `reference-summary`, `reference-body`, `reference-group`, `reference-group-title`, `reference-rows`, `reference-row`, `reference-sig`, `reference-desc`
- No `style=` attributes were found on the Gleam view elements read in `src/app.gleam` and `src/editor.gleam`.
- CodeMirror’s theme is set in JavaScript, not CSS. `EditorView.theme` sets editor background `#0d0d1a`, foreground `#d4c5a0`, monospace 13px, gutter color `#3a3a5e`, active line `#16162c`, matching-bracket background `#2a4a3a`, and focused outline `#6a6aaa`, with `dark: true`. Highlight colors include keyword `#c792ea`, comment `#6a7a6a`, string `#c3e88d`, number `#f78c6c`, atom `#82aaff`, type name `#ffcb6b`, operator `#89ddff`. (`src/editor_ffi.mjs` lines 63–96)
- CodeMirror is loaded from `https://esm.sh/` the first time the editor mounts. The file’s comment says the pane is blank until that load finishes and that the editor needs the network. (`src/editor_ffi.mjs` lines 12–13 and 51–60)

### Inferences

- Restyling the page is possible by editing `animator.css` alone, because the Gleam view does not inline colors. Restyling token colors inside the editor means editing the theme object in `src/editor_ffi.mjs`.
- `.icon-btn` is shared by the code toggle and Play/Pause/Reset, so a change to that class hits both.

### Gaps

- CodeMirror also adds its own `cm-*` classes beyond `.cm-editor`. This brief lists only the selectors the theme and `animator.css` mention, not every class CodeMirror inserts at runtime.
- The CSS file was not applied in a browser for this note, so overflow, the 320px code column on a narrow window, and the error overlay’s 52px offset were not visually checked.

## Where can a visual redesign extend the app, and what must it leave alone?

### Takeaway

Color, layout, canvas stroke style, examples, and new `Shape` variants are extension points. `test/`, the fields of `Point`, `Line`, and `Path`, the evaluator’s evaluation functions, and the five test selectors are not.

### Cited Findings

- Safe surface the CSS file already claims: styling lives in `animator.css`, and the Gleam code attaches class names (`animator.css` line 1). Both the dev server and `publish()` use that file (`dev/animator_dev_ffi.mjs` lines 49–76).
- Safe canvas surface: stroke appearance is local to `render` and `drawUpToU` in `src/canvas.mjs` (caps, joins, `strokeStyle`, `lineWidth`, and the clear/transform). Per-path `color` and `thickness` already exist on `RenderPath` (`src/render.gleam` lines 9–16). Today every path is passed `path_color` (`src/app.gleam` lines 51 and 131–134).
- Safe shape surface, outside the evaluation functions: add a `Shape` variant in `src/shape.gleam`, a row in `evaluator.constructors` (`src/evaluator.gleam` lines 29–34), a `VData` arm in `drawing.to_shape` (`src/drawing.gleam` lines 49–57), and a case in `render.render_path` (`src/render.gleam` lines 40–44). Built-in constructors and labelled calls pick up the new row without a per-type parser change (`src/builtins.gleam` lines 61–69; `src/parser.gleam` lines 366–378).
- Examples are the list `examples.all`: `fan`, `square_spiral`, `string_art`, and `tree`. A browser with nothing saved starts from that list, in that order, via `examples_library`. (`src/examples.gleam` lines 4–6; `src/data.gleam` lines 42–52)
- The open drawing and the whole library persist under `localStorage` key `"animator-library"`. (`src/data.gleam` lines 32 and 57–75)
- HTML around the controls is the Lustre view in `view_anim` and `view_controls`, plus the `#app` shell. The local tests require the canvas id, the editor id, the two slider test ids, and the select test id to be present on first view (`test/test_ids_test.gleam` lines 29–65). They do not require a particular parent structure.
- Unsafe: `AGENTS.md` says not to change files in `test/`, because Gradescope runs its own copy, and that the core of `evaluator.gleam` is for students to implement without a coding agent. (`AGENTS.md` lines 18–22)
- The evaluation core, which a redesign should not edit, is the expression evaluator: `eval` (line 102), `eval_list` (line 152), `apply` (line 174), `lookup` (line 227), `match_pattern` (line 262), `match_list` (line 279), and `run` (line 300). Those functions contain the `YOUR CODE HERE` markers at lines 110, 126, 132, 159, 163, 185, 230, 270, 286, and 288. (`src/evaluator.gleam`)
- The constructors table at lines 30–34 is data those functions read (`get_field` at lines 208–216). Adding a row is the registration point identified above. It is not one of the `YOUR CODE HERE` arms.
- Unsafe field changes: `Point`, `Line`, and `Path` field lists are also what `drawing.to_point`, `to_shape`, and `to_path` pattern-match (`src/drawing.gleam` lines 34–65) and what `test/evaluator_test.gleam` expects for `Point` (lines 518–532).
- Removing or renaming `animation-canvas`, `code-editor`, `shape-slider`, `speed-slider`, or `drawing-select` fails the local q9–q11 tests (`test/test_ids_test.gleam` lines 29–65). The canvas loop also finds the canvas only by `animation-canvas` (`src/canvas.mjs` lines 107–113). CodeMirror mounts only into `code-editor` (`src/editor_ffi.mjs` lines 156 and 177–181).

### Inferences

- A visual redesign can change colors, type, panel layout, the stroke, and the built-in example sources, and it can add a shape, without editing `test/` or the evaluator’s `eval` / `apply` / pattern matching.
- Putting a new shape into the language and onto the canvas is one feature with four sites (`shape.gleam`, `evaluator.constructors`, `drawing.to_shape`, `render.render_path`). Doing only the constructors row makes the name callable and still produces “a Path's shape must be a recognized shape” when that value is drawn.
- Constructor-pattern syntax is not a safe visual extension. It requires `convert_pattern` and `match_pattern`, and `match_pattern` is in the evaluation core.

### Gaps

- Gradescope’s unpublished q9–q11 tests may require behavior of the sliders and the select that the local tests do not. Keeping the controls working as implemented is the only contract this repo fully shows.
- Whether students are expected to add shapes by editing `evaluator.constructors` themselves is a course question. This repo shows the table and the comment that the set is fixed; it does not say who should edit it.

## What technical limits apply to a one-second visual?

### Takeaway

The picture is one square 2D canvas, y down, origin in the middle, and a list of stroked polylines. Playback already runs at negative speed and must keep doing so. A one-second piece is a `draw` result whose path `end` times sit near 10 tenths, after which the finished strokes stay up.

### Cited Findings

- One canvas, one 2D context, found by a fixed id. (`src/app.gleam` lines 306–309; `src/canvas.mjs` lines 107–118)
- The CSS square is `.canvas` using `min(100cqw, 100cqh)` inside a `container-type: size` area. The comment says this is so drawings are not stretched. The transform scales x by `w/1000` and y by `h/1000` separately, so a non-square bitmap would stretch. (`animator.css` lines 149–160 and 193–198; `src/canvas.mjs` lines 130–133)
- Positive x and y run toward the bottom-right. There is no negative y scale in `setTransform`. (`src/canvas.mjs` lines 130–133)
- The picture is a list of polylines. `Line` contributes two points. The user language has no other shape, no fill, and no color argument on `Path`. (`src/shape.gleam` lines 12–21; `src/render.gleam` lines 40–44; `src/builtins.gleam` lines 34–69)
- There is no WebGL context in `src`. The draw loop is `clearRect` plus `stroke` of precomputed points, which the file header describes as the way many paths can animate at high frame rates. (`src/canvas.mjs` lines 1–8 and 123–187)
- A finished drawing may contain at most 100_000 paths (`src/limits.gleam` line 9; `src/drawing.gleam` lines 22–27). The drawing comment says the renderer redraws every path each frame (`src/drawing.gleam` lines 22–24).
- One evaluation may spend at most 250_000 steps (`src/limits_ffi.mjs` lines 4–7).
- User source cannot contain decimals (`src/parser.gleam` lines 257–262). Times, coordinates, and thickness arrive as ints and become floats in `to_path` / `to_point` (`src/drawing.gleam` lines 36–64).
- Speed may be negative. The slider goes from -2 to 2 (`src/app.gleam` lines 43–47 and 353–360). `frame` adds `dt * rate * 10` and clamps to `[0, endClock]` (`src/canvas.mjs` lines 87–88). `set_speed`’s comment says a negative rate plays backward (`src/render.gleam` lines 29–32).
- The clock does not loop. Forward playback holds at `endClock`. Reverse playback holds at 0. (`src/canvas.mjs` lines 82–88)
- At rate 1 the multiplier is 10 tenths per second (`TENTHS_PER_SECOND` and the `clock +=` line, `src/canvas.mjs` lines 23 and 87). `Path` documents `start` and `end` as tenths of a second (`src/shape.gleam` lines 17–19).
- Current examples are longer than that unit. `fan` uses `Path(..., 0, 30, 3)` (`src/examples.gleam` line 13). `square_spiral` uses `Path(Line(p, q), i * 3, i * 3 + 3, 3)` (line 33). `string_art` uses `t` to `t + 8` (line 64). `tree` uses `level * 4` to `level * 4 + 4` (line 85).
- Changing source or the shape slider does not reset the clock (`src/app.gleam` lines 172–189; `src/canvas.mjs` lines 44–48). A one-second drawing that is edited while the clock is already past its new `endClock` will appear complete on the next clamp, rather than play from empty, until `Reset`.
- The dt cap is 0.1 seconds per frame (`src/canvas.mjs` lines 79–80), so a stalled tab does not skip a large chunk of the one-second window in one step. The loop still applies that cap while reversing, because the same `dt` is multiplied by a negative `rate`.

### Inferences

- A drawing that should read as finished at about one second of normal playback wants path `end` values at or under 10. After that, the hold-at-`endClock` behavior keeps the strokes on screen with no extra loop logic.
- A redesign that drops negative `rate`, stops the loop on pause instead of setting rate 0, or restarts the clock on every `setDrawing` would change the playback this code implements. The slider’s minimum is -2, and `Play` will send a negative `model.speed` through unchanged.
- Because the only paint operation is a stroke of stored points, a “stunning” frame still has to be expressible as polylines (existing `Line`, or a new `Shape` that `render_path` flattens into points) plus whatever `canvas.mjs` does with `strokeStyle` and `lineWidth`. The pipeline does not have a second compositing surface, a shader, or a sprite.

### Gaps

- Nothing in the repo defines a one-second target or a visual quality bar. The 10-tenths reading is the unit conversion above, not a product requirement written down elsewhere in this repository.
- Frame cost of a 100_000-path drawing was not measured. The cap and the “redraw every path” comment are the limits that are written down.
- `fan` ignores `shape_slider` (the parameter is in the signature and unused). Whether that matters for a new example was not treated as a requirement. (`src/examples.gleam` lines 7–16)
