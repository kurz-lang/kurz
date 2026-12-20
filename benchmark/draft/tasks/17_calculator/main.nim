import std/[strformat, strutils]

proc calculate(text: string): float =
  let text = text.replace(" ", "") & '\0'
  var i = 0

  proc sum(): float

  proc factor(): float =
    if text[i] == '-':
      inc i
      return -factor()
    if text[i] == '(':
      inc i
      result = sum()
      inc i
      return
    let start = i
    while text[i] in Digits + {'.'}: inc i
    text[start ..< i].parseFloat

  proc product(): float =
    result = factor()
    while text[i] in {'*', '/'}:
      inc i
      if text[i - 1] == '*': result *= factor()
      else: result /= factor()

  proc sum(): float =
    result = product()
    while text[i] in {'+', '-'}:
      inc i
      if text[i - 1] == '+': result += product()
      else: result -= product()

  sum()

for text in ["2 + 3 * (4 - 1)", "10 / 4", "-(2 + 3) * 2"]:
  echo &"{calculate(text):.2f}"
