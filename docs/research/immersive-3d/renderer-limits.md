# Animator renderer limits for a 3D rewrite

Read from the local tree on 2026-11-26. Older files under `docs/research` were not used. `https://animator.cs61a.org` and `https://cs61a.org` were not opened. The app was not run. `src/evaluator.gleam` was read only through the constructors list and the comment around it (lines 1–34); `eval`, `apply`, and field-lookup pattern matching in that file are not described below. `test/` was not modified.

Line numbers refer to the files as read. Citations are repository paths.

## Which selectors must still match on first paint?

### Takeaway

The local q9–q11 checks render the initial Lustre view and require five things to be present: a `<canvas id="animation-canvas">`, an element with `id="code-editor"`, an element with `data-test-id="shape-slider"`, an element with `data-test-id="speed-slider"`, and a `<select data-test-id="drawing-select">`. Those attributes are created in `src/app.gleam` and `src/editor.gleam`. The same initial view also sets one stroke color, `path_color = "#e8d8b0"`, but no test asserts that string. Local q9–q11 are worth 0 points and do not check behavior.

### Cited Findings

- `test/animator_test.gleam` says the scoring tests for problems 9 to 11 are not in the project, and that the local q9–q11 checks only look for elements. Quote, lines 5–8: "Problems 9 to 11 are scored on Gradescope, by tests that aren't distributed with the project. The tests for q9 to q11 here only check that the app has the elements that Gradescope's tests look for (test_ids_test.gleam), so they are worth no points here." — [test/animator_test.gleam L5–L8](../../../test/animator_test.gleam)
- Those checks are registered with point value 0. Quote, lines 26–36:

```gleam
question("q9", 0, [
  check("canvas_id_test", test_ids.canvas_id_test),
  check("code_editor_id_test", test_ids.code_editor_id_test),
]),
question("q10", 0, [
  check("shape_slider_id_test", test_ids.shape_slider_id_test),
  check("speed_slider_id_test", test_ids.speed_slider_id_test),
]),
question("q11", 0, [
  check("drawing_select_id_test", test_ids.drawing_select_id_test),
]),
```

— [test/animator_test.gleam L26–L36](../../../test/animator_test.gleam)

- `test/test_ids_test.gleam` lines 1–7 say the checks exist so a submission can be scored, that they check nothing about behavior, and that "the tests that earn points for Problems 9 to 11 run only on Gradescope." They render `app.init` / `app.update` / `app.view` with `lustre/dev/simulate`, which "renders the app without a browser and never runs its Effects" (lines 5–7). Each check panics with the message below if `query.find` fails on `simulate.view` after `simulate.start`. — [test/test_ids_test.gleam L1–L25](../../../test/test_ids_test.gleam)
- Canvas assertion, lines 29–33:

```gleam
pub fn canvas_id_test() {
  assert_rendered(
    query.and(query.tag("canvas"), query.id("animation-canvas")),
    "When the app opens, there is no <canvas id=\"animation-canvas\"> element. Add one to the view, using attr.id(\"animation-canvas\").",
  )
}
```

— [test/test_ids_test.gleam L29–L34](../../../test/test_ids_test.gleam)

- Editor assertion, lines 36–40:

```gleam
pub fn code_editor_id_test() {
  assert_rendered(
    query.id("code-editor"),
    "When the app opens, no element has the id \"code-editor\", which editor.view_panel provides. Keep it in the view.",
  )
}
```

— [test/test_ids_test.gleam L36–L41](../../../test/test_ids_test.gleam)

- Shape slider assertion, lines 45–49:

```gleam
pub fn shape_slider_id_test() {
  assert_rendered(
    query.test_id("shape-slider"),
    "When the app opens, no element has data-test-id=\"shape-slider\". Tag the slider that sets shape_slider with attr.attribute(\"data-test-id\", \"shape-slider\"), and keep it in the view.",
  )
}
```

— [test/test_ids_test.gleam L45–L50](../../../test/test_ids_test.gleam)

- Speed slider assertion, lines 52–56:

```gleam
pub fn speed_slider_id_test() {
  assert_rendered(
    query.test_id("speed-slider"),
    "When the app opens, no element has data-test-id=\"speed-slider\". Tag the speed slider with attr.attribute(\"data-test-id\", \"speed-slider\"), and keep it in the view.",
  )
}
```

— [test/test_ids_test.gleam L52–L57](../../../test/test_ids_test.gleam)

- Drawing select assertion, lines 61–65. It requires both a `select` tag and the test id:

```gleam
pub fn drawing_select_id_test() {
  assert_rendered(
    query.and(query.tag("select"), query.test_id("drawing-select")),
    "When the app opens, there is no <select> with data-test-id=\"drawing-select\". Tag the drop-down menu with attr.attribute(\"data-test-id\", \"drawing-select\").",
  )
}
```

— [test/test_ids_test.gleam L61–L66](../../../test/test_ids_test.gleam)

- The canvas node is created in the initial view with that id and with class `canvas`. It has no width or height attribute and no event handler. Quote, `src/app.gleam` lines 306–309:

```gleam
html.canvas([
  attr.id("animation-canvas"),
  attr.class("canvas"),
]),
```

— [src/app.gleam L301–L312](../../../src/app.gleam)

- The editor id is on a `div` inside the code panel, which `view` always includes. Quote, `src/editor.gleam` lines 49–53:

```gleam
element.unsafe_raw_html(
  "",
  "div",
  [attr.id("code-editor"), attr.class("code-editor")],
  "",
),
```

— [src/editor.gleam L44–L54](../../../src/editor.gleam)

- `init` starts with `code_open: True` (`src/app.gleam` lines 100–108), and `view` then uses class `app` rather than `app code-hidden` (lines 287–293). The comment at lines 291–292 says the code column stays in the DOM when hidden. The editor id is therefore in the initial view both when the column is shown and, by that comment, when it is hidden. — [src/app.gleam L96–L108](../../../src/app.gleam), [src/app.gleam L286–L298](../../../src/app.gleam)
- Both sliders are `input type="range"` elements. The test id is the argument `test_id`, written as `data-test-id`. Quote, `src/app.gleam` lines 407–416:

```gleam
html.input([
  attr.type_("range"),
  attr.min(min),
  attr.max(max),
  attr.step(step),
  attr.value(value),
  attr.attribute("data-test-id", test_id),
  event.on_input(on_value),
  event.on_change(on_value),
]),
```

— [src/app.gleam L396–L417](../../../src/app.gleam)

