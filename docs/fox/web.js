// Kurz programs in a browser. The page shows the window and takes the keys; the program runs in a worker, because a page
// itself may not wait. They share memory, which browsers only allow with two headers. sw.js adds them if the server does not.
"use strict";

const KEYS = ["left", "right", "up", "down", "space", "enter", "escape", "tab", "backspace", "delete", "home", "end", "page_up", "page_down", "shift", "ctrl", "alt",
  "f1", "f2", "f3", "f4", "f5", "f6", "f7", "f8", "f9", "f10", "f11", "f12", "click", "right_click", ...Array.from({length: 94}, (_, i) => String.fromCharCode(33 + i))];
// The shared numbers: how many events the page wrote and the program read, the mouse, the gamepad, answers, then the events
const WROTE = 0, READ = 1, MOVED_X = 2, MOVED_Y = 3, PAD = 4, STICKS = 5, ANSWER = 9, SHOWN = 10, TICK = 11, PAGE_WIDTH = 12, PAGE_HEIGHT = 13, EVENTS = 16, MOST = 256;
const SOUND_ROOM = 8192, SOUND_AHEAD = 3600;        // pairs of samples, 48000 a second: 0.075 seconds are ready
const LINE = (EVENTS + MOST * 3) * 4, LINE_SIZE = 65536;

