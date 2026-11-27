//# sourceMappingURL=app.mjs.map
import * as $float from "../gleam_stdlib/gleam/float.mjs";
import * as $int from "../gleam_stdlib/gleam/int.mjs";
import * as $list from "../gleam_stdlib/gleam/list.mjs";
import * as $result from "../gleam_stdlib/gleam/result.mjs";
import * as $string from "../gleam_stdlib/gleam/string.mjs";
import * as $lustre from "../lustre/lustre.mjs";
import * as $attr from "../lustre/lustre/attribute.mjs";
import * as $effect from "../lustre/lustre/effect.mjs";
import * as $element from "../lustre/lustre/element.mjs";
import * as $html from "../lustre/lustre/element/html.mjs";
import * as $keyed from "../lustre/lustre/element/keyed.mjs";
import * as $event from "../lustre/lustre/event.mjs";
import * as $builtins from "./builtins.mjs";
import * as $data from "./data.mjs";
import * as $drawing from "./drawing.mjs";
import * as $editor from "./editor.mjs";
import * as $errors from "./errors.mjs";
import {
  Ok,
  List$Empty$const as $List$Empty$const,
  prepend as listPrepend,
  CustomType as $CustomType,
  makeError,
} from "./gleam.mjs";
import * as $parser from "./parser.mjs";
import * as $render from "./render.mjs";
import * as $shape from "./shape.mjs";

const FILEPATH = "src\\app.gleam";

export class Model extends $CustomType {
  constructor(source, code_open, output, shape_slider, speed, paused, library, menu_key) {
    super();
    this.source = source;
    this.code_open = code_open;
    this.output = output;
    this.shape_slider = shape_slider;
    this.speed = speed;
    this.paused = paused;
    this.library = library;
    this.menu_key = menu_key;
  }
}
export const Model$Model = (source, code_open, output, shape_slider, speed, paused, library, menu_key) =>
  new Model(source,
  code_open,
  output,
  shape_slider,
  speed,
  paused,
  library,
  menu_key);
export const Model$isModel = (value) => value instanceof Model;
export const Model$Model$source = (value) => value.source;
export const Model$Model$0 = (value) => value.source;
export const Model$Model$code_open = (value) => value.code_open;
export const Model$Model$1 = (value) => value.code_open;
export const Model$Model$output = (value) => value.output;
export const Model$Model$2 = (value) => value.output;
export const Model$Model$shape_slider = (value) => value.shape_slider;
export const Model$Model$3 = (value) => value.shape_slider;
export const Model$Model$speed = (value) => value.speed;
export const Model$Model$4 = (value) => value.speed;
export const Model$Model$paused = (value) => value.paused;
export const Model$Model$5 = (value) => value.paused;
export const Model$Model$library = (value) => value.library;
export const Model$Model$6 = (value) => value.library;
export const Model$Model$menu_key = (value) => value.menu_key;
export const Model$Model$7 = (value) => value.menu_key;

export class SetCode extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$SetCode = ($0) => new SetCode($0);
export const Msg$isSetCode = (value) => value instanceof SetCode;
export const Msg$SetCode$0 = (value) => value[0];

export class ToggleCode extends $CustomType {}
export const Msg$ToggleCode$const = new ToggleCode();
export const Msg$ToggleCode = () => Msg$ToggleCode$const;
export const Msg$isToggleCode = (value) => value instanceof ToggleCode;

export class SetShape extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$SetShape = ($0) => new SetShape($0);
export const Msg$isSetShape = (value) => value instanceof SetShape;
export const Msg$SetShape$0 = (value) => value[0];

export class SetSpeed extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$SetSpeed = ($0) => new SetSpeed($0);
export const Msg$isSetSpeed = (value) => value instanceof SetSpeed;
export const Msg$SetSpeed$0 = (value) => value[0];

export class SelectDrawing extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$SelectDrawing = ($0) => new SelectDrawing($0);
export const Msg$isSelectDrawing = (value) => value instanceof SelectDrawing;
export const Msg$SelectDrawing$0 = (value) => value[0];

