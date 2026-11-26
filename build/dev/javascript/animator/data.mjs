//# sourceMappingURL=data.mjs.map
import * as $json from "../gleam_json/gleam/json.mjs";
import * as $decode from "../gleam_stdlib/gleam/dynamic/decode.mjs";
import * as $int from "../gleam_stdlib/gleam/int.mjs";
import * as $list from "../gleam_stdlib/gleam/list.mjs";
import * as $string from "../gleam_stdlib/gleam/string.mjs";
import {
  storageGet as storage_get,
  storageSet as storage_set,
  promptDrawingName as prompt_drawing_name,
} from "./data_ffi.mjs";
import * as $examples from "./examples.mjs";
import {
  Ok,
  Error,
  Empty as $Empty,
  List$Empty$const as $List$Empty$const,
  prepend as listPrepend,
  CustomType as $CustomType,
} from "./gleam.mjs";

export { prompt_drawing_name, storage_get, storage_set };

export class Drawing extends $CustomType {
  constructor(name, source) {
    super();
    this.name = name;
    this.source = source;
  }
}
export const Drawing$Drawing = (name, source) => new Drawing(name, source);
export const Drawing$isDrawing = (value) => value instanceof Drawing;
export const Drawing$Drawing$name = (value) => value.name;
export const Drawing$Drawing$0 = (value) => value.name;
export const Drawing$Drawing$source = (value) => value.source;
export const Drawing$Drawing$1 = (value) => value.source;

export class Library extends $CustomType {
  constructor(drawings, open) {
    super();
    this.drawings = drawings;
    this.open = open;
  }
}
export const Library$Library = (drawings, open) => new Library(drawings, open);
export const Library$isLibrary = (value) => value instanceof Library;
export const Library$Library$drawings = (value) => value.drawings;
export const Library$Library$0 = (value) => value.drawings;
export const Library$Library$open = (value) => value.open;
export const Library$Library$1 = (value) => value.open;

const storage_key = "animator-library";

/**
 * The drawings a browser with nothing saved starts from, in `examples.all` order.
 */
export function examples_library() {
  let $ = $list.map(
    $examples.all,
    (pair) => {
      let name = pair[0];
      let source = pair[1];
      return new Drawing(name, source);
    },
  );
  if ($ instanceof $Empty) {
    return new Library($List$Empty$const, "");
  } else {
    let drawings = $;
    let first = $.head;
    return new Library(drawings, first.name);
  }
}

function normalize(library) {
  let drawings = $list.filter(
    library.drawings,
    (drawing) => { return drawing.name !== ""; },
  );
  if (drawings instanceof $Empty) {
    return new Error(undefined);
  } else {
    let first = drawings.head;
    let _block;
    let $ = $list.find(
      drawings,
      (drawing) => { return drawing.name === library.open; },
    );
    if ($ instanceof Ok) {
      let drawing = $[0];
      _block = drawing.name;
    } else {
      _block = first.name;
    }
    let open = _block;
    return new Ok(new Library(drawings, open));
  }
}

function drawing_decoder() {
  return $decode.field(
    "name",
    $decode.string,
    (name) => {
      return $decode.field(
        "source",
        $decode.string,
        (source) => { return $decode.success(new Drawing(name, source)); },
      );
    },
  );
}

function library_decoder() {
  return $decode.field(
    "open",
    $decode.string,
    (open) => {
      return $decode.field(
        "drawings",
        $decode.list(drawing_decoder()),
        (drawings) => { return $decode.success(new Library(drawings, open)); },
      );
    },
  );
}

/**
 * The library last saved in this browser, or the built-in examples when there
 * isn't one (or it can't be read).
 */
export function load_library() {
  let $ = storage_get(storage_key);
  if ($ instanceof Ok) {
    let stored = $[0];
    let $1 = $json.parse(stored, library_decoder());
    if ($1 instanceof Ok) {
      let library = $1[0];
      let $2 = normalize(library);
      if ($2 instanceof Ok) {
        let library$1 = $2[0];
        return library$1;
      } else {
        return examples_library();
      }
    } else {
      return examples_library();
    }
  } else {
    return examples_library();
  }
}

function encode_library(library) {
  let _pipe = $json.object(
    listPrepend(
      ["open", $json.string(library.open)],
      listPrepend(
        [
          "drawings",
          $json.array(
            library.drawings,
            (drawing) => {
              return $json.object(
                listPrepend(
                  ["name", $json.string(drawing.name)],
                  listPrepend(
                    ["source", $json.string(drawing.source)],
                    $List$Empty$const,
                  ),
                ),
              );
            },
          ),
        ],
        $List$Empty$const,
      ),
    ),
  );
  return $json.to_string(_pipe);
}

/**
 * Replace whatever library is stored. One key holds every drawing and which
 * one is open.
 */
export function save_library(library) {
  return storage_set(storage_key, encode_library(library));
}

/**
 * The source saved under name.
 */
export function drawing_source(library, name) {
  let $ = $list.find(
    library.drawings,
    (drawing) => { return drawing.name === name; },
  );
  if ($ instanceof Ok) {
    let drawing = $[0];
    return new Ok(drawing.source);
  } else {
    return $;
  }
}

/**
 * The source of the drawing that is open, if it is still in the library.
 */
export function open_source(library) {
  let $ = drawing_source(library, library.open);
  if ($ instanceof Ok) {
    let source = $[0];
    return source;
  } else {
    return "";
  }
}

/**
 * Remember which drawing is open. The caller checks that name is in the library.
 */
export function set_open(library, name) {
  return new Library(library.drawings, name);
}

/**
 * Replace the open drawing's source, leaving every other drawing as it is.
 */
export function write_open_source(library, source) {
  let drawings = $list.map(
    library.drawings,
    (drawing) => {
      let $ = drawing.name === library.open;
      if ($) {
        return new Drawing(drawing.name, source);
      } else {
        return drawing;
      }
    },
  );
  return new Library(drawings, library.open);
}

function unique_name(loop$base, loop$drawings, loop$candidate, loop$next) {
  while (true) {
    let base = loop$base;
    let drawings = loop$drawings;
    let candidate = loop$candidate;
    let next = loop$next;
    let $ = $list.find(
      drawings,
      (drawing) => { return drawing.name === candidate; },
    );
    if ($ instanceof Ok) {
      loop$base = base;
      loop$drawings = drawings;
      loop$candidate = (base + " ") + $int.to_string(next);
      loop$next = next + 1;
    } else {
      return candidate;
    }
  }
}

/**
 * Append a drawing and make it the open one. A name that is already used gets
 * a numeric suffix, so every option value stays unique. An empty name leaves
 * the library unchanged.
 */
export function add_drawing(library, name, source) {
  let name$1 = $string.trim(name);
  let $ = name$1 === "";
  if ($) {
    return library;
  } else {
    let name$2 = unique_name(name$1, library.drawings, name$1, 2);
    return new Library(
      $list.append(
        library.drawings,
        listPrepend(new Drawing(name$2, source), $List$Empty$const),
      ),
      name$2,
    );
  }
}
