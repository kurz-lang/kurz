from collections import Counter
from pathlib import Path

sizes = Counter()
for path in Path("files").rglob("*"):
    if path.is_file():
        sizes[path.suffix] += path.stat().st_size
for extension, size in sizes.most_common():
    print(extension, size)
