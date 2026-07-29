import { dirname, resolve } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

const packageRoot = dirname(dirname(fileURLToPath(import.meta.url)));
const repoRoot = resolve(packageRoot, "..", "..");
const skillDir = resolve(repoRoot, "skills", "ego-browser");

process.env.EGO_BROWSER_AGENT_WORKSPACE = skillDir;

const validateScript = resolve(packageRoot, "dist", "scripts", "validate-site-skills.js");
await import(pathToFileURL(validateScript).href);