- The shape slider is called with `test_id: "shape-slider"`, min `shape_min` (`0`), max `shape_max` (`100`), step `"1"`, and `on_value: SetShape` (lines 39–41 and 344–352). The speed slider is called with `test_id: "speed-slider"`, min `speed_min` (`-2.0`), max `speed_max` (`2.0`), step `"0.1"`, and `on_value: SetSpeed` (lines 43–49 and 353–361). — [src/app.gleam L37–L49](../../../src/app.gleam), [src/app.gleam L340–L361](../../../src/app.gleam)
- The drawing menu is a `select` with class `drawing-select`, `data-test-id="drawing-select"`, and `event.on_change(SelectDrawing)`. Quote, lines 442–447:

```gleam
html.select(
  [
    attr.class("drawing-select"),
    attr.attribute("data-test-id", "drawing-select"),
    attr.value(model.library.open),
    event.on_change(SelectDrawing),
  ],
```

— [src/app.gleam L431–L452](../../../src/app.gleam)

- `path_color` is a Gleam constant, not a DOM attribute or a CSS selector. Quote, line 51: `const path_color = "#e8d8b0"`. `render_paths` passes it as the color of every path (lines 131–134). — [src/app.gleam L51](../../../src/app.gleam), [src/app.gleam L131–L134](../../../src/app.gleam)
- Messages for the controls the question names, lines 82–92: `SetShape(String)`, `SetSpeed(String)`, `Play`, `Pause`, `Reset`. The same type also has `SetCode(String)`, `ToggleCode`, `SelectDrawing(String)`, and `CreateDrawing(String)`. — [src/app.gleam L82–L92](../../../src/app.gleam)
- The HTML entry does not contain the canvas, the editor, or the controls. `index.html` lines 10–14 are a `<div id="app"></div>` and a module script that calls `main()`. `main` starts Lustre on `"#app"` (`src/app.gleam` lines 457–459). The stylesheet link is `./animator.css` (`index.html` line 7). — [index.html L7–L15](../../../index.html), [src/app.gleam L457–L460](../../../src/app.gleam)
- Test files present under `test/`: `animator_test.gleam`, `test_ids_test.gleam`, `interpreter_questions.gleam`, `evaluator_test.gleam`, `autograders.gleam`, `autograders_ffi.mjs`, `extension_test.gleam`, `extension_ffi.mjs`, `grader.gleam`, `grader_ffi.mjs`. There is no `drawing_test.gleam` in that directory. `test/evaluator_test.gleam` lines 11–12 say "The tests of those parts are in drawing_test.gleam, which students don't get." — [test/evaluator_test.gleam L9–L12](../../../test/evaluator_test.gleam)

### Inferences

- Because `simulate.view` is taken from the model `init` returns, and the five nodes are built in `view` / `view_panel` without waiting for an effect, the selectors the tests name are on the initial view. The phrase in the panic strings is "When the app opens." This brief did not observe a browser paint.
- `query.test_id("shape-slider")` is what the shape-slider test uses, and the panic string says that means `data-test-id="shape-slider"`. The Gleam attribute is `attr.attribute("data-test-id", test_id)`. The speed slider uses the same helper. The canvas test additionally requires the tag `canvas`. The select test additionally requires the tag `select`. The editor test requires the id only, and the node is a `div`.

### Gaps

- This repository does not contain the Gradescope tests that `animator_test.gleam` and `test_ids_test.gleam` say award the points for problems 9 to 11. Those comments say the local checks are presence checks for elements Gradescope's tests look for. They do not say whether Gradescope also checks parents, classes, labels, slider ranges, option text, or behavior.
- No local test asserts `path_color`, the class `canvas`, Play, Pause, Reset, or the button titles.
- `data.load_library()` runs inside `init` (`src/app.gleam` lines 96–98) and can restore a library from `localStorage` (`src/data.gleam` lines 55–69). The drawing-select test does not assert option labels, so this brief does not treat the example names as a first-paint requirement.

## Where is the 2D context created, and does anything else assume it?

### Takeaway

`getContext("2d")` appears once in the repository's `src/` tree, at `src/canvas.mjs` line 118. Stroke color is `ctx.strokeStyle = p.color` in `drawUpToU`. Round caps and joins are `ctx.lineCap` and `ctx.lineJoin` in `render`, once per frame. No file under `src/` contains the text `CanvasRenderingContext2D`, and no other file under `src/` calls `getContext` or reads pixels. A rewrite that stops calling `getContext("2d")` and acquires WebGL on the same `<canvas id="animation-canvas">` would not be sharing that call with another file in `src/`.

### Cited Findings

- The only `getContext` match under `src/` is line 118 of `src/canvas.mjs`. A search of `src` for `getContext`, `CanvasRenderingContext2D`, `getImageData`, `toDataURL`, `readPixels`, `createImageBitmap`, `ImageData`, `putImageData`, `drawImage`, `fillRect`, and `stroke(` hit only `src/canvas.mjs` lines 118 and 187. — [src/canvas.mjs L118](../../../src/canvas.mjs)
- The context is stored in a module-level `ctx`, created when `findCanvas` sees a new element. Quote, lines 105–120:

```javascript
function findCanvas() {
  const el = document.getElementById("animation-canvas");
  if (!el) {
    framesWithoutCanvas += 1;
    if (framesWithoutCanvas === MAX_FRAMES_WITHOUT_CANVAS) {
      console.error('The page has no <canvas id="animation-canvas"> element to draw on.');
    }
    return false;
  }
  if (el !== canvas) {
    canvas = el;
    ctx = canvas.getContext("2d");
  }
  return true;
}
```

`MAX_FRAMES_WITHOUT_CANVAS` is 600, and the comment at lines 24–25 calls that "about 10 seconds' worth" of frames. — [src/canvas.mjs L13–L14](../../../src/canvas.mjs), [src/canvas.mjs L24–L26](../../../src/canvas.mjs), [src/canvas.mjs L105–L121](../../../src/canvas.mjs)

- `render.gleam` documents the same element and the same wait, and does not mention a context type. Quote, lines 21–24: "Replace the drawing being animated in the page's `<canvas id="animation-canvas">` element. If that element doesn't appear within about 10 seconds, this logs an error to the browser console." The JavaScript bindings are `setDrawing`, `setSpeed`, and `resetClock` in `./canvas.mjs` (lines 26–38). — [src/render.gleam L19–L38](../../../src/render.gleam)
- Caps are set in `render()`, after the world transform and before the path loop. Quote, lines 123–135:

