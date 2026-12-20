import std/[json, strformat, strutils]

type Person = object
  name, email: string
  age: int

proc check(p: Person): string =
  if p.name == "": "name is required"
  elif p.age < 0: "age must be at least 0"
  elif "@" notin p.email: "email must contain @"
  else: ""

var valid = 0
for i, person in parseFile("people.json").to(seq[Person]):
  let error = check(person)
  if error == "": inc valid
  else: echo &"row {i + 1}: {error}"
echo &"valid: {valid}"
