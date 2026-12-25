"""python check.py: runs all ninety programs, compares them with expected/ and counts their tokens (needs kurz and rustc on the PATH, and tiktoken)"""
import pathlib, subprocess, sys, tempfile
import tiktoken

here = pathlib.Path(__file__).parent
tokens = tiktoken.get_encoding("o200k_base")
for folder in ("kurz_first", "kurz_second", "kurz_third", "python_first", "python_second", "python_third", "rust_first", "rust_second", "rust_third"):
    total = right = 0
    for path in sorted(p for p in (here / folder).iterdir() if p.suffix in (".kurz", ".py", ".rs")):
        command = ["kurz", "run", str(path)] if path.suffix == ".kurz" else [sys.executable, str(path)]
        if path.suffix == ".rs":
            command = [str(pathlib.Path(tempfile.gettempdir()) / "strange_ten.exe")]
            subprocess.run(["rustc", "-O", "-C", "opt-level=3", "--edition", "2024", "-o", command[0], str(path)], check=True)
        done = subprocess.run(command, capture_output=True, text=True, encoding="utf8")
        wanted = (here / "expected" / f"{path.stem}.txt").read_text(encoding="utf8")
        good = done.returncode == 0 and done.stdout == wanted
        count = len(tokens.encode(path.read_text(encoding="utf8")))
        total += count; right += good
        print(f"{folder:14} {path.stem:14} {count:5} {'right' if good else 'WRONG'}")
    print(f"{folder:14} together       {total:5} {right} of 10 right\n")
