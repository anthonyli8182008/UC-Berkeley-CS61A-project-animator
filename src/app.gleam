//// Animator -- an application for program-generated drawings.

import builtins
import data
import drawing
import editor
import errors
import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import lustre
import lustre/attribute as attr
import lustre/effect.{type Effect}
import lustre/element.{type Element}
import lustre/element/html
import lustre/element/keyed
import lustre/event
import parser
import render
import shape.{type Path}

/// Your app's public address, once you've deployed it in Problem 13, such as
/// "https://your-username.github.io/animator/".
pub const public_url = ""

/// Set to True if you would like your app's URL included in the course gallery.
pub const include_app_in_gallery = False

/// A link to your video from Problem 14, which anyone with the link can watch.
pub const video_url = ""

/// Set to True if you would like your video included in the course gallery.
pub const include_video_in_gallery = False

// Shape values passed to draw. The slider's min and max attributes are these
// endpoints, and the number sent to draw is the slider value itself.
const shape_min = 0

const shape_max = 100

// Speed is a multiple of normal speed. The left endpoint is negative (play
// backward) and the right endpoint is faster than normal.
const speed_min = -2.0

const speed_max = 2.0

const normal_speed = 1.0

const path_color = "#ff8300"

const new_drawing_source =
  "fn draw(shape_slider: Int) -> List(Path) {
  [Path(Line(Point(0, 0), Point(shape_slider * 4, 80)), 0, 20, 3)]
}
"

// ── Model ──────────────────────────────────────────────────────────────────────

pub type Model {
  Model(
    // The code in the editor.
    source: String,
    // Whether the code editor is shown.
    code_open: Bool,
    // A parse or evaluation error for the open drawing, or "" when it ran.
    output: String,
    // The value passed to draw. Starts at the shape slider's minimum.
    shape_slider: Int,
    // The speed slider's value. Pausing does not move the slider; it only
    // passes 0 to the renderer until play or another speed change.
    speed: Float,
    paused: Bool,
    library: data.Library,
    // Bumped when the drawing menu must be recreated, so cancelling "new
    // drawing" puts the selection back on the open drawing.
    menu_key: Int,
  )
}

pub type Msg {
  SetCode(String)
  ToggleCode
  SetShape(String)
  SetSpeed(String)
  SelectDrawing(String)
  CreateDrawing(String)
  Play
  Pause
  Reset
}

// ── Init ───────────────────────────────────────────────────────────────────────

pub fn init(_flags: Nil) -> #(Model, Effect(Msg)) {
  let library = data.load_library()
  let source = data.open_source(library)
  #(
    Model(
      source: source,
      code_open: False,
      output: "",
      shape_slider: shape_min,
      speed: normal_speed,
      paused: False,
      library: library,
      menu_key: 0,
    ),
    // Mount the open drawing, then evaluate it so the canvas animates at the
    // speed the renderer already starts at (normal speed, 1).
    effect.batch([
      editor.mount(source, SetCode),
      effect.from(fn(dispatch) { dispatch(SetCode(source)) }),
    ]),
  )
}

// Parse and evaluate a draw function at the given shape-slider value, returning
// the rendered paths on success, or a human-readable message on failure.
fn run_source(shape_slider: Int, source: String) -> Result(List(Path), String) {
  case parser.parse_program(source, builtins.global_frame()) {
    Error(msg) -> Error(msg)
    Ok(program) ->
      drawing.try_draw(shape_slider, program)
      // Convert Error(EvalError) to Error(String) with a useful error message.
      |> result.map_error(errors.error_message)
  }
}

fn render_paths(paths: List(Path)) -> Nil {
  render.set_drawing(render.scene(paths, path_color))
}

// Evaluate source at the model's shape slider. A successful run replaces the
// drawing; a failure keeps the previous drawing and shows the message.
fn evaluated(model: Model, source: String) -> #(Model, Effect(Msg)) {
  case run_source(model.shape_slider, source) {
    Ok(paths) -> #(
      Model(..model, output: ""),
      effect.from(fn(_) { render_paths(paths) }),
    )
    Error(msg) -> #(Model(..model, output: msg), effect.none())
  }
}

fn persist(library: data.Library) -> Effect(Msg) {
  effect.from(fn(_) { data.save_library(library) })
}

// A range input reports whole numbers without a decimal point ("2", "-2").
// gleam's float.parse only accepts forms like "2.0", so accept integers too.
fn parse_rate(raw: String) -> Result(Float, Nil) {
  case float.parse(raw) {
    Ok(rate) -> Ok(rate)
    Error(Nil) ->
      case int.parse(raw) {
        Ok(n) -> Ok(int.to_float(n))
        Error(Nil) -> Error(Nil)
      }
  }
}

