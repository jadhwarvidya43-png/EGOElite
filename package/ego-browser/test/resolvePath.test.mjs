import { resolvePath } from "../src/env.js";
import assert from "node:assert/strict";
import os from "node:os";
import path from "node:path";

const home = os.homedir();

// Test forward slash expansion
assert.strictEqual(
  resolvePath("~/example"),
  path.resolve(home, "example"),
  "resolvePath should expand '~/example' correctly"
);

// Test backslash expansion on Windows
assert.strictEqual(
  resolvePath("~\\example"),
  path.resolve(home, "example"),
  "resolvePath should expand '~\\example' correctly"
);

console.log("resolvePath tests passed");
