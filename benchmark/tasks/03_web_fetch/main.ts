async function describe(url: string): Promise<string> {
  try {
    const response = await fetch(url);
    const body = await response.arrayBuffer();
    return `${url} ${response.status} ${body.byteLength}`;
  } catch {
    return "failed";
  }
}

const lines = await Promise.all(process.argv.slice(2).map(describe));
lines.forEach((line) => console.log(line));
