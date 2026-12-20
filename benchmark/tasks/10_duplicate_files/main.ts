import { createHash } from "node:crypto";
import { readdirSync, readFileSync, statSync } from "node:fs";
import { join } from "node:path";

const groups = new Map<string, string[]>();
for (const path of readdirSync("files", { recursive: true, encoding: "utf8" }).sort()) {
  const full = join("files", path);
  if (!statSync(full).isFile()) continue;
  const hash = createHash("sha256").update(readFileSync(full)).digest("hex");
  groups.set(hash, [...(groups.get(hash) ?? []), path.replaceAll("\\", "/")]);
}
for (const paths of groups.values()) {
  if (paths.length > 1) console.log(paths.join(" "));
}
