import json
import os
import sys

FILE = "todo.json"
tasks = []
if os.path.exists(FILE):
    with open(FILE) as file:
        tasks = json.load(file)
command = sys.argv[1] if len(sys.argv) > 1 else "list"
if command == "add":
    tasks.append({"text": " ".join(sys.argv[2:]), "done": False})
elif command == "done":
    tasks[int(sys.argv[2]) - 1]["done"] = True
elif command == "remove":
    tasks.pop(int(sys.argv[2]) - 1)
elif command != "list":
    sys.exit(f"unknown command: {command}")
with open(FILE, "w") as file:
    json.dump(tasks, file)
for i, task in enumerate(tasks, 1):
    print(f"{i}. [{'x' if task['done'] else ' '}] {task['text']}")
print(f"{sum(task['done'] for task in tasks)} of {len(tasks)} done")
