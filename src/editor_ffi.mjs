// The code editor (CodeMirror 6).
//
// The draw-function editor is a real CodeMirror 6 instance rather than a plain
// <textarea>, giving us automatic indentation, matching-bracket highlighting,
// bracket auto-closing, and Gleam syntax highlighting. Lustre renders only an
// empty `unsafe_raw_html` mount node (#code-editor) and never re-patches it
// (its inner_html stays ""), so the CodeMirror DOM we inject survives re-renders.
// A re-render can still replace the node, such as when an element is added before
// it or the panel leaves the view and returns, so reattachEditor moves the editor
// into the new one.
//
// CodeMirror comes from codemirror_vendor.mjs, a pre-built bundle of @codemirror/view,
// state, commands, language, autocomplete and @lezer/highlight (version 6) kept in
// this folder, so the editor needs no network. It is loaded when the editor first
// opens, so the pane is blank for a moment on first load.
//
// To rebuild the bundle, in an empty folder run `npm install @codemirror/view
// @codemirror/state @codemirror/commands @codemirror/language @codemirror/autocomplete
// @lezer/highlight esbuild`, put these lines in entry.mjs:
//   export * as view from "@codemirror/view";  (and likewise state, commands,
//   language, autocomplete, and highlight from "@lezer/highlight")
// and run `npx esbuild entry.mjs --bundle --minify --format=esm --legal-comments=none
// --outfile=codemirror_vendor.mjs`.

let cmView = null; // the live EditorView, or null when no editor is mounted
let cmOnChange = null; // Gleam callback: receives the document text on every edit
let cmModulePromise = null; // cached import of the CodeMirror bundle
let cmObserver = null; // watches the page for a replaced mount node (see reattachEditor)
let pendingFault = ""; // the diagnostic to show once the editor exists
let faultDispatch = null; // applies pendingFault to the live editor

// A white wave under the fault. It sits in the line's padding, on the black
// ground, so it stays visible under a light token. Contrast is in
// docs/research/code-color.md.
function faultWave() {
  const svg =
    `<svg xmlns="http://www.w3.org/2000/svg" width="6" height="3" viewBox="0 0 6 3">` +
    `<path d="M0 2.2 Q1.5 0.4 3 2.2 T6 2.2" fill="none" stroke="#ffffff" stroke-width="0.9"/>` +
    `</svg>`;
  return `url("data:image/svg+xml,${encodeURIComponent(svg)}")`;
}

// Lezer highlight-tag → token-name mapping for our hand-written Gleam tokenizer.
// (The grammar itself is small enough that a StreamLanguage tokenizer is simpler
// than pulling in a full Lezer grammar; the heavy lifting — highlighting,
// indentation, bracket matching — is all CodeMirror's.)
function defineGleam(StreamLanguage) {
  const keywords = new Set([
    "fn", "case", "let", "const", "import", "use", "type", "pub", "as", "if",
    "todo", "panic", "assert",
  ]);
  return StreamLanguage.define({
    token(stream) {
      if (stream.eatSpace()) return null;
      if (stream.match(/^\/\/.*/)) return "comment";
      if (stream.match(/^"(?:[^"\\]|\\.)*"?/)) return "string";
      if (stream.match(/^[0-9]+\.[0-9]+/) || stream.match(/^[0-9]+/)) return "number";
      if (stream.match(/^(True|False|Nil|Ok|Error)\b/)) return "atom";
      const word = stream.match(/^[A-Za-z_][A-Za-z0-9_]*/);
      if (word) {
        if (keywords.has(word[0])) return "keyword";
        if (/^[A-Z]/.test(word[0])) return "typeName"; // Point, Path, ...
        return "variableName";
      }
      if (stream.match(/^(\+\.|-\.|\*\.|\/\.|<=\.|>=\.|<\.|>\.|==|!=|->|<-|\|>|=)/))
        return "operator";
      stream.next();
      return null;
    },
    languageData: { commentTokens: { line: "//" } },
  });
}

