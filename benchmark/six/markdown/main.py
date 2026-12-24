import re

SOURCE = """# Trip *plan*

We leave on **Monday** & come back `soon`.
Bring a [map](https://example.com/map).

## Packing

- shoes
- **warm** coat
- tea

1. eat
2. walk

> Not all who wander
> are lost.

```
if a < b:
    print(a)
```

The end."""


def inline(line):
    line = line.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    result = ""
    i = 0
    while i < len(line):
        for mark, tag in (("**", "strong"), ("*", "em"), ("`", "code")):
            end = line.find(mark, i + len(mark))
            if line.startswith(mark, i) and end > 0:
                inner = line[i + len(mark):end]
                result += f"<{tag}>{inner if tag == 'code' else inline(inner)}</{tag}>"
                i = end + len(mark)
                break
        else:
            middle, end = line.find("](", i), line.find(")", i)
            if line[i] == "[" and 0 < middle < end:
                result += f'<a href="{line[middle + 2:end]}">{line[i + 1:middle]}</a>'
                i = end + 1
            else:
                result += line[i]
                i += 1
    return result


def convert(source):
    out = []
    lines = source.split("\n")
    i = 0
    while i < len(lines):
        line = lines[i]
        if not line:
            i += 1
        elif line.startswith("#"):
            level = len(line) - len(line.lstrip("#"))
            out.append(f"<h{level}>{inline(line[level:].strip())}</h{level}>")
            i += 1
        elif line == "```":
            end = lines.index("```", i + 1)
            code = "\n".join(lines[i + 1:end]).replace("<", "&lt;")
            out.append(f"<pre>{code}</pre>")
            i = end + 1
        else:
            kinds = [(r"- ", "ul", "li"), (r"\d+\. ", "ol", "li"), (r"> ", "blockquote", ""), (r"", "p", "")]
            start, tag, item = next(kind for kind in kinds if re.match(kind[0], line))
            block = []
            while i < len(lines) and lines[i] and (match := re.match(start, lines[i])):
                block.append(inline(lines[i][match.end():]))
                i += 1
            if item:
                out.append(f"<{tag}>")
                out += [f"  <{item}>{x}</{item}>" for x in block]
                out.append(f"</{tag}>")
            else:
                out.append(f"<{tag}>{' '.join(block)}</{tag}>")
    return out


for line in convert(SOURCE):
    print(line)
total = sum(len(line) for _ in range(300) for line in convert(SOURCE))
print(total)
