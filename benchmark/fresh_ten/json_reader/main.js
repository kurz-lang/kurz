let seed = 42;
function random(limit) {
    seed = (seed * 3877 + 29573) % 139968;
    return Math.floor(seed * limit / 139968);
}

function makeJson(count) {
    const records = [];
    for (let i = 0; i < count; i++) {
        const name = i % 10 === 0 ? `the \\"${i}\\"` : `user${i}`;
        const score = random(1000) - 500;
        const tagCount = random(4);
        const tags = [];
        for (let j = 0; j < tagCount; j++) tags.push(`"t${random(50)}"`);
        const active = random(2) === 1;
        const boss = i % 3 === 0 ? "null" : `{"id": ${random(i)}, "since": ${1990 + random(30)}}`;
        records.push(`{"id": ${i}, "name": "${name}", "score": ${score}, "tags": [${tags.join(", ")}], "active": ${active}, "boss": ${boss}}`);
    }
    return "[" + records.join(", ") + "]";
}

class Parser {
    pos = 0;

    constructor(text) {
        this.text = text;
    }

    skipSpaces() {
        while (this.text[this.pos] === " ") this.pos++;
    }

    value() {
        this.skipSpaces();
        switch (this.text[this.pos]) {
            case "[": return this.list();
            case "{": return this.object();
            case '"': return this.string();
            case "t": this.pos += 4; return true;
            case "f": this.pos += 5; return false;
            case "n": this.pos += 4; return null;
            default: return this.number();
        }
    }

    list() {
        const items = [];
        this.pos++;
        this.skipSpaces();
        while (this.text[this.pos] !== "]") {
            items.push(this.value());
            this.skipSpaces();
            if (this.text[this.pos] === ",") this.pos++;
        }
        this.pos++;
        return items;
    }

    object() {
        const fields = {};
        this.pos++;
        this.skipSpaces();
        while (this.text[this.pos] !== "}") {
            this.skipSpaces();
            const key = this.string();
            this.skipSpaces();
            this.pos++;
            fields[key] = this.value();
            this.skipSpaces();
            if (this.text[this.pos] === ",") this.pos++;
        }
        this.pos++;
        return fields;
    }

    string() {
        let result = "";
        this.pos++;
        while (this.text[this.pos] !== '"') {
            if (this.text[this.pos] === "\\") this.pos++;
            result += this.text[this.pos];
            this.pos++;
        }
        this.pos++;
        return result;
    }

    number() {
        const start = this.pos;
        if (this.text[this.pos] === "-") this.pos++;
        while (this.text[this.pos] >= "0" && this.text[this.pos] <= "9") this.pos++;
        return Number(this.text.slice(start, this.pos));
    }
}

const stats = { values: 0, total: 0, letters: 0, depth: 0 };
function addStats(value, depth) {
    stats.values++;
    stats.depth = Math.max(stats.depth, depth);
    if (typeof value === "string") {
        stats.letters += value.length;
    } else if (typeof value === "number") {
        stats.total += value;
    } else if (value !== null && typeof value === "object") {
        for (const item of Object.values(value)) addStats(item, depth + 1);
    }
}

function quote(text) {
    return '"' + text.replaceAll('"', '\\"') + '"';
}

function toJson(value) {
    if (typeof value === "string") return quote(value);
    if (Array.isArray(value)) return "[" + value.map(toJson).join(", ") + "]";
    if (value !== null && typeof value === "object") {
        return "{" + Object.entries(value).map(([key, item]) => `${quote(key)}: ${toJson(item)}`).join(", ") + "}";
    }
    return String(value);
}

const text = makeJson(30000);
const data = new Parser(text).value();
addStats(data, 1);
console.log("size", text.length);
console.log("values", stats.values);
console.log("depth", stats.depth);
console.log("total", stats.total);
console.log("letters", stats.letters);
console.log(toJson(data[10]));
console.log("same", toJson(data) === text ? "yes" : "no");