```javascript
function render() {
  if (!findCanvas()) return;
  ensureSize();
  const w = canvas.width;
  const h = canvas.height;
  ctx.setTransform(1, 0, 0, 1, 0, 0);
  ctx.clearRect(0, 0, w, h);
  // Draw functions work in a 0..1000 world centred on the origin: scale it to
  // fill the canvas and translate (0, 0) to the middle, so positive coordinates
  // run toward the bottom-right corner.
  ctx.setTransform(w / 1000, 0, 0, h / 1000, w / 2, h / 2);
  ctx.lineCap = "round";
  ctx.lineJoin = "round";
```

— [src/canvas.mjs L123–L135](../../../src/canvas.mjs)

- Stroke color is per path, inside `drawUpToU`, not in `render()`. Quote, lines 185–187:

```javascript
ctx.lineWidth = p.thickness;
ctx.strokeStyle = p.color;
ctx.stroke();
```

— [src/canvas.mjs L165–L188](../../../src/canvas.mjs)

- The string stored on each path as `color` is the argument `render_path` received. `render_path` copies `color` onto `RenderPath` and does not read a color from `Path`. Quote, `src/render.gleam` lines 40–44:

```gleam
pub fn render_path(path: Path, color: String) -> RenderPath {
  case path.shape {
    Line(a, b) ->
      RenderPath([a, b], path.thickness, color, path.start, path.end)
  }
}
```

The only caller under `src/` passes `path_color` (`"#e8d8b0"`) for every path (`src/app.gleam` lines 51 and 131–134). — [src/render.gleam L40–L45](../../../src/render.gleam), [src/app.gleam L51](../../../src/app.gleam), [src/app.gleam L131–L134](../../../src/app.gleam)

- `setDrawing` packs each Gleam path into `{ pts, thickness, color, start, end }`, with `pts` a flat `Float64Array` of `q.x, q.y` (`src/canvas.mjs` lines 15 and 31–42). `RenderPath` is `points`, `thickness`, `color`, `start`, `end` (`src/render.gleam` lines 9–16). — [src/canvas.mjs L28–L42](../../../src/canvas.mjs), [src/render.gleam L5–L16](../../../src/render.gleam)
- The rest of the `ctx` uses in `src/canvas.mjs`, from a full read of that file, are `setTransform`, `clearRect`, `lineCap`, `lineJoin`, `beginPath`, `moveTo`, `lineTo`, `lineWidth`, `strokeStyle`, and `stroke`. There is no `getImageData`, `putImageData`, `toDataURL`, `drawImage`, or `fillRect` in that file.
- `ensureSize` writes the canvas backing-store size from CSS size times `devicePixelRatio`. Quote, lines 93–102:

```javascript
function ensureSize() {
  const dpr = window.devicePixelRatio || 1;
  const w = Math.round(canvas.clientWidth * dpr);
  const h = Math.round(canvas.clientHeight * dpr);
  if (w > 0 && h > 0 && (canvas.width !== w || canvas.height !== h)) {
    canvas.width = w;
    canvas.height = h;
  }
}
```

— [src/canvas.mjs L93–L103](../../../src/canvas.mjs)

- The world mapping comment in `src/shape.gleam` lines 4–5: "The canvas maps a 1000-wide box centred on the origin onto its full size, and x, y, and thickness are all in those units." The editor reference text says "(0, 0) is the center, x and y run from -500 to 500, and y grows downward" (`src/editor.gleam` lines 78–80). The transform at `src/canvas.mjs` line 133 does not negate y: `ctx.setTransform(w / 1000, 0, 0, h / 1000, w / 2, h / 2)`. — [src/shape.gleam L1–L5](../../../src/shape.gleam), [src/editor.gleam L78–L81](../../../src/editor.gleam), [src/canvas.mjs L130–L133](../../../src/canvas.mjs)
- Each frame clears the bitmap and redraws a prefix. `ctx.clearRect(0, 0, w, h)` is at line 129. A path is stroked only when `clock >= p.start` (lines 144–146). `drawUpToU` strokes the first `u` fraction of the polyline, interpolating the last partial segment (lines 165–184). The file header, lines 1–7, says Gleam sends the full curve once and the frame loop "reveals a growing prefix of the precomputed points straight to the 2D context." — [src/canvas.mjs L1–L7](../../../src/canvas.mjs), [src/canvas.mjs L123–L147](../../../src/canvas.mjs)

### Inferences

- Replacing the body of `src/canvas.mjs` (or retargeting the three `@external` bindings in `src/render.gleam`) is the only `src/` edit required to stop the 2D context from being created. No other `src/` file holds a 2D context or reads 2D pixels.
- `lineWidth` is assigned after `setTransform`, and `shape.gleam` says thickness is in the same units as x and y. This brief does not cite the canvas specification for how `lineWidth` interacts with the current transform.
- `p.color` is one shared string today because `render_paths` passes `path_color` for every path. `RenderPath` already has its own `color` field, so the JS draw loop is already per path.

### Gaps

- The string `CanvasRenderingContext2D` does not occur under `src/`. Nothing in the repository states what a browser does if `getContext("webgl")` is used instead, or if `canvas.width` is assigned while a WebGL context exists. `ensureSize` does assign `canvas.width` and `canvas.height`.
- No local test reads pixels, asserts stroke style, or asserts caps.
- `build/` was not treated as source. The search that found a single `getContext` was limited to `src/`.

## What are the Point, Line, Path, and Shape fields, and what must change together for a new Shape variant?

### Takeaway

Point, Line, and Path fields must not change for this rewrite. There is no separate `Line` type: `Line` is the only constructor of `Shape`, with fields `start: Point` and `end: Point`. `Point` is `Point(x: Float, y: Float)`. `Path` is `Path(shape: Shape, start: Float, end: Float, thickness: Float)`. The interpreter's fixed constructor list uses the same field names, with `Point`, `Line`, and `Path` as the three tags. Adding a `Shape` variant means changing `src/shape.gleam`, the `constructors` list in `src/evaluator.gleam`, the `Line` conversion in `src/drawing.gleam`, and the `Line` branch in `src/render.gleam` together. This brief does not describe or propose edits to `eval`, `apply`, or pattern matching in the evaluator.

### Cited Findings

- `src/shape.gleam` lines 7–20, in full:

```gleam
/// A point in world coordinates.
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

— [src/shape.gleam L7–L21](../../../src/shape.gleam)

- The constructors list and the comment around it, `src/evaluator.gleam` lines 20–34. Line 20 is on the `Value` variant `VData`, not on the list itself. Quote:

```gleam
  // A record (e.g., a Point or Line). The tag indicates its type.
  VData(tag: String, fields: List(Value))
  VFunc(Callable)
}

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

— [src/evaluator.gleam L16–L34](../../../src/evaluator.gleam)

- `drawing.gleam` turns a `Value` into a `Path` only for the tag `"Path"` with four fields, the last three of which must be `VInt`, then converts those ints with `int.to_float`. Quote, lines 34–46:

