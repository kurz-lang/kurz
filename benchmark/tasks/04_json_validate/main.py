import json


def check(person):
    if not person["name"]:
        return "name is required"
    if person["age"] < 0:
        return "age must be at least 0"
    if "@" not in person["email"]:
        return "email must contain @"


with open("people.json") as file:
    people = json.load(file)

valid = 0
for row, person in enumerate(people, 1):
    if error := check(person):
        print(f"row {row}: {error}")
    else:
        valid += 1
print(f"valid: {valid}")
