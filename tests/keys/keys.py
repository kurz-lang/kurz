"""Types keys in a real terminal of Linux or a Mac and looks at what is_held() says. From the Kurz folder:
python3 tests/keys/keys.py"""
import os, pty, select, subprocess, sys, time

subprocess.run(["./kurz", "build", "tests/keys/keys.kurz"], check=True)


def play(steps, can_tell):
    path = "cache/keys.txt"
    if os.path.exists(path):
        os.remove(path)
    child, screen = pty.fork()
    if child == 0:
        os.execv("tests/keys/keys", ["keys", path])
    shown = b""

    def look(seconds):
        nonlocal shown
        end = time.time() + seconds
        while time.time() < end:
            if select.select([screen], [], [], 0.01)[0]:
                try:
                    shown += os.read(screen, 65536)
                except OSError:
                    return

    end = time.time() + 20
    while b"\x1b[?u" not in shown and time.time() < end:
        look(0.05)
    if can_tell:
        os.write(screen, b"\x1b[?27u")
    look(0.2)
    for keys, seconds in steps:
        os.write(screen, keys)
        look(seconds)
    os.write(screen, b"q")
    look(0.5)
    os.waitpid(child, 0)
    assert b"\x1b[>27u" in shown and b"\x1b[<u" in shown, "the keyboard has to go back to normal"
    return open(path, encoding="utf8").read().split("\n")


def check(name, got, wanted):
    if got != wanted:
        sys.exit(f"FAILED: {name}\n  shown:  {got}\n  wanted: {wanted}")


E = b"\x1b["
check("a terminal that says when keys go up", play([
    (E + b"1;1:1D", 0.7), (E + b"32;1:1u", 0.1), (E + b"1;1:2D", 0.1), (E + b"32;1:3u", 0.1), (E + b"1;1:3D", 0.1),
    (E + b"57441;2:1u", 0.1), (E + b"97;2:1;65u", 0.1), (E + b"97;2:3u", 0.1), (E + b"57441;1:3u", 0.1),
    (E + b"49;1:1;49u", 0.1), (E + b"O", 0.1), (E + b"97;5:1u", 0.1), (E + b"97;5:3u", 0.1), (E + b"27;1:1u", 0.1), (E + b"27;1:3u", 0.1),
], True), ["left: left", "space: left space", "left: left space", ": left", ": ", ": shift", "A: a shift", ": shift", ": ",
           "1: 1", ": ", "ctrl+a: a", ": ", "escape: escape", ": "])
check("a terminal that does not", play([(b"a", 0.9), (E + b"D", 0.3), (E + b"D", 0.4)], False),
      ["a: a", ": ", "left: left", "left: left", ": "])
print("Held keys work")