```gleam
fn to_path(v: Value) -> Result(Path, EvalError) {
  case v {
    VData("Path", [shape, VInt(start), VInt(end), VInt(thickness)]) -> {
      use s <- result.try(to_shape(shape))
      Ok(Path(
        s,
        int.to_float(start),
        int.to_float(end),
        int.to_float(thickness),
      ))
    }
    _ -> Error(BadDrawing("some element is not a well-formed path"))
  }
}
```

— [src/drawing.gleam L34–L47](../../../src/drawing.gleam)

- `to_shape` accepts only `VData("Line", [start, end])`, and each of those must be a `Point` of two `VInt`s. Any other value becomes `BadDrawing("a Path's shape must be a recognized shape")`. Quote, lines 49–65:

```gleam
fn to_shape(v: Value) -> Result(Shape, EvalError) {
  case v {
    VData("Line", [start, end]) -> {
      use a <- result.try(to_point(start))
      use b <- result.try(to_point(end))
      Ok(Line(a, b))
    }
    _ -> Error(BadDrawing("a Path's shape must be a recognized shape"))
  }
}

fn to_point(v: Value) -> Result(Point, EvalError) {
  case v {
    VData("Point", [VInt(x), VInt(y)]) ->
      Ok(Point(int.to_float(x), int.to_float(y)))
    _ -> Error(BadDrawing("expected a Point"))
  }
}
```

— [src/drawing.gleam L49–L66](../../../src/drawing.gleam)

- `render_path` is the only conversion from `Shape` to `RenderPath`, and its case has one branch, `Line(a, b)`, which becomes the two-point list `[a, b]` (`src/render.gleam` lines 40–44, quoted in the previous section). — [src/render.gleam L40–L45](../../../src/render.gleam)
- `src/builtins.gleam` does not list `Point`, `Line`, or `Path` itself. `constructors()` maps `evaluator.constructors`, and the comment says the field names come from that table. Quote, lines 61–69:

```gleam
// Every record type's constructor, taking one argument per field. The field
// names come from the evaluator's constructors table, which also tells
// field access how to read them back. A constructor accepts any values, so it
// never errors.
fn constructors() -> List(#(String, Value)) {
  list.map(evaluator.constructors, fn(entry: evaluator.Constructor) {
    let #(tag, fields) = entry
    builtin(tag, list.length(fields), fn(args) { Ok(VData(tag, args)) })
  })
}
```

— [src/builtins.gleam L61–L70](../../../src/builtins.gleam)

- `src/parser.gleam` also looks up that table. `is_record_field` returns whether any constructor's field-name list contains the label (lines 315–317). `order_record_args` says labelled constructor arguments are reordered to the record's field order, and "This needs no change to the evaluator" (lines 366–378). The lookup is `list.key_find(evaluator.constructors, name)`. — [src/parser.gleam L315–L318](../../../src/parser.gleam), [src/parser.gleam L366–L380](../../../src/parser.gleam)
- The only `case path.shape` in `src/` is `render.gleam`. The only `Ok(Line(...))` construction in `src/` is `drawing.gleam`. Other `Line(` occurrences under `src/` are inside source strings or reference text: `src/app.gleam` line 55 (`new_drawing_source`), `src/examples.gleam` lines 13, 33, 64, and 85, and `src/editor.gleam` line 82 (`RefEntry("Line(start: Point, end: Point)", "a straight-line shape")`). — [src/app.gleam L53–L57](../../../src/app.gleam), [src/editor.gleam L78–L86](../../../src/editor.gleam)
- Local interpreter tests do use the field names `.x`, `.y`, `.start`, and `.end` on values produced by the constructors. They are registered on q4 (`field_access_test`, `field_access_nested_test`) and q2 (`field_access_wrong_type_test`) in `test/interpreter_questions.gleam` lines 22–27 and 54–57. Quotes from `test/evaluator_test.gleam`:

```gleam
pub fn field_access_test() {
  assert value("let a = Point(3, 4)\nPoint(a.x + 1, a.y * 2)")
    == Ok(point(4, 8))
}
```

```gleam
pub fn field_access_nested_test() {
  assert value(
      "let l = Line(Point(3, 4), Point(5, 6))
       let far = l.end
       Point(far.x, l.start.y)",
    )
    == Ok(point(5, 4))
}
```

```gleam
  // .x is a Point field, but a Line has no x.
  let assert Error(OnLine(TypeError(_), _)) =
    value("Line(Point(0, 0), Point(1, 1)).x")
  // No record type has a .z field.
  let assert Error(OnLine(TypeError(_), _)) = value("Point(1, 2).z")
```

— [test/evaluator_test.gleam L60–L85](../../../test/evaluator_test.gleam), [test/interpreter_questions.gleam L22–L27](../../../test/interpreter_questions.gleam), [test/interpreter_questions.gleam L54–L57](../../../test/interpreter_questions.gleam)

- The same test file says it does not use the Gleam drawing types. Quote, lines 9–12: "They compare the Values that evaluation produces, and don't use the drawing types in shape.gleam, drawing.gleam, or the Path constructor, because an extension may change those: Gradescope compiles this file against a student's extended code. The tests of those parts are in drawing_test.gleam, which students don't get." — [test/evaluator_test.gleam L9–L12](../../../test/evaluator_test.gleam)
- `try_draw` refuses a list longer than `limits.path_limit`, which is `100_000` (`src/limits.gleam` lines 8–9). The comment in `drawing.gleam` lines 22–24 says the cap exists because "the renderer redraws every path each frame." — [src/drawing.gleam L20–L28](../../../src/drawing.gleam), [src/limits.gleam L8–L9](../../../src/limits.gleam)

### Inferences

- The Gleam `Shape` variant `Line(start, end)` and the constructor row `#("Line", ["start", "end"])` are two representations of the same four names the user called Point, Line, and Path fields: Point `x`, `y`; Line `start`, `end`; Path `shape`, `start`, `end`, `thickness`. Field order is part of that contract: `to_point`, `to_shape`, and `to_path` destructure positions, not labels.
- `render_path` matches on the Gleam `Shape` type and has no wildcard. `to_shape` matches on `Value` and has a wildcard that returns `BadDrawing`. A new `Shape` variant is therefore unhandled in `render_path`, and a new constructor tag is rejected at runtime by `to_shape` until that function gains a branch. `builtins.gleam` and `parser.gleam`, as quoted, follow `evaluator.constructors` instead of naming `Line` themselves.
- `src/examples.gleam`, the new-drawing string in `src/app.gleam`, and the reference row in `src/editor.gleam` mention `Line` only as text. They are not the Gleam `Shape` match. Leaving them unchanged would leave the built-in reference and the sample sources describing only `Line`.
- The assigned limit for this rewrite is that the existing Point, Line, and Path fields stay as quoted. The sentence in `evaluator_test.gleam` that an extension may change `shape.gleam`, `drawing.gleam`, or the Path constructor is about those Gleam types, and it is why that file avoids them. It does not say the constructor field names `.x`, `.y`, `.start`, and `.end` can be renamed: the q2 and q4 tests above call those names.

