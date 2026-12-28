// Builds programs of the cases folder for browsers, and compares what they show in Node with what they should show.
// node tests/browser.js            the few that GitHub tests
// node tests/browser.js 1 3        part 1 of 3 of all of them
"use strict";
const fs = require("fs"), {spawnSync} = require("child_process");
const FEW = ["memory", "packed_tuples", "sort_numbers", "queues", "held_keys", "growing_front", "security", "bytes"];
// What browsers cannot do: tables need SQLite, a million calls inside each other, time zones, the names in a folder, lists of texts for C
const NOT = ["tables", "table_more", "table_queries", "table_without_id", "memory_tables", "deep_calls", "zones", "hex_numbers", "c_lists"];

if (process.argv[2] == "--run") {
  const {runProgram} = require("../compiler/web/web.js");
  const input = fs.existsSync(process.argv[4]) ? new Uint8Array(fs.readFileSync(process.argv[4])) : new Uint8Array(0);
  let given = false;
  const system = {
    wait(seconds) { if (seconds > 0) Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, seconds * 1000); },
    write(fd, bytes) { fs.writeSync(fd, bytes); },
    line() { if (given) return new Uint8Array(0); given = true; return input; },
    load(name) { try { return new Uint8Array(fs.readFileSync(name)); } catch { return null; } },
    save(name, bytes) { try { if (bytes) fs.writeFileSync(name, bytes); else fs.unlinkSync(name); } catch { } }
  };
  process.exitCode = runProgram(new WebAssembly.Module(fs.readFileSync(process.argv[3])), system, () => ({}), ["kurz"]);
} else {
  const kurz = fs.existsSync("kurz") ? "./kurz" : "./kurz.exe", [part, parts] = process.argv.slice(2).map(Number);
  let names = fs.readFileSync("tests/cases.txt", "utf8").split(/\r?\n/).filter(name => name && !NOT.includes(name));
  names = parts ? names.filter((_, i) => i % parts == part - 1) : FEW;
  let right = 0, wrong = 0;
  for (const name of names) {
    const path = `tests/cases/${name}`, wanted = fs.readFileSync(path + ".out", "utf8").replace(/\r\n/g, "\n");
    if (wanted.includes(".kurz, line ")) continue;               // a mistake in the program, which is found before it is built
    const built = spawnSync(kurz, ["build", path + ".kurz", "web"], {encoding: "utf8"});
    let shown = built.stdout + built.stderr;
    if (fs.existsSync(path + "-web/program.wasm")) {
      const run = spawnSync("node", [__filename, "--run", path + "-web/program.wasm", path + ".in"], {encoding: "utf8", timeout: 60000});
      shown = (run.stdout + run.stderr).replace(/\r\n/g, "\n") + (run.status ? `exit ${run.status}\n` : run.status === null ? "it did not end\n" : "");
    }
    fs.rmSync(path + "-web", {recursive: true, force: true});
    if (shown == wanted) { right++; continue; }
    wrong++;
    const is = shown.split("\n"), should = wanted.split("\n"), i = should.findIndex((line, i) => line != is[i]);
    console.log(`FAILED ${name} in a browser\n  line ${i + 1} is:        ${is[i]}\n  it should be: ${should[i]}`);
  }
  console.log(`${right} programs work in a browser, ${wrong} do not`);
  process.exitCode = wrong ? 1 : 0;
}