// ---- What a program asks of its system (WASI). system: write(fd, bytes), line(), exit(code), load(name), save(name, bytes or null)
function systemOf(memory, system, given) {
  const view = () => new DataView(memory().buffer), bytes = () => new Uint8Array(memory().buffer);
  const text = (at, size) => new TextDecoder().decode(bytes().slice(at, at + size));
  const files = new Map(), open = new Map();
  let next = 4, typed = new Uint8Array(0);
  const fileOf = name => {
    name = name.replace(/^(\.?\/)+/, "");
    if (!files.has(name)) files.set(name, system.load(name));
    return [name, files.get(name)];
  };
  const parts = (at, count, each) => {
    let total = 0;
    for (let i = 0; i < count; i++) {
      const place = view().getUint32(at + i * 8, true), size = view().getUint32(at + i * 8 + 4, true), done = each(place, size);
      total += done;
      if (done < size) break;
    }
    return total;
  };
  const state = (at, size, kind) => {
    bytes().fill(0, at, at + 64);
    view().setUint8(at + 16, kind);
    view().setBigUint64(at + 24, 1n, true);
    view().setBigUint64(at + 32, BigInt(size), true);
    return 0;
  };
  const strings = given.map(part => new TextEncoder().encode(part + "\0"));
  const known = {
    args_sizes_get(count, size) { view().setUint32(count, strings.length, true); view().setUint32(size, strings.reduce((sum, part) => sum + part.length, 0), true); return 0; },
    args_get(list, at) { strings.forEach((part, i) => { view().setUint32(list + i * 4, at, true); bytes().set(part, at); at += part.length; }); return 0; },
    environ_sizes_get(count, size) { view().setUint32(count, 0, true); view().setUint32(size, 0, true); return 0; },
    environ_get() { return 0; },
    clock_res_get(id, to) { view().setBigUint64(to, 1000n, true); return 0; },
    clock_time_get(id, precision, to) { view().setBigUint64(to, BigInt(Math.round((id ? performance.now() : Date.now()) * 1e6)), true); return 0; },
    random_get(at, size) { for (let i = 0; i < size; i += 65536) { const part = new Uint8Array(Math.min(65536, size - i)); crypto.getRandomValues(part); bytes().set(part, at + i); } return 0; },
    proc_exit(code) { throw new Ended(code); },
    sched_yield() { return 0; },
    poll_oneoff(from, to, count, done) { system.wait(Number(view().getBigUint64(from + 24, true)) / 1e9); bytes().fill(0, to, to + 32 * count); view().setUint32(done, count, true); return 0; },
    fd_prestat_get(fd, to) { if (fd != 3) return 8; view().setUint32(to, 0, true); view().setUint32(to + 4, 1, true); return 0; },
    fd_prestat_dir_name(fd, at) { bytes()[at] = 46; return 0; },
    fd_fdstat_get(fd, to) { bytes().fill(0, to, to + 24); view().setUint8(to, fd < 3 ? 2 : fd == 3 ? 3 : 4); view().setBigUint64(to + 8, 0xffffffffn, true); view().setBigUint64(to + 16, 0xffffffffn, true); return fd < 4 || open.has(fd) ? 0 : 8; },
    fd_fdstat_set_flags() { return 0; },
    fd_filestat_get(fd, to) { return fd < 3 ? state(to, 0, 2) : open.has(fd) ? state(to, open.get(fd).data.length, 4) : 8; },
    path_filestat_get(fd, flags, at, size, to) { const [, data] = fileOf(text(at, size)); return data ? state(to, data.length, 4) : 44; },
    path_open(fd, follow, at, size, how, rights, more, mode, to) {
      let [name, data] = fileOf(text(at, size));
      if (!data && !(how & 1)) return 44;
      if (!data || how & 8) { data = new Uint8Array(0); files.set(name, data); }
      open.set(next, {name, data, at: 0, appends: !!(mode & 1), changed: !!(how & 9)});
      view().setUint32(to, next++, true);
      return 0;
    },
    fd_close(fd) { const file = open.get(fd); if (!file) return 8; if (file.changed) { files.set(file.name, file.data); system.save(file.name, file.data); } open.delete(fd); return 0; },
    fd_seek(fd, offset, from, to) { const file = open.get(fd); if (!file) return 70; file.at = Number(offset) + (from == 0 ? 0 : from == 1 ? file.at : file.data.length); view().setBigUint64(to, BigInt(file.at), true); return 0; },
    fd_read(fd, at, count, done) {
      const file = open.get(fd);
      if (!file && fd != 0) return 8;
      if (!file && !typed.length) typed = system.line() ?? typed;
      view().setUint32(done, parts(at, count, (place, size) => {
        const part = file ? file.data.subarray(file.at, file.at + size) : typed.subarray(0, size);
        bytes().set(part, place);
        if (file) file.at += part.length; else typed = typed.subarray(part.length);
        return part.length;
      }), true);
      return 0;
    },
    fd_write(fd, at, count, done) {
      const file = open.get(fd);
      if (!file && (fd < 1 || fd > 2)) return 8;
      view().setUint32(done, parts(at, count, (place, size) => {
        const part = bytes().slice(place, place + size);
        if (!file) system.write(fd, part);
        else {
          if (file.appends) file.at = file.data.length;
          if (file.at + size > file.data.length) { const more = new Uint8Array(file.at + size); more.set(file.data); file.data = more; }
          file.data.set(part, file.at);
          file.at += size;
          file.changed = true;
        }
        return size;
      }), true);
      return 0;
    },
    path_unlink_file(fd, at, size) { const [name, data] = fileOf(text(at, size)); if (!data) return 44; files.set(name, null); system.save(name, null); return 0; },
    path_rename(fd, at, size, other, to, to_size) { const [name, data] = fileOf(text(at, size)), [new_name] = fileOf(text(to, to_size)); if (!data) return 44; files.set(new_name, data); files.set(name, null); system.save(new_name, data); system.save(name, null); return 0; }
  };
  return new Proxy(known, {get: (all, name) => all[name] ?? (() => 52)});
}

class Ended { constructor(code) { this.code = code; } }