### Gaps

- `drawing_test.gleam` is not in this repository. Nothing local shows what it asserts about `Shape` or `Path`.
- No test in the files read asserts the Path field names `shape`, `start`, `end`, or `thickness`. The requirement not to change those fields is the limit set for this rewrite, plus the positional destructure in `to_path`. It is not a q9–q11 assertion.
- This section does not describe how `eval` or `apply` reads `constructors`. The quotes stop at the list, the builtins map, and the parser lookups.

## What is the clock contract?

### Takeaway

Time lives only in `src/canvas.mjs` as `clock`, in tenths of a second, starting at 0. `Reset` is the only caller of `resetClock`, and that function sets `clock = 0` without changing the drawing or the rate. Pause passes rate `0` and leaves the stored slider value alone. A negative rate decreases `clock` until the clamp at 0. `setDrawing` replaces the path list and does not assign `clock`. Code edits, the shape slider, and opening a drawing all call `set_drawing` and do not call `reset_clock`.

### Cited Findings

- Module state, `src/canvas.mjs` lines 13–21:

```javascript
let canvas = null;
let ctx = null;
// { paths: [{ pts: Float64Array [x0,y0,...], thickness, color, start, end }] }
let drawing = null;
let rate = 1; // a multiple of normal speed; negative plays the drawing backward
let clock = 0; // the drawing's time, in tenths of a second, in [0, endClock]
let lastTs = 0;
let running = false;
let framesWithoutCanvas = 0;

const TENTHS_PER_SECOND = 10;
```

— [src/canvas.mjs L13–L23](../../../src/canvas.mjs)

- `setSpeed` and `resetClock` in full, lines 69–76:

```javascript
export function setSpeed(r) {
  rate = r;
}

// Jump the animation back to the start (empty canvas).
export function resetClock() {
  clock = 0;
}
```

— [src/canvas.mjs L69–L76](../../../src/canvas.mjs)

- The frame step, lines 78–91:

```javascript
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

`clamp` is `x < lo ? lo : x > hi ? hi : x` (lines 161–163). The loop schedules another frame unconditionally at line 90. — [src/canvas.mjs L78–L91](../../../src/canvas.mjs), [src/canvas.mjs L161–L163](../../../src/canvas.mjs)

- `setDrawing` keeps the clock. Quote, lines 44–53:

```javascript
  // Keep the current clock across drawing swaps: dragging the shape slider on an
  // already-finished drawing shows the new shape complete, rather than restarting.
  // `endClock` is the moment the last path finishes drawing, past which the frame
  // loop holds time still (see frame).
  drawing = { paths, endClock: drawingEndClock(paths) };
  if (!running) {
    running = true;
    lastTs = performance.now();
    requestAnimationFrame(frame);
  }
```

— [src/canvas.mjs L31–L54](../../../src/canvas.mjs)

- `drawingEndClock`, lines 56–67: the finish of a path is `Math.max(p.start, p.end)`; the drawing finish is the max of those; an empty list never enters the loop and returns the initial `Infinity`. The comment says "An empty drawing has nothing to finish, so time runs on unbounded (Infinity)." — [src/canvas.mjs L56–L67](../../../src/canvas.mjs)
- How much of a path is visible is `penU`, lines 150–159. Duration `<= 0` yields `1` once `clock >= p.start`, otherwise `0`. Otherwise `u = (clock - p.start) / duration`, clamped to `[0, 1]`. `render` draws the path only when `clock >= p.start` (lines 140–146). — [src/canvas.mjs L137–L159](../../../src/canvas.mjs)
- Gleam comments on the same contract, `src/render.gleam` lines 21–37: `set_drawing` "keeps the current time, so a drawing that replaces a finished one appears complete. To animate it from the start, also call reset_clock." `set_speed`: "1.0 is normal and is where it starts, 0.0 pauses, and a negative rate plays it backward. Time stops at the start of the drawing and when its last path finishes, so playing a finished drawing again takes a call to reset_clock." `reset_clock`: "Jump the animation back to its start, where the canvas is empty." — [src/render.gleam L21–L38](../../../src/render.gleam)
- Model comments, `src/app.gleam` lines 69–74: `shape_slider` is "The value passed to draw." `speed` is "The speed slider's value. Pausing does not move the slider; it only passes 0 to the renderer until play or another speed change." — [src/app.gleam L69–L74](../../../src/app.gleam)
- `init` sets `shape_slider: shape_min` (0), `speed: normal_speed` (1.0), `paused: False` (lines 104–106). The effect comment, lines 110–111, says evaluation should animate "at the speed the renderer already starts at (normal speed, 1)." `init` does not call `render.set_speed`. The JS `rate` starts at `1` (canvas.mjs line 17). — [src/app.gleam L96–L116](../../../src/app.gleam)
- `SetCode`, lines 172–179. Quote of the comment, lines 172–174: "After each keystroke, save the text (even when it does not parse) and, when it runs, animate the paths it returns. The clock is left alone, so the drawing restarts only from the reset button." The success path of `evaluated` calls `render_paths`, which calls `render.set_drawing` only (lines 131–134 and 140–144). A failed run "keeps the previous drawing" and uses `effect.none()` (lines 137–146). — [src/app.gleam L131–L146](../../../src/app.gleam), [src/app.gleam L172–L180](../../../src/app.gleam)
- `SetShape`, lines 182–189. On a parsed integer it stores `shape_slider` and calls `evaluated`. The comment at line 187: "A new shape replaces the drawing and does not touch the speed." There is no `reset_clock` and no `set_speed` in this branch. — [src/app.gleam L182–L190](../../../src/app.gleam)
- `SetSpeed`, lines 192–199: stores `speed: rate` and `paused: rate == 0.0`, then `render.set_speed(rate)`. The comment at line 197: "Speed changes the clock rate only." — [src/app.gleam L192–L200](../../../src/app.gleam)
- `Play`, lines 238–246: if `model.speed == 0.0` the rate sent is `normal_speed` (1.0); otherwise the rate sent is `model.speed`. It sets `paused: False` and calls `render.set_speed(rate)`. It does not call `reset_clock`. — [src/app.gleam L238–L247](../../../src/app.gleam)
- `Pause`, lines 249–252:

```gleam
Pause -> #(
  Model(..model, paused: True),
  effect.from(fn(_) { render.set_speed(0.0) }),
)
```

— [src/app.gleam L249–L252](../../../src/app.gleam)

- `Reset`, line 254: `Reset -> #(model, effect.from(fn(_) { render.reset_clock() }))`. The model value is the same `model`. A search of `src` for `reset_clock` and `resetClock` finds this call and the definitions in `render.gleam` and `canvas.mjs` only. — [src/app.gleam L254](../../../src/app.gleam)
- `SelectDrawing` of a non-empty name calls `open_drawing` (lines 202–210). `open_drawing` calls `evaluated` and `editor.mount`, not `reset_clock` (lines 258–277). `CreateDrawing` of a non-blank name does the same with `new_drawing_source` (lines 213–234). — [src/app.gleam L202–L235](../../../src/app.gleam), [src/app.gleam L258–L278](../../../src/app.gleam)
- Button labels in the view are the strings `"Play"`, `"Pause"`, and `"Reset"`. Titles are `"Play from the current time"`, `"Pause the animation"`, and `"Restart the animation from the beginning"` (lines 362–370). Play is marked active when `!model.paused`. Pause is marked active when `model.paused`. Reset is passed `False` for active. — [src/app.gleam L362–L393](../../../src/app.gleam)
- Example names, from the first element of each pair in `src/examples.gleam` `all`: `"fan"`, `"square_spiral"`, `"string_art"`, `"tree"` (lines 5, 20, 42, 71). Timing expressions inside those source strings, and nothing else about their geometry:
  - `fan`: `Path(..., 0, 30, 3)` (line 13).
  - `square_spiral`: `Path(..., i * 3, i * 3 + 3, 3)` (line 33).
  - `string_art`: `let t = { base + i } * 2` then `Path(..., t, t + 8, 2)` (lines 63–64).
  - `tree`: `Path(..., level * 4, level * 4 + 4, depth - level)` (line 85). The third numeric argument there is the thickness expression `depth - level`, not a time.
  — [src/examples.gleam L1–L95](../../../src/examples.gleam)
