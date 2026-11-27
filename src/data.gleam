//// The library of saved drawings. A drawing is a name and the source of its draw
//// function. The whole library, including which drawing is open, is stored as one
//// JSON string in localStorage so a reload restores every drawing exactly.

import examples
import gleam/dynamic/decode
import gleam/int
import gleam/json
import gleam/list
import gleam/string

// ── localStorage (data_ffi.mjs) ───────────────────────────────────────────────

/// The string stored in localStorage under key, or an Error if there isn't one.
@external(javascript, "./data_ffi.mjs", "storageGet")
pub fn storage_get(key: String) -> Result(String, Nil)

/// Store value in localStorage under key, replacing anything already there. If that
/// isn't possible, this logs the reason to the browser console.
@external(javascript, "./data_ffi.mjs", "storageSet")
pub fn storage_set(key: String, value: String) -> Nil

// ── The new-drawing prompt (data_ffi.mjs) ─────────────────────────────────────

/// Prompt the user to name a new drawing; "" (empty string) means they
/// cancelled or left it blank.
@external(javascript, "./data_ffi.mjs", "promptDrawingName")
pub fn prompt_drawing_name() -> String

// ── The saved library ─────────────────────────────────────────────────────────

const storage_key = "animator-library"

pub type Drawing {
  Drawing(name: String, source: String)
}

pub type Library {
  Library(drawings: List(Drawing), open: String)
}

/// The drawings a browser with nothing saved starts from, in `examples.all` order.
pub fn examples_library() -> Library {
  case
    list.map(examples.all, fn(pair) {
      let #(name, source) = pair
      Drawing(name: name, source: source)
    })
  {
    [] -> Library(drawings: [], open: "")
    [first, ..] as drawings -> Library(drawings: drawings, open: first.name)
  }
}

/// The library last saved in this browser, or the built-in examples when there
/// isn't one (or it can't be read).
pub fn load_library() -> Library {
  case storage_get(storage_key) {
    Error(Nil) -> examples_library()
    Ok(stored) ->
      case json.parse(stored, library_decoder()) {
        Ok(library) ->
          case normalize(library) {
            Ok(library) -> add_missing_examples(library)
            Error(Nil) -> examples_library()
          }
        Error(_) -> examples_library()
      }
  }
}

// Append built-in drawings whose names are not already stored. Sources that
// are already saved, and which drawing is open, stay as they were.
fn add_missing_examples(library: Library) -> Library {
  list.fold(examples.all, library, fn(lib, pair) {
    let #(name, source) = pair
    let present = list.any(lib.drawings, fn(drawing) { drawing.name == name })
    case present {
      True -> lib
      False ->
        Library(
          ..lib,
          drawings: list.append(lib.drawings, [Drawing(name, source)]),
        )
    }
  })
}

/// Replace whatever library is stored. One key holds every drawing and which
/// one is open.
pub fn save_library(library: Library) -> Nil {
  storage_set(storage_key, encode_library(library))
}

/// The source of the drawing that is open, if it is still in the library.
pub fn open_source(library: Library) -> String {
  case drawing_source(library, library.open) {
    Ok(source) -> source
    Error(Nil) -> ""
  }
}

/// The source saved under name.
pub fn drawing_source(library: Library, name: String) -> Result(String, Nil) {
  case list.find(library.drawings, fn(drawing) { drawing.name == name }) {
    Ok(drawing) -> Ok(drawing.source)
    Error(Nil) -> Error(Nil)
  }
}

/// Remember which drawing is open. The caller checks that name is in the library.
pub fn set_open(library: Library, name: String) -> Library {
  Library(..library, open: name)
}

/// Replace the open drawing's source, leaving every other drawing as it is.
pub fn write_open_source(library: Library, source: String) -> Library {
  let drawings =
    list.map(library.drawings, fn(drawing) {
      case drawing.name == library.open {
        True -> Drawing(..drawing, source: source)
        False -> drawing
      }
    })
  Library(..library, drawings: drawings)
}

/// Append a drawing and make it the open one. A name that is already used gets
/// a numeric suffix, so every option value stays unique. An empty name leaves
/// the library unchanged.
pub fn add_drawing(library: Library, name: String, source: String) -> Library {
  let name = string.trim(name)
  case name == "" {
    True -> library
    False -> {
      let name = unique_name(name, library.drawings, name, 2)
      Library(
        drawings: list.append(library.drawings, [Drawing(name, source)]),
        open: name,
      )
    }
  }
}

fn unique_name(
  base: String,
  drawings: List(Drawing),
  candidate: String,
  next: Int,
) -> String {
  case list.find(drawings, fn(drawing) { drawing.name == candidate }) {
    Error(Nil) -> candidate
    Ok(_) ->
      unique_name(base, drawings, base <> " " <> int.to_string(next), next + 1)
  }
}

// Drop unnamed drawings, and point `open` at a drawing that exists.
fn normalize(library: Library) -> Result(Library, Nil) {
  let drawings =
    list.filter(library.drawings, fn(drawing) { drawing.name != "" })
  case drawings {
    [] -> Error(Nil)
    [first, ..] -> {
      let open = case
        list.find(drawings, fn(drawing) { drawing.name == library.open })
      {
        Ok(drawing) -> drawing.name
        Error(Nil) -> first.name
      }
      Ok(Library(drawings: drawings, open: open))
    }
  }
}

fn encode_library(library: Library) -> String {
  json.object([
    #("open", json.string(library.open)),
    #(
      "drawings",
      json.array(library.drawings, fn(drawing) {
        json.object([
          #("name", json.string(drawing.name)),
          #("source", json.string(drawing.source)),
        ])
      }),
    ),
  ])
  |> json.to_string
}

fn library_decoder() -> decode.Decoder(Library) {
  use open <- decode.field("open", decode.string)
  use drawings <- decode.field("drawings", decode.list(drawing_decoder()))
  decode.success(Library(drawings: drawings, open: open))
}

fn drawing_decoder() -> decode.Decoder(Drawing) {
  use name <- decode.field("name", decode.string)
  use source <- decode.field("source", decode.string)
  decode.success(Drawing(name: name, source: source))
}