// The speaker: takes what the worker mixed. at: how many were written, how many were read, and whether it plays
if (typeof registerProcessor != "undefined") registerProcessor("kurz", class extends AudioWorkletProcessor {
  constructor(options) { super(); this.at = new Int32Array(options.processorOptions, 0, 4); this.samples = new Float32Array(options.processorOptions, 16); }
  process(inputs, [output]) {
    const from = Atomics.load(this.at, 1), count = Math.min(output[0].length, Atomics.load(this.at, 0) - from);
    for (let i = 0; i < count; i++) {
      const place = (from + i) % SOUND_ROOM * 2;
      output[0][i] = this.samples[place];
      if (output[1]) output[1][i] = this.samples[place + 1];
    }
    Atomics.store(this.at, 1, from + count);
    return true;
  }
});

// Runs a program to its end and gives its exit code
function runProgram(module, system, page, given, stress) {
  let memory;
  const imports = {wasi_snapshot_preview1: systemOf(() => memory, system, given), kurz: page(() => memory)};
  const program = new WebAssembly.Instance(module, imports).exports;
  memory = program.memory;
  system.started?.(program);
  if (stress) program.web_stress(stress);          // for tests: collects that often
  try { program._start(); }
  catch (problem) {
    if (problem instanceof Ended) return problem.code;
    // Either the browser's own stack is full, or that of the program, which starts at 0 and grows down
    const stack = program.__stack_pointer;
    if (!(problem instanceof RangeError || problem instanceof WebAssembly.RuntimeError && (stack.value < 65536))) throw problem;
    stack.value = 1 << 20;
    try { program.web_stack_full(); } catch (end) { return end.code ?? 1; }
  }
  return 0;
}