function loadCodeMirror() {
  if (cmModulePromise) return cmModulePromise;
  // The bundle is a local file, so the editor works offline and when a CDN is
  // slow or blocked, as it can be in a grader's browser.
  cmModulePromise = import("./codemirror_vendor.mjs").then((cm) => {
    const { view, state, commands, language, autocomplete, highlight } = cm;
    const { tags: t } = highlight;
    const ink = "#e8e8e8";
    // Language words, shape names, and literals. Names and operators stay ink.
    // The ratios on #000000 and on the active line #161616 are in
    // docs/research/code-color.md.
    const grammar = "#9dc1ff";
    const shape = "#f0c48a";
    const literal = "#d4c2f5";
    const theme = view.EditorView.theme(
      {
        "&": { color: ink, backgroundColor: "#000000", height: "100%" },
        ".cm-content": {
          fontFamily:
            'ui-monospace, "Cascadia Mono", "Segoe UI Mono", Consolas, monospace',
          fontSize: "13px",
          padding: "16px 0",
          caretColor: ink,
        },
        ".cm-gutters": {
          backgroundColor: "#000000",
          color: ink,
          border: "none",
          fontFamily:
            'ui-monospace, "Cascadia Mono", "Segoe UI Mono", Consolas, monospace',
          fontSize: "13px",
        },
        ".cm-activeLine": { backgroundColor: "#161616" },
        ".cm-activeLineGutter": { backgroundColor: "#161616" },
        "&.cm-focused .cm-matchingBracket": { backgroundColor: "#242424" },
        ".cm-scroller": {
          overflow: "auto",
          outline: "none",
          scrollbarColor: "#9a9a9a #000000",
        },
        // The page draws the ring on keyboard focus. This replaces the old
        // 1px #6a6aaa outline, including for a click, which shows no ring.
        "&.cm-focused": { outline: "none" },
        "&:has(:focus-visible)": {
          outline: "2px solid #ffffff",
          outlineOffset: "2px",
        },
        ".cm-fault": {
          backgroundImage: faultWave(),
          backgroundRepeat: "repeat-x",
          backgroundPosition: "left bottom",
          paddingBottom: "2px",
        },
        ".cm-fault-tip": {
          color: ink,
          fontFamily: 'system-ui, "Segoe UI", sans-serif',
          fontSize: "13px",
          fontWeight: "400",
          fontStyle: "normal",
          lineHeight: "1.45",
          padding: "1px 12px 8px 0",
          whiteSpace: "pre-wrap",
          overflowWrap: "anywhere",
        },
      },
      { dark: true },
    );
    const highlightStyle = language.HighlightStyle.define([
      { tag: t.keyword, color: grammar },
      { tag: [t.atom, t.bool, t.null], color: grammar },
      { tag: t.comment, color: "#9a9a9a", fontStyle: "italic" },
      { tag: [t.string, t.number], color: literal },
      { tag: t.typeName, color: shape },
      { tag: t.variableName, color: ink },
      { tag: t.operator, color: ink },
    ]);

    class FaultTip extends view.WidgetType {
      constructor(text) {
        super();
        this.text = text;
      }
      eq(other) {
        return other.text === this.text;
      }
      ignoreEvent() {
        return true;
      }
      toDOM() {
        const node = document.createElement("div");
        node.className = "cm-fault-tip";
        node.textContent = this.text;
        return node;
      }
    }

    const setFaultEffect = state.StateEffect.define();
    const faultField = state.StateField.define({
      create() {
        return view.Decoration.none;
      },
      update(deco, tr) {
        for (const effect of tr.effects) {
          if (effect.is(setFaultEffect)) return effect.value;
        }
        if (tr.docChanged) return deco.map(tr.changes);
        return deco;
      },
      provide: (field) => view.EditorView.decorations.from(field),
    });

    function decorationsFor(editorState, message) {
      if (!message) return view.Decoration.none;
      const doc = editorState.doc;
      const namedLine = lineOf(message);
      const lineNo =
        namedLine >= 1 && namedLine <= doc.lines ? namedLine : 1;
      const line = doc.line(lineNo);
      const ranges = [];
      if (namedLine >= 1 && namedLine <= doc.lines) {
        const token = tokenIn(message);
        const span = (token && locate(line.text, token)) || trimmedSpan(line.text);
        if (span && span[1] > span[0]) {
          ranges.push(
            view.Decoration.mark({ class: "cm-fault" }).range(
              line.from + span[0],
              line.from + span[1],
            ),
          );
        }
      }
      ranges.push(
        view.Decoration.widget({
          widget: new FaultTip(message),
          block: true,
          side: 1,
        }).range(line.to),
      );
      return view.Decoration.set(ranges, true);
    }

    faultDispatch = (message) => {
      if (!cmView) return;
      cmView.dispatch({
        effects: setFaultEffect.of(decorationsFor(cmView.state, message)),
      });
    };
    const gleam = defineGleam(language.StreamLanguage);

    function create(parent, doc, onChange) {
      const updateListener = view.EditorView.updateListener.of((u) => {
        if (u.docChanged) onChange(u.state.doc.toString());
      });
      const startState = state.EditorState.create({
        doc,
        extensions: [
          view.lineNumbers(),
          view.highlightActiveLine(),
          view.highlightActiveLineGutter(),
          commands.history(),
          view.drawSelection(),
          language.indentOnInput(),
          language.indentUnit.of("  "),
          language.bracketMatching(),
          autocomplete.closeBrackets(),
          language.syntaxHighlighting(highlightStyle),
          gleam,
          view.keymap.of([
            // Runs only while the editor is focused, so Escape elsewhere is left alone.
            {
              key: "Escape",
              run(view) {
                view.contentDOM.blur();
                return true;
              },
            },
            ...autocomplete.closeBracketsKeymap,
            ...commands.defaultKeymap,
            ...commands.historyKeymap,
            commands.indentWithTab,
          ]),
          theme,
          faultField,
          view.EditorView.lineWrapping,
          updateListener,
        ],
      });
      const editor = new view.EditorView({ state: startState, parent });
      if (pendingFault) {
        editor.dispatch({
          effects: setFaultEffect.of(decorationsFor(editor.state, pendingFault)),
        });
      }
      return editor;
    }

    return { create };
  });
  return cmModulePromise;
}

