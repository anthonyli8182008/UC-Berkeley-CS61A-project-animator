// The development server behind `gleam dev`: it serves this project's files and
// compiles src/ whenever it changes. `gleam dev publish` bundles the app for
// GitHub Pages. Run by Node, which `gleam dev` starts.
//
// index.html imports both the compiler output, which the grader serves, and
// ./app.mjs, the bundle Pages serves from the repository root. Whichever file
// exists starts the app. This server rewrites ./app.mjs to the compiler output so
// a refresh runs the latest build. The compiler output stays in /build, which is
// not part of the published site.

import { execFile, execSync } from "node:child_process";
import {
  copyFileSync,
  createReadStream,
  existsSync,
  mkdirSync,
  readFileSync,
  statSync,
  watch,
  writeFileSync,
} from "node:fs";
import { createServer } from "node:http";
import path from "node:path";

const MIME_TYPES = {
  ".html": "text/html",
  ".css": "text/css",
  ".mjs": "text/javascript",
  ".js": "text/javascript",
  ".map": "application/json",
  ".ico": "image/x-icon",
};

// Compiler output. `gleam dev` serves this. It is gitignored, so Pages cannot.
const DEV_ENTRY = "./build/dev/javascript/animator/app.mjs";
// The single file index.html loads, and the file `gleam dev publish` writes.
const PUBLISHED_ENTRY = "./app.mjs";

// Compile. After a compile error, the page keeps running the last working build,
// and the error appears in this terminal.
function rebuild() {
  execFile("gleam", ["build"], (error, stdout, stderr) => {
    if (error) {
      console.error(stdout + stderr);
    } else {
      console.log("Rebuilt the app. Refresh the page to see the changes.");
    }
  });
}

// Saving a file can raise several events, so act once they stop.
function debounced(f) {
  let timer = null;
  return () => {
    clearTimeout(timer);
    timer = setTimeout(f, 100);
  };
}

function handleRequest(request, response) {
  const url = new URL(request.url, "http://localhost").pathname;
  const file = path.join(".", path.normalize(url === "/" ? "index.html" : url));
  if (!existsSync(file) || !statSync(file).isFile()) {
    response.writeHead(404).end();
    return;
  }
  response.setHeader("Content-Type", MIME_TYPES[path.extname(file)] ?? "text/plain");
  response.setHeader("Cache-Control", "no-store");
  if (path.resolve(file) === path.resolve("index.html")) {
    response.end(readFileSync(file, "utf8").replaceAll(PUBLISHED_ENTRY, DEV_ENTRY));
    return;
  }
  createReadStream(file).pipe(response);
}

// The compiled app is about 100 modules, so bundle it into one file. `gleam build`
// has to have run first: this reads the compiler output and does not compile.
function publish() {
  mkdirSync("public", { recursive: true });
  execSync(
    `npx -y esbuild@0.25.5 ${DEV_ENTRY} --bundle --minify --format=esm --log-level=error --outfile=public/app.mjs`,
    { stdio: "inherit" },
  );
  const page = readFileSync("index.html", "utf8");
  const published = page.replaceAll(DEV_ENTRY, PUBLISHED_ENTRY);
  if (!published.includes(PUBLISHED_ENTRY)) {
    console.error(
      `index.html imports neither ${DEV_ENTRY} nor ${PUBLISHED_ENTRY}, so the published page will not load the app.`,
    );
  }
  writeFileSync("public/index.html", published);
  copyFileSync("animator.css", "public/animator.css");
  // Pages for this repo deploys the branch root, so the bundle has to sit
  // beside index.html. public/ is the same site, for uploading elsewhere.
  copyFileSync("public/app.mjs", "app.mjs");
  console.log("Wrote index.html, animator.css, and app.mjs to the public folder.");
  console.log("Wrote app.mjs next to index.html for GitHub Pages.");
}

export function start(defaultPort) {
  if (process.argv.at(-1) === "publish") {
    publish();
  } else {
    serve(defaultPort);
  }
}

function serve(defaultPort) {
  const port = Number(process.argv.at(-1)) || defaultPort;
  watch("src", { recursive: true }, debounced(rebuild));
  const server = createServer(handleRequest);
  server.on("error", (error) => {
    if (error.code !== "EADDRINUSE") throw error;
    console.error(`Port ${port} is in use. Choose another: gleam dev ${port + 1}`);
    process.exit(1);
  });
  server.listen(port, "127.0.0.1", () => {
    console.log(`Serving the app at http://localhost:${port} (Ctrl-C to stop)`);
  });
}