- The separate new-drawing template in `src/app.gleam` lines 53–56 is `Path(Line(Point(0, 0), Point(shape_slider * 4, 80)), 0, 20, 3)`. That is not one of the four examples. — [src/app.gleam L53–L57](../../../src/app.gleam)
- `examples_library` uses `examples.all` order and opens the first drawing ( `src/data.gleam` lines 42–52). The comment at `examples.gleam` lines 1–2 calls these "The drawings that a browser with no saved library starts with." `load_library` uses the saved library when `storage_get` and the decoder succeed (`src/data.gleam` lines 55–69). — [src/data.gleam L42–L69](../../../src/data.gleam)

### Inferences

- Pause holds time because `rate` becomes 0, so `clock += dt * rate * 10` adds 0, and the next line still clamps. The frame loop is not cancelled. The slider's stored `model.speed` stays where it was, which matches the model comment. A later `Play` sends that stored speed back, including a negative one, unless the stored speed is `0.0`, in which case `Play` sends `1.0`.
- `SetSpeed` of `0` also calls `set_speed(0.0)`, and unlike `Pause` it stores `speed: 0.0` and `paused: True`. A later `Play` then takes the `model.speed == 0.0` branch and sends `1.0`.
- Negative speed is the sign of `rate`. The slider can send values from `-2.0` to `2.0` in steps of `0.1`. `clock` then moves by `dt * rate * 10` and is clamped to `[0, endClock]`. `penU` is computed from `clock`, so a smaller `clock` produces a smaller `u` for a path with positive duration. When `clock` drops below `p.start`, the `clock >= p.start` test skips that path.
- `setDrawing` does not write `clock`. The next `frame` still adds `dt * rate * 10` and then clamps to the new `endClock`. A clock that is already past the new end is therefore pulled down to that end by `clamp`, including when `rate` is 0 and the added step is 0. The comment's "holds time still" is this clamp, not a stopped `requestAnimationFrame`.
- `Reset` sets `clock` to 0 and does not change `rate`, `paused`, or `model.speed`. If the animation was paused, `rate` stays 0, so later frames add 0 and the clamp keeps `clock` at 0.
- At `clock == 0`, a path with `start == 0` and `end > start` has `u == 0`. `drawUpToU` still runs, and with `u == 0` the loop bound `k` is 0 and `frac` is 0, so the quoted loop issues `moveTo` and no `lineTo`. The `resetClock` comment calls that start an empty canvas. Paths with `end <= start` take the `penU` branch that returns `1` as soon as `clock >= start`.

### Gaps

- No test in the files read asserts `clock`, pause, reverse, reset, or `setDrawing`'s decision to keep time.
- This brief did not execute `penU` or `drawUpToU`. The `u == 0` description is the control flow of the quoted functions, not a screenshot.
- What a saved `localStorage` library contains on a given machine is not in the source. Example timing above is the timing written in `examples.gleam`, not a measured duration.

## What may a new renderer file own?

### Takeaway

The rewrite limit recorded here is that a new renderer file may own the frame loop, the camera, postprocessing, and pointer events on the canvas. It must not restart time on a pointer drag, on a code edit, or on the shape slider. In the current source the frame loop and the clock live in `src/canvas.mjs`. That file has no camera, no postprocessing, and no pointer listeners. The only `reset_clock` call in `src/` is the `Reset` message.

### Cited Findings