// Resolve once an element with `id` exists, polling on animation frames, or with
// null after `maxFrames` tries (so a closed editor doesn't wait forever).
function waitForElement(id, maxFrames) {
  return new Promise((resolve) => {
    let tries = 0;
    const check = () => {
      const el = document.getElementById(id);
      if (el) return resolve(el);
      if (tries++ >= maxFrames) return resolve(null);
      requestAnimationFrame(check);
    };
    check();
  });
}

// If a re-render removed the live editor along with its mount node, move it into the
// new node, keeping its text and undo history. Removing a focused element leaves the
// focus on the page's body, so give it back to the editor from there.
function reattachEditor() {
  if (!cmView || cmView.dom.isConnected) return;
  const el = document.getElementById("code-editor");
  if (!el) return; // the panel is out of the view for now
  el.replaceChildren(cmView.dom);
  cmView.requestMeasure();
  if (document.activeElement === document.body) cmView.focus();
}

// " on line 4" is how every located diagnostic ends.
function lineOf(message) {
  const match = / on line (\d+)$/.exec(message);
  return match ? Number(match[1]) : 0;
}

// The word or symbol the diagnostic names, when it names one.
function tokenIn(message) {
  const body = message.replace(/ on line \d+$/, "");
  if (body === "Unexpected end of input") return null;
  const patterns = [
    /^unknown variable: (\S+)$/,
    /^no function (\S+) that takes /,
    /^Duplicate function name: (\S+)$/,
    /^Duplicate parameter name: (\S+)$/,
    /^Duplicate label: (\S+)$/,
    /^Duplicate variable name in pattern: (\S+)$/,
    /^Unexpected (\S+)$/,
  ];
  for (const pattern of patterns) {
    const match = pattern.exec(body);
    if (match) return match[1];
  }
  return null;
}

function locate(text, token) {
  if (/^[A-Za-z_][A-Za-z0-9_]*$/.test(token)) {
    const escaped = token.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    const match = new RegExp(
      "(^|[^A-Za-z0-9_])(" + escaped + ")(?![A-Za-z0-9_])",
    ).exec(text);
    if (!match) return null;
    const start = match.index + match[1].length;
    return [start, start + token.length];
  }
  const at = text.indexOf(token);
  if (at < 0) return null;
  return [at, at + token.length];
}

function trimmedSpan(text) {
  const match = /^(\s*)(\S(?:.*\S)?)/.exec(text);
  if (!match) return null;
  const start = match[1].length;
  return [start, start + match[2].length];
}

// Show message under the line it names, and underline the token it names
// when it names one. Otherwise underline the line's code. "" clears it.
export function setFault(message) {
  pendingFault = message || "";
  if (faultDispatch) faultDispatch(pendingFault);
}

export function mountEditor(initialText, onChange) {
  // Tear down any editor from a previous drawing first, so mounting is
  // self-contained: switching drawings just calls this again.
  if (cmView) {
    cmView.destroy();
    cmView = null;
  }
  cmOnChange = onChange;
  if (!cmObserver) {
    cmObserver = new MutationObserver(reattachEditor);
    cmObserver.observe(document.body, { childList: true, subtree: true });
  }
  // The mount effect can run before Lustre has committed the #code-editor
  // node to the DOM, so wait for it to appear before loading CodeMirror.
  waitForElement("code-editor", 120).then((mount) => {
    if (!mount) return; // editor closed before the node ever appeared
    loadCodeMirror()
      .then((CM) => {
        const el = document.getElementById("code-editor");
        if (!el) return; // editor was closed before CodeMirror finished loading
        el.innerHTML = "";
        cmView = CM.create(el, initialText, (t) => {
          if (cmOnChange) cmOnChange(t);
        });
      })
      .catch((e) => console.error("CodeMirror failed to load:", e));
  });
}
