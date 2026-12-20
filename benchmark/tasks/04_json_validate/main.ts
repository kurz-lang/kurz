import { readFileSync } from "node:fs";

type Person = { name: string; age: number; email: string };

function check(person: Person): string | undefined {
  if (!person.name) return "name is required";
  if (person.age < 0) return "age must be at least 0";
  if (!person.email.includes("@")) return "email must contain @";
}

const people: Person[] = JSON.parse(readFileSync("people.json", "utf8"));
let valid = 0;
people.forEach((person, i) => {
  const error = check(person);
  if (error) console.log(`row ${i + 1}: ${error}`);
  else valid++;
});
console.log(`valid: ${valid}`);
