import std/[json, os, strformat, strutils]

type Todo = object
  text: string
  done: bool

const path = "todos.json"
var todos = if fileExists(path): parseFile(path).to(seq[Todo]) else: @[]
let args = commandLineParams()
if args.len == 2 and args[0] == "add":
  todos.add Todo(text: args[1])
elif args.len == 2 and args[0] == "done":
  todos[args[1].parseInt - 1].done = true
elif args == @["list"]:
  for i, todo in todos:
    let mark = if todo.done: "x" else: " "
    echo &"{i + 1} [{mark}] {todo.text}"
else:
  quit "usage: todo add TEXT | done NUMBER | list"
writeFile(path, $(%todos))