- `src/canvas.mjs` lines 1–7 say the animation loop is kept out of Lustre's virtual DOM, that Gleam pushes a finished curve through `setDrawing`, and that "a single requestAnimationFrame loop owns the clock." — [src/canvas.mjs L1–L7](../../../src/canvas.mjs)
- The canvas virtual node has no Lustre event attribute. Its attribute list is `attr.id("animation-canvas")` and `attr.class("canvas")` (`src/app.gleam` lines 306–309). A search of `src` for `pointer`, `mousedown`, `mousemove`, `touchstart`, `addEventListener`, `on_pointer`, `on_mouse`, and `drag` found one comment, the shape-slider sentence in `setDrawing` (`src/canvas.mjs` lines 44–45), and no event registration. — [src/app.gleam L306–L309](../../../src/app.gleam), [src/canvas.mjs L44–L45](../../../src/canvas.mjs)
- Code edits do not call `reset_clock`. The `SetCode` comment says "The clock is left alone, so the drawing restarts only from the reset button" (`src/app.gleam` lines 172–174). The effect on success is `render_paths`, which is `render.set_drawing` (lines 131–134). — [src/app.gleam L131–L134](../../../src/app.gleam), [src/app.gleam L172–L180](../../../src/app.gleam)
- The shape slider does not call `reset_clock` or `set_speed`. `SetShape` updates `shape_slider` and calls `evaluated` (lines 182–189). `setDrawing`'s comment says dragging that slider keeps the current clock "rather than restarting" (`src/canvas.mjs` lines 44–45). — [src/app.gleam L182–L190](../../../src/app.gleam), [src/canvas.mjs L44–L48](../../../src/canvas.mjs)
- `Reset` is the only call to `render.reset_clock()` (`src/app.gleam` line 254). `resetClock` assigns `clock = 0` and nothing else (`src/canvas.mjs` lines 73–76). — [src/app.gleam L254](../../../src/app.gleam), [src/canvas.mjs L73–L76](../../../src/canvas.mjs)
- The functions a replacement has to keep available, unless the `@external` lines change, are `setDrawing`, `setSpeed`, and `resetClock` in `./canvas.mjs` (`src/render.gleam` lines 26–38). `setDrawing` reads `p.points` (`q.x`, `q.y`), `p.thickness`, `p.color`, `p.start`, and `p.end` (`src/canvas.mjs` lines 33–42). — [src/render.gleam L26–L38](../../../src/render.gleam), [src/canvas.mjs L31–L42](../../../src/canvas.mjs)
- `findCanvas` looks up `document.getElementById("animation-canvas")` itself (`src/canvas.mjs` line 108). Gleam does not pass the element into `set_drawing`. — [src/canvas.mjs L105–L120](../../../src/canvas.mjs)

### Inferences

- A new file that owns the frame loop can replace the `requestAnimationFrame` body that is now `frame` / `render` / `drawUpToU`. The clock updates that are now in `frame` are part of the contract quoted in the previous section: `setSpeed` only stores a rate, `resetClock` only zeroes `clock`, and `setDrawing` does not write `clock`.
- Pointer events on the canvas would be new. The current `src/` tree does not register any. The limit is that those handlers must not call `resetClock` or otherwise assign `clock` back to 0. The same limit is already what `SetCode` and `SetShape` do: they replace the drawing and leave `reset_clock` uncalled.
- Camera and postprocessing do not appear in `src/`. Owning them in a new renderer file is the rewrite limit, not an existing module. Nothing quoted here gives that file ownership of `model.speed`, the slider messages, or `Reset`.

### Gaps

- No source comment lists "camera" or "postprocessing," and none says a pointer drag is legal. Those permissions are the rewrite limit this brief was asked to record. They are not a behavior the current files implement.
- `findCanvas` replaces `ctx` when the element identity changes. This repository does not say whether Lustre reuses the `<canvas>` node across updates. The vnode's attributes are constant, and the file handles a new element if one appears.
- Whether a new renderer may import another module from `canvas.mjs`, or replace the `@external` path, is a structure choice. The quoted bindings are what Gleam calls today.

## How can a stage be added around the canvas without removing the required controls?

### Takeaway

The tested controls are not inside the canvas. They sit in `.control-panel`, as a sibling of `.canvas-area`, both inside `.anim-col`. The canvas id, the editor id, both slider test ids, and the select can stay in the initial view while extra DOM is added around the canvas in `view_anim` or while `animator.css` restyles the classes Gleam already attaches. `index.html` only mounts `#app` and links `animator.css`. The CodeMirror theme is a JavaScript `EditorView.theme` in `src/editor_ffi.mjs`, separate from that stylesheet.

### Cited Findings

- Page shell, `index.html` lines 7–14: the head links `./animator.css`. The body is `<div id="app"></div>` plus the module that calls `main()`. — [index.html L1–L16](../../../index.html)
- `animator.css` line 1: "All styling for the Animator app. Its code only attaches class names." — [animator.css L1](../../../animator.css)
- Initial view tree from `view` and `view_anim` (`src/app.gleam` lines 286–312):
  - root `div` class `app`, or `app code-hidden` when `code_open` is false
  - child `div.code-col`, containing `editor.view_panel`
  - child `div.anim-col`
    - `div.canvas-area`
      - reveal button, or `element.none()` when code is already open
      - `pre.draw-error`, or `element.none()` when `output` is `""`
      - `canvas#animation-canvas.canvas`
    - `div.control-panel` from `view_controls`
- `view_controls` (lines 340–372) contains, in order: `span.control-title` with text `"Control Panel"`, the drawing field, the shape slider, the speed slider, and `div.control-actions` with the Play, Pause, and Reset buttons. — [src/app.gleam L286–L373](../../../src/app.gleam)
- Layout rules that wrap the canvas:
  - `.anim-col` is a column flex child with `flex: 1` and `min-height: 0` (`animator.css` lines 140–147).
  - `.canvas-area` is `flex: 1`, `position: relative`, a centered flex box, and `container-type: size` (lines 149–160).
  - `.canvas` is `width: min(100cqw, 100cqh)` and `height: min(100cqw, 100cqh)` (lines 193–198). The comment at lines 193–194: "A centred square that fits the (possibly non-square) animation area. Give your `<canvas>` this class, so that drawings aren't stretched."
  - `.control-panel` is `flex-shrink: 0` with a top border (lines 202–212).
  - `.draw-error` is `position: absolute` inside the area, `z-index: 9` (lines 163–182). When code is hidden, `.app.code-hidden .draw-error` sets `left: 52px` (line 183).
  - `.reveal-code` is `position: absolute; top: 12px; left: 12px; z-index: 10` (lines 186–191).
  — [animator.css L137–L212](../../../animator.css)
- Class names attached from Gleam, from `src/app.gleam` and `src/editor.gleam`:
  - `app`, `app code-hidden`, `code-col`, `anim-col`, `canvas-area`, `canvas` (`app.gleam` lines 287–308)
  - `draw-error` (line 318)
  - `icon-btn reveal-code` (line 331)
  - `control-panel`, `control-title` (lines 341–342)
  - `control-field` on each slider label (line 405)
  - `control-field drawing-field` (line 421)
  - `drawing-select` on the `select` (line 444), in addition to `data-test-id="drawing-select"`
  - `control-actions` (line 362)
  - `icon-btn is-active` or `icon-btn` on Play, Pause, and Reset (lines 381–384)
  - editor: `code-panel`, `code-header`, `code-title`, `icon-btn`, `code-editor-wrap`, `code-editor` (`editor.gleam` lines 32–53)
  - reference: `reference`, `reference-summary`, `reference-body`, `reference-group`, `reference-group-title`, `reference-rows`, `reference-row`, `reference-sig`, `reference-desc` (lines 116–140)
  — [src/app.gleam L286–L453](../../../src/app.gleam), [src/editor.gleam L31–L144](../../../src/editor.gleam)
