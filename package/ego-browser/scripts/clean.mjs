import { existsSync, rmSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const root = dirname(dirname(fileURLToPath(import.meta.url)));
const targets = ["dist", "artifacts", "ego-browser.js", "bin"];

for (const target of targets) {
  const targetPath = resolve(root, target);
  if (existsSync(targetPath)) {
    rmSync(targetPath, { recursive: true, force: true });
  }
}

console.log("Clean completed.");