// ── Update ─────────────────────────────────────────────────────────────────────

pub fn update(model: Model, msg: Msg) -> #(Model, Effect(Msg)) {
  case msg {
    ToggleCode -> #(Model(..model, code_open: !model.code_open), effect.none())

    // After each keystroke, save the text (even when it does not parse) and,
    // when it runs, animate the paths it returns. The clock is left alone.
    // Opening another drawing is what restarts it, along with Reset.
    SetCode(text) -> {
      let library = data.write_open_source(model.library, text)
      let model = Model(..model, source: text, library: library)
      let #(model, draw) = evaluated(model, text)
      #(model, effect.batch([persist(library), draw]))
    }

    SetShape(raw) ->
      case int.parse(raw) {
        Error(Nil) -> #(model, effect.none())
        Ok(n) -> {
          let model = Model(..model, shape_slider: n)
          // A new shape replaces the drawing and does not touch the speed.
          evaluated(model, model.source)
        }
      }

    SetSpeed(raw) ->
      case parse_rate(raw) {
        Error(Nil) -> #(model, effect.none())
        Ok(rate) -> #(
          Model(..model, speed: rate, paused: rate == 0.0),
          // Speed changes the clock rate only.
          effect.from(fn(_) { render.set_speed(rate) }),
        )
      }

    SelectDrawing(name) ->
      case name == "" {
        True -> #(
          model,
          effect.from(fn(dispatch) {
            dispatch(CreateDrawing(data.prompt_drawing_name()))
          }),
        )
        False -> open_drawing(model, name)
      }

    CreateDrawing(raw) ->
      case string.trim(raw) == "" {
        // Cancelled: recreate the menu so it shows the drawing that is open.
        True -> #(Model(..model, menu_key: model.menu_key + 1), effect.none())
        False -> {
          let library = data.add_drawing(model.library, raw, new_drawing_source)
          let model = Model(..model, menu_key: model.menu_key + 1)
          show_drawing(model, library, new_drawing_source)
        }
      }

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
  }
}

fn open_drawing(model: Model, name: String) -> #(Model, Effect(Msg)) {
  case name == model.library.open {
    True -> #(model, effect.none())
    False ->
      case data.drawing_source(model.library, name) {
        Error(Nil) -> #(model, effect.none())
        Ok(source) -> show_drawing(model, data.set_open(model.library, name), source)
      }
  }
}

// Open source and, when it runs, play it from clock 0. A source that does not
// run keeps the frame already on the sheet and leaves the clock where it is.
fn show_drawing(
  model: Model,
  library: data.Library,
  source: String,
) -> #(Model, Effect(Msg)) {
  let opened = Model(..model, library: library, source: source)
  case run_source(opened.shape_slider, source) {
    Error(msg) -> #(
      Model(..opened, output: msg),
      effect.batch([persist(library), editor.mount(source, SetCode)]),
    )
    Ok(paths) -> {
      let rate = opening_rate(model.speed)
      #(
        Model(..opened, output: "", speed: rate, paused: False),
        effect.batch([
          persist(library),
          editor.mount(source, SetCode),
          effect.from(fn(_) {
            render_paths(paths)
            render.reset_clock()
            render.set_speed(rate)
          }),
        ]),
      )
    }
  }
}

// A positive slider speed is the rate the new drawing plays at. A negative
// speed plays forward at the same pace, so the drawing runs from the start
// instead of sitting on its first frame. Zero plays at normal speed.
fn opening_rate(speed: Float) -> Float {
  case speed >. 0.0 {
    True -> speed
    False ->
      case speed == 0.0 {
        True -> normal_speed
        False -> float.absolute_value(speed)
      }
  }
}

// ── View ──────────────────────────────────────────────────────────────────
//
// Two side-by-side panes: the code editor on the left and its rendered output on
// the right. The code column can be hidden to expand the right pane.

pub fn view(model: Model) -> Element(Msg) {
  let app_class = case model.code_open {
    True -> "app"
    False -> "app code-hidden"
  }
  // The code column still exists even when hidden (CSS collapses it) so the
  // mounted CodeMirror editor keeps its state across show/hide.
  html.div([attr.class(app_class)], [
    html.div([attr.class("code-col")], [
      editor.view_panel(ToggleCode),
    ]),
    view_anim(model),
  ])
}