// ---- The worker
function work() {
  self.onmessage = ({data: {module, shared, saved, address, name}}) => {
    const numbers = new Int32Array(shared, 0, LINE / 4), sleeper = new Int32Array(new SharedArrayBuffer(4));
    // Sound is mixed whenever the program waits, a little ahead. Until the page may play it, which it may only after a key
    // or a click, the time passes in silence.
    let program, speaker, mixed = 0, since;
    const mix = () => {
      if (!program?.kurz_sound_next) return;
      for (;;) {
        const plays = speaker && Atomics.load(speaker.at, 2);
        if (plays) { if (Atomics.load(speaker.at, 0) - Atomics.load(speaker.at, 1) >= SOUND_AHEAD) return; since = undefined; }
        else {
          if (since === undefined) { since = performance.now(); mixed = 0; }
          if (mixed >= (performance.now() - since) * 48) return;
        }
        const from = program.kurz_sound_next(256);
        if (!from) { since = undefined; return; }
        if (!speaker) {
          const room = new SharedArrayBuffer(16 + SOUND_ROOM * 8);
          speaker = {at: new Int32Array(room, 0, 4), samples: new Float32Array(room, 16)};
          postMessage({kind: "sound", room});
        }
        mixed += 256;
        if (!plays) continue;
        const now = Atomics.load(speaker.at, 0), samples = new Float32Array(program.memory.buffer, from, 512);
        for (let i = 0; i < 512; i++) speaker.samples[(now * 2 + i) % (SOUND_ROOM * 2)] = samples[i];
        Atomics.store(speaker.at, 0, now + 256);
      }
    };
    const wait = seconds => {
      const end = performance.now() + seconds * 1000;
      for (let left; mix(), (left = end - performance.now()) > 0;) Atomics.wait(sleeper, 0, 0, program?.kurz_sound_next ? Math.min(left, 20) : left);
    };
    const system = {
      wait,
      started(instance) { program = instance; },
      write: (fd, bytes) => postMessage({kind: "write", fd, bytes}),
      line() {
        const before = Atomics.load(numbers, ANSWER);
        postMessage({kind: "ask"});
        Atomics.wait(numbers, ANSWER, before);
        const line = new Uint8Array(shared, LINE, LINE_SIZE), size = new DataView(line.slice(0, 4).buffer).getUint32(0, true);
        return line.slice(4, 4 + size);
      },
      load(name) {
        if (saved[name] !== undefined) return saved[name];
        const ask = new XMLHttpRequest();
        ask.open("GET", new URL(name, address), false);
        ask.responseType = "arraybuffer";
        try { ask.send(); } catch { return null; }
        return ask.status == 200 ? new Uint8Array(ask.response) : null;
      },
      save: (name, bytes) => postMessage({kind: "save", name, bytes})
    };
    let screen, turn = 0, due = 0, fills = 0;
    const page = memory => ({
      open(title, width, height, scale) {
        const all = new Uint8Array(memory().buffer);
        const words = new TextDecoder().decode(all.slice(title, all.indexOf(0, title)));
        screen = new SharedArrayBuffer(width * height * 8);
        postMessage({kind: "open", title: words, width, height, scale, screen, fills});
      },
      // As many pixels as fill the page when each is the same whole number of pixels of the screen
      fill(width, height) {
        const to = new DataView(memory().buffer), page = [Atomics.load(numbers, PAGE_WIDTH), Atomics.load(numbers, PAGE_HEIGHT)];
        const least = [to.getInt32(width, true), to.getInt32(height, true)].sort((a, b) => a - b), sides = [...page].sort((a, b) => a - b);
        fills = Math.max(1, Math.floor(Math.min(sides[0] / least[0], sides[1] / least[1])));
        to.setInt32(width, Math.max(1, Math.ceil(page[0] / fills)), true);
        to.setInt32(height, Math.max(1, Math.ceil(page[1] / fills)), true);
      },
      close() { postMessage({kind: "close"}); },
      // The page shows one half of the shared picture while the other is written
      show(pixels, width, height) {
        const from = new Uint32Array(memory().buffer, pixels, width * height), to = new Uint32Array(screen, turn * width * height * 4, width * height);
        for (let i = 0; i < from.length; i++) { const dot = from[i]; to[i] = 0xff000000 | (dot & 255) << 16 | dot & 0xff00 | dot >> 16 & 255; }
        Atomics.store(numbers, SHOWN, (Atomics.load(numbers, SHOWN) >> 1) + 1 << 1 | turn);
        turn = 1 - turn;
      },
      time: () => performance.now() / 1000,
      // Waiting is not exact in browsers, so the program follows the pictures that the page draws. Being late once is made
      // up for by the next pictures, so the speed is right with any screen.
      next(seconds) {
        const each = seconds * 1000;
        mix();
        due = Math.max(due + each, performance.now() - 3 * each);
        for (let left; (left = due - performance.now()) > Math.min(4, each / 4);) Atomics.wait(numbers, TICK, Atomics.load(numbers, TICK), left);
      },
      event(name, values) {
        const at = Atomics.load(numbers, READ);
        if (at == Atomics.load(numbers, WROTE)) return 0;
        const place = EVENTS + at % MOST * 3, kind = numbers[place];
        const to = new DataView(memory().buffer);
        if (kind == 1) {
          const words = KEYS[numbers[place + 1]];
          for (let i = 0; i <= words.length; i++) to.setUint8(name + i, words.charCodeAt(i) || 0);
          to.setInt32(values, numbers[place + 2], true);
        } else { to.setInt32(values, numbers[place + 1], true); to.setInt32(values + 4, numbers[place + 2], true); }
        Atomics.store(numbers, READ, at + 1);
        return kind;
      },
      asks(name) {
        const from = new Uint8Array(memory().buffer);
        postMessage({kind: "asks", name: String.fromCharCode(...from.subarray(name, from.indexOf(0, name)))});
      },
      hold: is_held => postMessage({kind: "hold", is_held: !!is_held}),
      moved(x, y) { const to = new DataView(memory().buffer); to.setInt32(x, Atomics.exchange(numbers, MOVED_X, 0), true); to.setInt32(y, Atomics.exchange(numbers, MOVED_Y, 0), true); },
      pad(sticks) { const to = new DataView(memory().buffer); for (let i = 0; i < 4; i++) to.setFloat64(sticks + i * 8, Atomics.load(numbers, STICKS + i) / 10000, true); return Atomics.load(numbers, PAD); }
    });
    let code = 1;
    try { code = runProgram(module, system, page, [name]); }
    catch (problem) { postMessage({kind: "broken", words: String(problem.stack ?? problem)}); }
    postMessage({kind: "end", code});
  };
}