export class CreateDrawing extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$CreateDrawing = ($0) => new CreateDrawing($0);
export const Msg$isCreateDrawing = (value) => value instanceof CreateDrawing;
export const Msg$CreateDrawing$0 = (value) => value[0];

export class Play extends $CustomType {}
export const Msg$Play$const = new Play();
export const Msg$Play = () => Msg$Play$const;
export const Msg$isPlay = (value) => value instanceof Play;

export class Pause extends $CustomType {}
export const Msg$Pause$const = new Pause();
export const Msg$Pause = () => Msg$Pause$const;
export const Msg$isPause = (value) => value instanceof Pause;

export class Reset extends $CustomType {}
export const Msg$Reset$const = new Reset();
export const Msg$Reset = () => Msg$Reset$const;
export const Msg$isReset = (value) => value instanceof Reset;

const normal_speed = 1.0;

const shape_min = 0;

const path_color = "#ff8300";

const new_drawing_source = "fn draw(shape_slider: Int) -> List(Path) {\n  [Path(Line(Point(0, 0), Point(shape_slider * 4, 80)), 0, 20, 3)]\n}\n";

const speed_max = 2.0;

const speed_min = -2.0;

const shape_max = 100;

/**
 * Your app's public address, once you've deployed it in Problem 13, such as
 * "https://your-username.github.io/animator/".
 */
export const public_url = "";

/**
 * Set to True if you would like your app's URL included in the course gallery.
 */
export const include_app_in_gallery = false;

/**
 * A link to your video from Problem 14, which anyone with the link can watch.
 */
export const video_url = "";

/**
 * Set to True if you would like your video included in the course gallery.
 */
export const include_video_in_gallery = false;

export function init(_) {
  let library = $data.load_library();
  let source = $data.open_source(library);
  return [
    new Model(source, false, "", shape_min, normal_speed, false, library, 0),
    $effect.batch(
      listPrepend(
        $editor.mount(source, (var0) => { return new SetCode(var0); }),
        listPrepend(
          $effect.from((dispatch) => { return dispatch(new SetCode(source)); }),
          $List$Empty$const,
        ),
      ),
    ),
  ];
}

function run_source(shape_slider, source) {
  let $ = $parser.parse_program(source, $builtins.global_frame());
  if ($ instanceof Ok) {
    let program = $[0];
    let _pipe = $drawing.try_draw(shape_slider, program);
    return $result.map_error(_pipe, $errors.error_message);
  } else {
    return $;
  }
}

function render_paths(paths) {
  let _pipe = paths;
  let _pipe$1 = $list.map(
    _pipe,
    (path) => { return $render.render_path(path, path_color); },
  );
  return $render.set_drawing(_pipe$1);
}

function evaluated(model, source) {
  let $ = run_source(model.shape_slider, source);
  if ($ instanceof Ok) {
    let paths = $[0];
    return [
      new Model(
        model.source,
        model.code_open,
        "",
        model.shape_slider,
        model.speed,
        model.paused,
        model.library,
        model.menu_key,
      ),
      $effect.from((_) => { return render_paths(paths); }),
    ];
  } else {
    let msg = $[0];
    return [
      new Model(
        model.source,
        model.code_open,
        msg,
        model.shape_slider,
        model.speed,
        model.paused,
        model.library,
        model.menu_key,
      ),
      $effect.none(),
    ];
  }
}

function persist(library) {
  return $effect.from((_) => { return $data.save_library(library); });
}

function parse_rate(raw) {
  let $ = $float.parse(raw);
  if ($ instanceof Ok) {
    return $;
  } else {
    let $1 = $int.parse(raw);
    if ($1 instanceof Ok) {
      let n = $1[0];
      return new Ok($int.to_float(n));
    } else {
      return $1;
    }
  }
}