fn view_anim(model: Model) -> Element(Msg) {
  html.div([attr.class("anim-col")], [
    html.div([attr.class("canvas-area")], [
      view_reveal_code(model),
      view_error(model),
      html.canvas([
        attr.id("animation-canvas"),
        attr.class("canvas"),
        attr.attribute("tabindex", "0"),
        attr.attribute("aria-label", "Drawing"),
        attr.attribute("aria-describedby", "drawing-help"),
      ]),
      html.p([attr.id("drawing-help"), attr.class("visually-hidden")], [
        html.text(
          "Drag to turn, scroll to come closer, right-drag to slide, Home or double-click to restore the view.",
        ),
      ]),
    ]),
    view_controls(model),
  ])
}

fn view_error(model: Model) -> Element(Msg) {
  case model.output {
    "" -> element.none()
    message ->
      html.pre([attr.class("draw-error"), attr.attribute("role", "status")], [
        html.text(message),
      ])
  }
}

// The button that brings the code column back, overlaid on the top-left of the
// right pane. Nothing is rendered while the column is already showing (its own
// header holds the button that hides it).
fn view_reveal_code(model: Model) -> Element(Msg) {
  case model.code_open {
    True -> element.none()
    False ->
      html.button(
        [
          attr.class("icon-btn reveal-code"),
          attr.attribute("type", "button"),
          attr.attribute("title", "Show code"),
          event.on_click(ToggleCode),
        ],
        [html.text("Code")],
      )
  }
}

fn view_controls(model: Model) -> Element(Msg) {
  html.div([attr.class("control-panel")], [
    html.p([attr.class("turn-hint")], [
      html.text("Drag to turn the sheet. Scroll to move in or out."),
    ]),
    view_drawing_menu(model),
    slider(
      label: "Shape " <> int.to_string(model.shape_slider),
      value: int.to_string(model.shape_slider),
      min: int.to_string(shape_min),
      max: int.to_string(shape_max),
      step: "1",
      test_id: "shape-slider",
      on_value: SetShape,
    ),
    slider(
      label: "Speed " <> float.to_string(model.speed),
      value: float.to_string(model.speed),
      min: float.to_string(speed_min),
      max: float.to_string(speed_max),
      step: "0.1",
      test_id: "speed-slider",
      on_value: SetSpeed,
    ),
    html.div([attr.class("control-actions")], [
      control_button("Play", "Play from the current time", !model.paused, Play),
      control_button("Pause", "Pause the animation", model.paused, Pause),
      control_button(
        "Reset",
        "Restart the animation from the beginning",
        False,
        Reset,
      ),
    ]),
  ])
}

fn control_button(
  label: String,
  title: String,
  active: Bool,
  msg: Msg,
) -> Element(Msg) {
  let class = case active {
    True -> "icon-btn is-active"
    False -> "icon-btn"
  }
  html.button(
    [
      attr.class(class),
      attr.attribute("title", title),
      attr.attribute("type", "button"),
      event.on_click(msg),
    ],
    [html.text(label)],
  )
}

fn slider(
  label label: String,
  value value: String,
  min min: String,
  max max: String,
  step step: String,
  test_id test_id: String,
  on_value on_value: fn(String) -> Msg,
) -> Element(Msg) {
  html.label([attr.class("control-field")], [
    html.span([], [html.text(label)]),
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
  ])
}

fn view_drawing_menu(model: Model) -> Element(Msg) {
  html.label([attr.class("control-field drawing-field")], [
    html.span([], [html.text("Drawing")]),
    // Keyed so cancelling the new-drawing prompt rebuilds the select on the
    // drawing that is actually open.
    keyed.element("div", [], [
      #(int.to_string(model.menu_key), drawing_select(model)),
    ]),
  ])
}

fn drawing_select(model: Model) -> Element(Msg) {
  let drawings =
    list.map(model.library.drawings, fn(drawing) {
      html.option(
        [
          attr.value(drawing.name),
          attr.selected(drawing.name == model.library.open),
        ],
        drawing.name,
      )
    })
  html.select(
    [
      attr.class("drawing-select"),
      attr.attribute("data-test-id", "drawing-select"),
      attr.value(model.library.open),
      event.on_change(SelectDrawing),
    ],
    list.append(drawings, [
      html.option([attr.value("")], "New drawing…"),
    ]),
  )
}

// ── Main ───────────────────────────────────────────────────────────────────────

pub fn main() -> Nil {
  let app = lustre.application(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}
