import re

with open("doc.md") as file:
    for marks, title in re.findall(r"(?m)^(#+) (.+)$", file.read()):
        indent = "  " * (len(marks) - 1)
        print(f"{indent}- [{title}](#{'-'.join(title.lower().split())})")
