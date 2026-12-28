# Kurz in a browser: a trial

This is a trial on the branch `web-trial`. It is not part of Kurz.

    sh compiler/web/build.sh game.kurz folder libs/libraries/window/window.c
    python -m http.server --directory folder

The C files at the end are those of the libraries that the program uses. The branch `web-trial` of
[libraries](https://github.com/kurz-lang/libraries) has the window for browsers.

| File | What it does |
|---|---|
| `build.sh` | builds a program |
| `web.h` | stands in for what browsers do not have, such as threads and sockets |
| `keep.kurz` | changes the LLVM code so that the garbage collector finds values that only WebAssembly's locals hold |
| `tag.s` | the exception that `try` and `catch` use |
| `web.js` | the page, the worker that runs the program, and what the program asks of its system |
| `sw.js` | adds the two headers for shared memory when the server does not send them, as on GitHub Pages |
| `index.html` | the page, with buttons for touch screens |

## What does not work

- tables (SQLite), servers, `fetch`, other programs, threads (`in background`), time zones other than UTC
- sound and online play: their libraries need a browser version first
- 3D runs on the processor, not the graphics card
- lists of texts that are given to C files: C sees them with 8-byte places, but addresses have 4 bytes here
- very deep recursion: a browser gives a function call about 1 MB of stack
- a file is saved in the browser's storage, which holds about 5 MB for a website. The folder of files cannot be listed.
