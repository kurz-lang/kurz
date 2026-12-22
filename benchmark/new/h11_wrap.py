import textwrap

text = "Kurz is a small readable language that compiles to fast native code and needs few tokens"
for line in textwrap.wrap(text, 24):
    print(line)
