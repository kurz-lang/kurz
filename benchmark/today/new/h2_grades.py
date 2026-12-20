from dataclasses import dataclass


@dataclass
class Student:
    name: str
    scores: list[int]

    def average(self):
        return sum(self.scores) / len(self.scores)


students = [Student("Ana", [90, 80]), Student("Bo", [60, 75]), Student("Cy", [100, 95])]
students.sort(key=lambda student: -student.average())
for place, student in enumerate(students, 1):
    print(f"{place}. {student.name} {student.average():.1f}")
passed = [student.name for student in students if student.average() >= 70]
print("passed:", ", ".join(passed))
