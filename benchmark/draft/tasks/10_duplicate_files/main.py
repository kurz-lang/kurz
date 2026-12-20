import hashlib
from collections import defaultdict
from pathlib import Path

root = Path("files")
groups = defaultdict(list)
for path in sorted(root.rglob("*")):
    if path.is_file():
        groups[hashlib.sha256(path.read_bytes()).digest()].append(path.relative_to(root).as_posix())
for paths in groups.values():
    if len(paths) > 1:
        print(*paths)