function open_drawing(model, name) {
  let $ = name === model.library.open;
  if ($) {
    return [model, $effect.none()];
  } else {
    let $1 = $data.drawing_source(model.library, name);
    if ($1 instanceof Ok) {
      let source = $1[0];
      let library = $data.set_open(model.library, name);
      let model$1 = new Model(
        source,
        model.code_open,
        model.output,
        model.shape_slider,
        model.speed,
        model.paused,
        library,
        model.menu_key,
      );
      let $2 = evaluated(model$1, source);
      let model$2 = $2[0];
      let draw = $2[1];
      return [
        model$2,
        $effect.batch(
          listPrepend(
            persist(library),
            listPrepend(
              $editor.mount(source, (var0) => { return new SetCode(var0); }),
              listPrepend(draw, $List$Empty$const),
            ),
          ),
        ),
      ];
    } else {
      return [model, $effect.none()];
    }
  }
}

export function update(model, msg) {
  if (msg instanceof SetCode) {
    let text = msg[0];
    let library = $data.write_open_source(model.library, text);
    let model$1 = new Model(
      text,
      model.code_open,
      model.output,
      model.shape_slider,
      model.speed,
      model.paused,
      library,
      model.menu_key,
    );
    let $ = evaluated(model$1, text);
    let model$2 = $[0];
    let draw = $[1];
    return [
      model$2,
      $effect.batch(
        listPrepend(persist(library), listPrepend(draw, $List$Empty$const)),
      ),
    ];
  } else if (msg instanceof ToggleCode) {
    return [
      new Model(
        model.source,
        !model.code_open,
        model.output,
        model.shape_slider,
        model.speed,
        model.paused,
        model.library,
        model.menu_key,
      ),
      $effect.none(),
    ];
  } else if (msg instanceof SetShape) {
    let raw = msg[0];
    let $ = $int.parse(raw);
    if ($ instanceof Ok) {
      let n = $[0];
      let model$1 = new Model(
        model.source,
        model.code_open,
        model.output,
        n,
        model.speed,
        model.paused,
        model.library,
        model.menu_key,
      );
      return evaluated(model$1, model$1.source);
    } else {
      return [model, $effect.none()];
    }
  } else if (msg instanceof SetSpeed) {
    let raw = msg[0];
    let $ = parse_rate(raw);
    if ($ instanceof Ok) {
      let rate = $[0];
      return [
        new Model(
          model.source,
          model.code_open,
          model.output,
          model.shape_slider,
          rate,
          rate === 0.0,
          model.library,
          model.menu_key,
        ),
        $effect.from((_) => { return $render.set_speed(rate); }),
      ];
    } else {
      return [model, $effect.none()];
    }
  } else if (msg instanceof SelectDrawing) {
    let name = msg[0];
    let $ = name === "";
    if ($) {
      return [
        model,
        $effect.from(
          (dispatch) => {
            return dispatch(new CreateDrawing($data.prompt_drawing_name()));
          },
        ),
      ];
    } else {
      return open_drawing(model, name);
    }
  } else if (msg instanceof CreateDrawing) {
    let raw = msg[0];
    let $ = $string.trim(raw) === "";
    if ($) {
      return [
        new Model(
          model.source,
          model.code_open,
          model.output,
          model.shape_slider,
          model.speed,
          model.paused,
          model.library,
          model.menu_key + 1,
        ),
        $effect.none(),
      ];
    } else {
      let library = $data.add_drawing(model.library, raw, new_drawing_source);
      let model$1 = new Model(
        new_drawing_source,
        model.code_open,
        model.output,
        model.shape_slider,
        model.speed,
        model.paused,
        library,
        model.menu_key + 1,
      );
      let $1 = evaluated(model$1, new_drawing_source);
      let model$2 = $1[0];
      let draw = $1[1];
      return [
        model$2,
        $effect.batch(
          listPrepend(
            persist(library),
            listPrepend(
              $editor.mount(
                new_drawing_source,
                (var0) => { return new SetCode(var0); },
              ),
              listPrepend(draw, $List$Empty$const),
            ),
          ),
        ),
      ];
    }
  } else if (msg instanceof Play) {
    let _block;
    let $ = model.speed === 0.0;
    if ($) {
      _block = normal_speed;
    } else {
      _block = model.speed;
    }
    let rate = _block;
    return [
      new Model(
        model.source,
        model.code_open,
        model.output,
        model.shape_slider,
        rate,
        false,
        model.library,
        model.menu_key,
      ),
      $effect.from((_) => { return $render.set_speed(rate); }),
    ];
  } else if (msg instanceof Pause) {
    return [
      new Model(
        model.source,
        model.code_open,
        model.output,
        model.shape_slider,
        model.speed,
        true,
        model.library,
        model.menu_key,
      ),
      $effect.from((_) => { return $render.set_speed(0.0); }),
    ];
  } else {
    return [model, $effect.from((_) => { return $render.reset_clock(); })];
  }
}

