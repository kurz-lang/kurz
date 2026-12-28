# Kurz in a browser: a trial

This is a trial on the branch `web-trial`. It is not part of Kurz yet.

    kurz build game.kurz web
    kurz run compiler/web/show.kurz game-web

The first line makes the folder `game-web`, which any web server can offer. The second shows it on this computer.
`index.html` is only written once, so a page of your own stays. Files that the program reads, such as pictures and
sounds, go into that folder too. The branch `web-trial` of [libraries](https://github.com/kurz-lang/libraries) has the
window and the sound for browsers.

`open_window("Game", 320, 180, scale = 3, fills = true)` gives a window with the shape of the page, without empty borders:
at least that large, and `window.width` and `window.height` change when a phone is turned. So the program has to draw any
shape. Only the window of `web-trial` has `fills` yet; the fox game on the site is `games/fox_platformer.kurz` with it.

| File | What it does |
|---|---|
| `web.h` | stands in for what browsers do not have, such as threads and sockets |
| `tag.s` | the exception that `try` and `catch` use |
| `web.js` | the page, the worker that runs the program, the speaker, and what the program asks of its system |
| `sw.js` | adds the two headers for shared memory when the server does not send them, as on GitHub Pages |
| `index.html` | the page and its look, also of the buttons for touch screens. They appear for the keys that the program asks for: arrows at the left, others at the right |
| `show.kurz` | a small web server for trying it |

`tests/browser.js` compares what programs show in Node with what they should show.

## What does not work

- tables (SQLite), servers, `fetch`, other programs, `in background`, time zones other than UTC
- online play
- 3D runs on the processor, not the graphics card
- sound stops for a moment when a program works longer than 0.07 seconds without waiting or showing a picture. Browsers
  play nothing before the first key or click.
- lists of texts that are given to C files: C sees them with 8-byte places, but addresses have 4 bytes here
- very deep recursion: a browser gives a function call about 1 MB of stack
- a file is saved in the browser's storage, which holds about 5 MB for a website. The folder of files cannot be listed.
- a long loop outside of functions is slower than one in a function, as browsers only improve code that is called again
- a phone needs a page with https
