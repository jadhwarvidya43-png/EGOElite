import { execSync } from "node:child_process";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";

if (process.env.CI === "true") {
  process.exit(0);
}

const packageRoot = dirname(dirname(fileURLToPath(import.meta.url)));
const repoRoot = resolve(packageRoot, "..", "..");

try {
  execSync("lefthook install", { cwd: repoRoot, stdio: "inherit" });
} catch {
  // Gracefully handle if lefthook isn't available or fails
}
