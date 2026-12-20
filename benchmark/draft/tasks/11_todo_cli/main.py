import json
import sys
from pathlib import Path

path = Path("todos.json")
todos = json.loads(path.read_text()) if path.exists() else []
match sys.argv[1:]:
    case ["add", text]:
        todos.append({"text": text, "done": False})
    case ["done", number]:
        todos[int(number) - 1]["done"] = True
    case ["list"]:
        for i, todo in enumerate(todos, 1):
            print(f"{i} [{'x' if todo['done'] else ' '}] {todo['text']}")
    case _:
        sys.exit("usage: todo add TEXT | done NUMBER | list")
path.write_text(json.dumps(todos))