function control_button(label, title, active, msg) {
  let _block;
  if (active) {
    _block = "icon-btn is-active";
  } else {
    _block = "icon-btn";
  }
  let class$ = _block;
  return $html.button(
    listPrepend(
      $attr.class$(class$),
      listPrepend(
        $attr.attribute("title", title),
        listPrepend(
          $attr.attribute("type", "button"),
          listPrepend($event.on_click(msg), $List$Empty$const),
        ),
      ),
    ),
    listPrepend($html.text(label), $List$Empty$const),
  );
}

function slider(label, value, min, max, step, test_id, on_value) {
  return $html.label(
    listPrepend($attr.class$("control-field"), $List$Empty$const),
    listPrepend(
      $html.span(
        $List$Empty$const,
        listPrepend($html.text(label), $List$Empty$const),
      ),
      listPrepend(
        $html.input(
          listPrepend(
            $attr.type_("range"),
            listPrepend(
              $attr.min(min),
              listPrepend(
                $attr.max(max),
                listPrepend(
                  $attr.step(step),
                  listPrepend(
                    $attr.value(value),
                    listPrepend(
                      $attr.attribute("data-test-id", test_id),
                      listPrepend(
                        $event.on_input(on_value),
                        listPrepend(
                          $event.on_change(on_value),
                          $List$Empty$const,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        $List$Empty$const,
      ),
    ),
  );
}

function drawing_select(model) {
  let drawings = $list.map(
    model.library.drawings,
    (drawing) => {
      return $html.option(
        listPrepend(
          $attr.value(drawing.name),
          listPrepend(
            $attr.selected(drawing.name === model.library.open),
            $List$Empty$const,
          ),
        ),
        drawing.name,
      );
    },
  );
  return $html.select(
    listPrepend(
      $attr.class$("drawing-select"),
      listPrepend(
        $attr.attribute("data-test-id", "drawing-select"),
        listPrepend(
          $attr.value(model.library.open),
          listPrepend(
            $event.on_change((var0) => { return new SelectDrawing(var0); }),
            $List$Empty$const,
          ),
        ),
      ),
    ),
    $list.append(
      drawings,
      listPrepend(
        $html.option(
          listPrepend($attr.value(""), $List$Empty$const),
          "New drawing…",
        ),
        $List$Empty$const,
      ),
    ),
  );
}

function view_drawing_menu(model) {
  return $html.label(
    listPrepend($attr.class$("control-field drawing-field"), $List$Empty$const),
    listPrepend(
      $html.span(
        $List$Empty$const,
        listPrepend($html.text("Drawing"), $List$Empty$const),
      ),
      listPrepend(
        $keyed.element(
          "div",
          $List$Empty$const,
          listPrepend(
            [$int.to_string(model.menu_key), drawing_select(model)],
            $List$Empty$const,
          ),
        ),
        $List$Empty$const,
      ),
    ),
  );
}

function view_controls(model) {
  return $html.div(
    listPrepend($attr.class$("control-panel"), $List$Empty$const),
    listPrepend(
      $html.p(
        listPrepend($attr.class$("turn-hint"), $List$Empty$const),
        listPrepend(
          $html.text("Drag to turn the sheet. Scroll to move in or out."),
          $List$Empty$const,
        ),
      ),
      listPrepend(
        view_drawing_menu(model),
        listPrepend(
          slider(
            "Shape " + $int.to_string(model.shape_slider),
            $int.to_string(model.shape_slider),
            $int.to_string(shape_min),
            $int.to_string(shape_max),
            "1",
            "shape-slider",
            (var0) => { return new SetShape(var0); },
          ),
          listPrepend(
            slider(
              "Speed " + $float.to_string(model.speed),
              $float.to_string(model.speed),
              $float.to_string(speed_min),
              $float.to_string(speed_max),
              "0.1",
              "speed-slider",
              (var0) => { return new SetSpeed(var0); },
            ),
            listPrepend(
              $html.div(
                listPrepend($attr.class$("control-actions"), $List$Empty$const),
                listPrepend(
                  control_button(
                    "Play",
                    "Play from the current time",
                    !model.paused,
                    Msg$Play$const,
                  ),
                  listPrepend(
                    control_button(
                      "Pause",
                      "Pause the animation",
                      model.paused,
                      Msg$Pause$const,
                    ),
                    listPrepend(
                      control_button(
                        "Reset",
                        "Restart the animation from the beginning",
                        false,
                        Msg$Reset$const,
                      ),
                      $List$Empty$const,
                    ),
                  ),
                ),
              ),
              $List$Empty$const,
            ),
          ),
        ),
      ),
    ),
  );
}

function view_error(model) {
  let $ = model.output;
  if ($ === "") {
    return $element.none();
  } else {
    let message = $;
    return $html.pre(
      listPrepend(
        $attr.class$("draw-error"),
        listPrepend($attr.attribute("role", "status"), $List$Empty$const),
      ),
      listPrepend($html.text(message), $List$Empty$const),
    );
  }
}

function view_reveal_code(model) {
  let $ = model.code_open;
  if ($) {
    return $element.none();
  } else {
    return $html.button(
      listPrepend(
        $attr.class$("icon-btn reveal-code"),
        listPrepend(
          $attr.attribute("type", "button"),
          listPrepend(
            $attr.attribute("title", "Show code"),
            listPrepend(
              $event.on_click(Msg$ToggleCode$const),
              $List$Empty$const,
            ),
          ),
        ),
      ),
      listPrepend($html.text("Code"), $List$Empty$const),
    );
  }
}

function view_anim(model) {
  return $html.div(
    listPrepend($attr.class$("anim-col"), $List$Empty$const),
    listPrepend(
      $html.div(
        listPrepend($attr.class$("canvas-area"), $List$Empty$const),
        listPrepend(
          view_reveal_code(model),
          listPrepend(
            view_error(model),
            listPrepend(
              $html.canvas(
                listPrepend(
                  $attr.id("animation-canvas"),
                  listPrepend(
                    $attr.class$("canvas"),
                    listPrepend(
                      $attr.attribute("tabindex", "0"),
                      listPrepend(
                        $attr.attribute("aria-label", "Drawing"),
                        listPrepend(
                          $attr.attribute("aria-describedby", "drawing-help"),
                          $List$Empty$const,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              listPrepend(
                $html.p(
                  listPrepend(
                    $attr.id("drawing-help"),
                    listPrepend(
                      $attr.class$("visually-hidden"),
                      $List$Empty$const,
                    ),
                  ),
                  listPrepend(
                    $html.text(
                      "Drag to turn, scroll to come closer, right-drag to slide, Home or double-click to restore the view.",
                    ),
                    $List$Empty$const,
                  ),
                ),
                $List$Empty$const,
              ),
            ),
          ),
        ),
      ),
      listPrepend(view_controls(model), $List$Empty$const),
    ),
  );
}

export function view(model) {
  let _block;
  let $ = model.code_open;
  if ($) {
    _block = "app";
  } else {
    _block = "app code-hidden";
  }
  let app_class = _block;
  return $html.div(
    listPrepend($attr.class$(app_class), $List$Empty$const),
    listPrepend(
      $html.div(
        listPrepend($attr.class$("code-col"), $List$Empty$const),
        listPrepend($editor.view_panel(Msg$ToggleCode$const), $List$Empty$const),
      ),
      listPrepend(view_anim(model), $List$Empty$const),
    ),
  );
}

export function main() {
  let app = $lustre.application(init, update, view);
  let $ = $lustre.start(app, "#app", undefined);
  if (!($ instanceof Ok)) {
    throw makeError(
      "let_assert",
      FILEPATH,
      "app",
      477,
      "main",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 14434,
        end: 14483,
        pattern_start: 14445,
        pattern_end: 14450
      }
    )
  }
  return undefined;
}