- The stylesheet read has rules for those names except `reference-rows`. It styles `.reference-row` (lines 122–128) and does not contain a `.reference-rows` selector. Gleam still attaches `reference-rows` (`src/editor.gleam` line 132). — [animator.css L109–L135](../../../animator.css), [src/editor.gleam L128–L143](../../../src/editor.gleam)
- Editor mount id and theme. `mountEditor` waits for `getElementById("code-editor")` (`src/editor_ffi.mjs` lines 156 and 177–181). The file comment at lines 6–7 calls that node `#code-editor`. The theme is `view.EditorView.theme({...}, { dark: true })` at lines 63–86, including `color: "#d4c5a0"` and `backgroundColor: "#0d0d1a"`. Highlight colors are `HighlightStyle.define` at lines 87–96. `animator.css` lines 82–90 set `.code-editor` to a flex box with `background: #0d0d1a` and `.code-editor .cm-editor { width: 100%; height: 100%; }`. They do not set token colors. — [src/editor_ffi.mjs L1–L13](../../../src/editor_ffi.mjs), [src/editor_ffi.mjs L63–L96](../../../src/editor_ffi.mjs), [src/editor_ffi.mjs L163–L188](../../../src/editor_ffi.mjs), [animator.css L75–L90](../../../animator.css)
- `html, body` are `width: 100%; height: 100%; overflow: hidden` (`animator.css` lines 3–4). `.app` is `width: 100vw; height: 100vh` (lines 8–16). — [animator.css L3–L16](../../../animator.css)

### Inferences

- A stage can be extra elements inside `.canvas-area`, or a wrapper around the existing `html.canvas` call, without deleting `.control-panel` or the code column. The five tested nodes stay in the initial view as long as the canvas keeps its id and tag, the editor div keeps `id="code-editor"`, the two range inputs keep their `data-test-id`s, and the select keeps its tag and `data-test-id`.
- `.canvas-area` is already `position: relative`, and the error and reveal controls are absolutely positioned against it. A stage that covers that box shares that positioning context with `z-index` 9 and 10 on those two controls.
- `.canvas` sizes itself with `cqw` and `cqh`, and the size container in the stylesheet is `.canvas-area` (`container-type: size`). The square rule is the class on the canvas, which the local tests do not mention. The CSS comment says to give the canvas that class so drawings are not stretched.
- Restyling can target the class list above in `animator.css`. Token colors for the editor are in `editor_ffi.mjs`, so changing only `animator.css` does not replace `EditorView.theme`.

### Gaps

- Local tests search the view with `query.find`. They do not assert the parent of the canvas. Whether an unpublished Gradescope check requires the canvas to be a direct child of `.canvas-area` is not stated in these files.
- This brief did not load the page, so it does not report a measured canvas size. The size rules are the CSS quoted above plus `ensureSize` in `src/canvas.mjs`.
- Play, Pause, and Reset are in `.control-actions`, but they are not part of the q9–q11 assertions. The clock section shows they are the current way to send `set_speed` and `reset_clock`. The files do not say Gradescope requires those buttons.

## What is still uncertain?

### Takeaway

The local source fixes the five selectors, the single 2D `getContext` call, the Point / Line / Path field names, and the clock functions quoted above. It does not contain the Gradescope behavior tests, `drawing_test.gleam`, or any statement about WebGL. Comments that an extension may change the Gleam drawing types sit next to q2/q4 tests that call `Point`'s `x`/`y` and `Line`'s `start`/`end`. This rewrite's limit is still that those existing fields do not change.

### Cited Findings

- Gradescope is mentioned as the place where problem 9–11 point tests run, and those tests are "not distributed with the project" (`test/animator_test.gleam` lines 5–8; `test/test_ids_test.gleam` lines 1–3). The local stand-in is presence of the five selectors. — [test/animator_test.gleam L5–L8](../../../test/animator_test.gleam), [test/test_ids_test.gleam L1–L7](../../../test/test_ids_test.gleam)
- `test/evaluator_test.gleam` lines 9–12 say an extension may change `shape.gleam`, `drawing.gleam`, or the Path constructor, and that Gradescope compiles that test file against the student's extended code. The same file's field tests call `.x`, `.y`, `.start`, and `.end` (lines 60–85). — [test/evaluator_test.gleam L9–L12](../../../test/evaluator_test.gleam), [test/evaluator_test.gleam L60–L85](../../../test/evaluator_test.gleam)
- `src/evaluator.gleam` lines 29–34 say the interpreter uses a fixed constructor set and list the three rows quoted in the Shape section. No later part of that file was used for this brief. — [src/evaluator.gleam L29–L34](../../../src/evaluator.gleam)
- The 2D context search under `src/` found one call, `canvas.getContext("2d")` at `src/canvas.mjs` line 118. — [src/canvas.mjs L116–L119](../../../src/canvas.mjs)

### Inferences

- Renaming Point `x`/`y` or Line `start`/`end` on the constructor list would change the names the q2 and q4 tests call. Adding a new `Shape` variant, without changing those fields, is the edit the Shape section traces through `shape.gleam`, `constructors`, `drawing.gleam`, and `render.gleam`.
- A WebGL loop in a file that replaces `src/canvas.mjs` is consistent with "nothing else in `src/` calls `getContext`" only if that replacement is the sole `getContext` site. The repository does not document browser rules for mixing `"2d"` and WebGL on one canvas.

### Gaps

- Gradescope's checks beyond the sentences quoted from `test/animator_test.gleam` and `test/test_ids_test.gleam` are not in this repository. This brief does not guess them.
- `drawing_test.gleam` is named and not present. Pixel output, projection, and "the drawing must look the same" are not local assertions.
- No file states the result of `getContext("webgl")` on `#animation-canvas`, or the result of assigning `canvas.width` after that call. `ensureSize` does assign `canvas.width` and `canvas.height` when the CSS size changes.
- No file states whether Lustre will reuse the canvas DOM node. `findCanvas` treats a changed element as a new context.
- Clock behavior was not executed. There is no local test for pause, reverse, hold at `endClock`, or reset.
- The editor theme was read from `src/editor_ffi.mjs`. Runtime CDN sources named in that file (`https://esm.sh/...`) were not fetched. The theme object in the file is the source for the claim that the theme is separate from `animator.css`.
- Sample drawing names and timing expressions were read from `src/examples.gleam`. A browser that already has `localStorage` key `animator-library` (`src/data.gleam` line 32) does not necessarily open those examples.