// ---- The page
async function startPage() {
  const output = document.querySelector("pre"), canvas = document.querySelector("canvas"), line = document.querySelector("form");
  const say = words => { output.append(words); output.hidden = false; output.scrollTop = output.scrollHeight; };
  const TRIED = "kurz tried " + location.pathname;
  if (!self.crossOriginIsolated) {
    if (!navigator.serviceWorker) return say("This browser cannot run the program here: it needs https, or localhost.");
    const tried = +(sessionStorage[TRIED] ?? 0);
    if (tried >= 3) { delete sessionStorage[TRIED]; return say("This browser does not allow shared memory here, which the program needs."); }
    sessionStorage[TRIED] = tried + 1;
    try { await navigator.serviceWorker.register("sw.js"); }
    catch (problem) { return say("This browser could not prepare the program. Open the page again, or try another browser. (" + problem.message + ")"); }
    await navigator.serviceWorker.ready;
    // It only helps once it serves this page
    if (!navigator.serviceWorker.controller) await new Promise(done => { navigator.serviceWorker.addEventListener("controllerchange", done); setTimeout(done, 2000); });
    return location.reload();
  }
  delete sessionStorage[TRIED];
  const shared = new SharedArrayBuffer(LINE + LINE_SIZE), numbers = new Int32Array(shared, 0, LINE / 4);
  Atomics.store(numbers, PAD, -1);
  const measure = () => {
    Atomics.store(numbers, PAGE_WIDTH, Math.round(innerWidth * devicePixelRatio));
    Atomics.store(numbers, PAGE_HEIGHT, Math.round(innerHeight * devicePixelRatio));
  };
  measure();
  addEventListener("resize", measure);
  const store = "kurz:" + location.pathname + ":", saved = {};
  for (const name of Object.keys(localStorage)) if (name.startsWith(store)) saved[name.slice(store.length)] = Uint8Array.from(atob(localStorage[name]), c => c.charCodeAt(0));
  const send = (kind, first, second) => {
    const at = Atomics.load(numbers, WROTE);
    if (at - Atomics.load(numbers, READ) >= MOST) return;
    numbers.set([kind, first, second], EVENTS + at % MOST * 3);
    Atomics.store(numbers, WROTE, at + 1);
  };
  const key = (name, is_down) => { const i = KEYS.indexOf(name); if (i >= 0) send(1, i, +is_down); };
  let size, had_window = false, wants_hold = false, shown = 0;
  const names = {ArrowLeft: "left", ArrowRight: "right", ArrowUp: "up", ArrowDown: "down", " ": "space", Enter: "enter", Escape: "escape", Tab: "tab", Backspace: "backspace", Delete: "delete", Home: "home", End: "end", PageUp: "page_up", PageDown: "page_down", Shift: "shift", Control: "ctrl", Alt: "alt"};
  const down = new Map();
  addEventListener("keydown", event => {
    if (!size || event.metaKey) return;
    const name = names[event.key] ?? event.key.toLowerCase();
    if (!KEYS.includes(name)) return;
    if (!/^F\d/.test(event.key) && !event.ctrlKey) event.preventDefault();
    if (!event.repeat) { down.set(event.code, name); key(name, true); }
  });
  addEventListener("keyup", event => { const name = down.get(event.code); if (name) { down.delete(event.code); key(name, false); } });
  addEventListener("blur", () => { down.clear(); send(3, 0, 0); });
  const looks = new Map();
  const place = event => { const box = canvas.getBoundingClientRect(); send(2, Math.floor((event.clientX - box.left) / box.width * size.width), Math.floor((event.clientY - box.top) / box.height * size.height)); };
  canvas.addEventListener("pointermove", event => {
    if (wants_hold && event.pointerType == "touch") {            // a finger cannot be held, so it looks around by sliding
      const from = looks.get(event.pointerId);
      if (from) { Atomics.add(numbers, MOVED_X, Math.round(event.clientX - from.x)); Atomics.add(numbers, MOVED_Y, Math.round(event.clientY - from.y)); }
      looks.set(event.pointerId, {x: Math.round(event.clientX), y: Math.round(event.clientY)});
    } else if (document.pointerLockElement == canvas) { Atomics.add(numbers, MOVED_X, event.movementX); Atomics.add(numbers, MOVED_Y, event.movementY); }
    else place(event);
  });
  canvas.addEventListener("pointerdown", event => { if (wants_hold && event.pointerType == "touch") { canvas.setPointerCapture(event.pointerId); looks.delete(event.pointerId); return; } if (wants_hold && document.pointerLockElement != canvas) canvas.requestPointerLock(); else if (!wants_hold) canvas.setPointerCapture(event.pointerId); place(event); key(event.button == 2 ? "right_click" : "click", true); });
  for (const kind of ["pointerup", "pointercancel"]) canvas.addEventListener(kind, event => looks.delete(event.pointerId) || key(event.button == 2 ? "right_click" : "click", false));
  canvas.addEventListener("contextmenu", event => event.preventDefault());
  // Fingers. Only the keys that the program asks for get buttons: arrows at the left, which a finger can slide over, and up to
  // 4 others at the right. A finger need not hit a button: the nearest one in its part of the screen counts.
  const asked = new Set(), fingers = new Map(), zones = {};
  const SIGNS = {left: "\u25c0", right: "\u25b6", up: "\u25b2", down: "\u25bc", space: "\u25cf", enter: "\u21b5", shift: "\u21e7"};
  let held = new Set();
  const press = () => {
    const now = new Set([...fingers.values()].flat());
    for (const name of held) if (!now.has(name)) key(name, false);
    for (const name of now) if (!held.has(name)) key(name, true);
    held = now;
    for (const zone of Object.values(zones)) for (const button of zone.children) button.classList.toggle("down", held.has(button.dataset.key));
  };
  const under = (zone, event) => {
    const spots = [...zone.children].map(button => { const box = button.getBoundingClientRect(); return {name: button.dataset.key, x: event.clientX - box.left - box.width / 2, y: event.clientY - box.top - box.height / 2}; });
    const names = spots.map(spot => spot.name);
    if (names.includes("up") && names.includes("down") && zone.dataset.place == "left") {
      // The direction from the middle of the four, also between two of them
      const x = spots.reduce((sum, spot) => sum + spot.x, 0) / spots.length, y = spots.reduce((sum, spot) => sum + spot.y, 0) / spots.length, far = Math.hypot(x, y);
      if (far < 10) return [];
      return [x < -far * 0.38 && "left", x > far * 0.38 && "right", y < -far * 0.38 && "up", y > far * 0.38 && "down"].filter(name => names.includes(name));
    }
    return spots.length ? [spots.reduce((a, b) => Math.hypot(a.x, a.y) <= Math.hypot(b.x, b.y) ? a : b).name] : [];
  };
  for (const place of ["left", "right", "top"]) {
    const zone = zones[place] = document.createElement("div");
    zone.className = "keys";
    zone.dataset.place = place;
    document.body.append(zone);
    const follow = event => { event.preventDefault(); fingers.set(event.pointerId, under(zone, event)); press(); };
    zone.addEventListener("pointerdown", event => { zone.setPointerCapture(event.pointerId); follow(event); });
    zone.addEventListener("pointermove", event => { if (fingers.has(event.pointerId)) follow(event); });
    for (const kind of ["pointerup", "pointercancel", "lostpointercapture"]) zone.addEventListener(kind, event => { fingers.delete(event.pointerId); press(); });
    for (const kind of ["contextmenu", "touchstart"]) zone.addEventListener(kind, event => event.preventDefault(), {passive: false});
  }
  addEventListener("blur", () => { fingers.clear(); press(); });
  const makeButtons = () => {
    // Up without down is a jump, so it is at the right, and space beside it would do the same
    const has = name => asked.has(name), jumps = has("up") && !has("down");
    const left = ["left", "up", "down", "right"].filter(name => has(name) && !(jumps && name == "up"));
    const right = [...jumps ? ["up"] : has("space") ? ["space"] : [], ...[...asked].filter(name => name.length == 1 && !(left.length > 1 && "wasd".includes(name)) || name == "shift")].slice(0, 4);
    const wanted = {left, right, top: has("enter") ? ["enter"] : []};
    for (const [place, names] of Object.entries(wanted)) {
      if (zones[place].dataset.names == names.join(" ")) continue;
      zones[place].dataset.names = names.join(" ");
      zones[place].classList.toggle("cross", place == "left" && names.includes("down"));
      zones[place].replaceChildren(...names.map(name => { const button = document.createElement("b"); button.dataset.key = name; button.textContent = SIGNS[name] ?? name.toUpperCase(); return button; }));
    }
  };
  // The picture as large as possible. With buttons, it leaves room for them beside or below it, unless it would get too small.
  const fit = () => {
    if (!size) return;
    const is_touch = document.body.classList.contains("touch"), has_keys = is_touch && (zones.left.children.length || zones.right.children.length);
    const is_tall = innerHeight > innerWidth, room = (width, height) => Math.min(width / size.width, height / size.height);
    const all = room(innerWidth, innerHeight), beside = is_tall ? room(innerWidth, innerHeight - 230) : room(innerWidth - 300, innerHeight);
    const most = (has_keys && beside > all * 0.55 ? beside : all) * devicePixelRatio;
    // Each pixel of the program gets the same whole number of pixels on the screen, or some would be wider than others. On
    // phones that is hard to see, and a larger picture is worth more.
    const whole = Math.max(1, Math.floor(most + 0.01));
    const times = (most >= 1 && (!is_touch || whole > most * 0.9) ? whole : most) / devicePixelRatio;
    document.body.classList.toggle("tall", is_tall);
    document.body.classList.toggle("fills", !!size.fills);
    if (size.fills) {                                   // the buttons are on the picture
      canvas.style.width = size.width * size.fills / devicePixelRatio + "px";
      canvas.style.height = size.height * size.fills / devicePixelRatio + "px";
      return;
    }
    canvas.style.width = size.width * times + "px";
    canvas.style.height = size.height * times + "px";
  };
  const useTouch = () => { if (document.body.classList.contains("touch")) return; document.body.classList.add("touch"); fit(); };
  addEventListener("touchstart", () => { if (size) useTouch(); }, {passive: true});
  addEventListener("resize", fit);
  let audio;
  const play = () => { if (audio?.state == "suspended") audio.resume(); };
  for (const kind of ["pointerup", "keydown", "touchend"]) addEventListener(kind, play);
  const readPad = () => {
    const pad = [...navigator.getGamepads?.() ?? []].find(pad => pad?.connected);
    if (!pad) return Atomics.store(numbers, PAD, -1);
    // Ours: a b x y l1 r1 l2 r2 l3 r3 select start up down left right
    const order = [0, 1, 2, 3, 4, 5, 6, 7, 10, 11, 8, 9, 12, 13, 14, 15];
    Atomics.store(numbers, PAD, order.reduce((sum, from, i) => sum | (pad.buttons[from]?.pressed ? 1 << i : 0), 0));
    for (let i = 0; i < 4; i++) Atomics.store(numbers, STICKS + i, Math.round((pad.axes[i] ?? 0) * 10000));
  };
  const draw = () => {
    if (!size) return;
    Atomics.add(numbers, TICK, 1);
    Atomics.notify(numbers, TICK);
    const now = Atomics.load(numbers, SHOWN);
    if (now != shown) {
      shown = now;
      const count = size.width * size.height * 4;
      size.image.data.set(new Uint8Array(size.screen, (now & 1) * count, count));
      size.pen.putImageData(size.image, 0, 0);
    }
    readPad();
    requestAnimationFrame(draw);
  };
  line.addEventListener("submit", event => {
    event.preventDefault();
    const words = new TextEncoder().encode(line.elements[0].value + "\n").slice(0, LINE_SIZE - 4), to = new Uint8Array(shared, LINE, LINE_SIZE);
    say(line.elements[0].value + "\n");
    new DataView(shared).setUint32(LINE, words.length, true);
    to.set(words, 4);
    line.elements[0].value = "";
    line.hidden = true;
    Atomics.add(numbers, ANSWER, 1);
    Atomics.notify(numbers, ANSWER);
  });
  const texts = [null, new TextDecoder(), new TextDecoder()];
  const worker = new Worker("web.js");
  worker.onerror = event => say(event.message + "\n");
  worker.onmessage = ({data}) => ({
    write() { const words = texts[data.fd].decode(data.bytes, {stream: true}); if (size) console.log(words); else say(words); if (data.fd == 2 && size) say(words); },
    ask() { line.hidden = false; line.elements[0].focus(); },
    save() { try { if (data.bytes) localStorage[store + data.name] = btoa(Array.from(data.bytes, c => String.fromCharCode(c)).join("")); else delete localStorage[store + data.name]; } catch { console.warn("the browser has no room to save " + data.name); } },
    open() {
      const is_drawing = !!size;
      if (data.title) document.title = data.title;
      canvas.width = data.width, canvas.height = data.height, canvas.hidden = false;
      const pen = canvas.getContext("2d");
      size = {...data, pen, image: pen.createImageData(data.width, data.height)};
      if (matchMedia("(pointer: coarse)").matches) useTouch();
      fit();
      if (!is_drawing) draw();
    },
    close() { size = null; had_window = true; canvas.hidden = true; document.body.classList.remove("touch"); },
    asks() { asked.add(data.name); makeButtons(); fit(); },
    hold() { wants_hold = data.is_held; if (!wants_hold) document.exitPointerLock?.(); },
    async sound() {
      audio = new AudioContext({sampleRate: 48000, latencyHint: "interactive"});
      const at = new Int32Array(data.room, 0, 4), tell = () => { if (audio.state == "running") Atomics.store(at, 1, Atomics.load(at, 0)); Atomics.store(at, 2, +(audio.state == "running")); };
      await audio.audioWorklet.addModule("web.js");
      new AudioWorkletNode(audio, "kurz", {numberOfInputs: 0, outputChannelCount: [2], processorOptions: data.room}).connect(audio.destination);
      audio.onstatechange = tell;
      tell();
      play();
    },
    broken() { say("The program broke. This is a bug in Kurz:\n" + data.words + "\n"); },
    end() {
      audio?.close();
      document.body.dataset.ended = data.code;
      if (!had_window) return;
      say("\nThe program has ended. Click or tap to start it again.\n");
      setTimeout(() => addEventListener("pointerup", () => location.reload()), 500);
    }
  })[data.kind]();
  const module = await WebAssembly.compileStreaming(fetch("program.wasm"));
  worker.postMessage({module, shared, saved, address: location.href, name: document.body.dataset.name ?? "program"});
}

if (typeof document != "undefined") startPage();
else if (typeof WorkerGlobalScope != "undefined") work();
else if (typeof module != "undefined") module.exports = {runProgram};
