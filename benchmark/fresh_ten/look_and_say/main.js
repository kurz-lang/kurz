function nextTerm(term) {
    let out = "";
    let i = 0;
    while (i < term.length) {
        let j = i;
        while (j < term.length && term[j] === term[i]) j++;
        out += `${j - i}${term[i]}`;
        i = j;
    }
    return out;
}

let term = "1";
for (let i = 0; i < 49; i++) term = nextTerm(term);
console.log("length", term.length);
for (const digit of "123") {
    console.log(digit, term.split(digit).length - 1);
}
