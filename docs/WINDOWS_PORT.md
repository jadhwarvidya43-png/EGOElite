# Windows Port Architecture & Compatibility Guide

This document details the cross-platform architecture of `ego-lite` and the `ego-browser` runtime for Windows, macOS, and Linux.

## Architectural Overview

```
                      +-------------------+
                      |     AI Agent      |
                      +-------------------+
                                |
                                v
                      +-------------------+
                      |    ego-browser    |
                      |  Node.js Runtime  |
                      +-------------------+
                                |
             +------------------+------------------+
             |                                     |
             v                                     v
   +-------------------+                 +-------------------+
   |   Task Spaces     |                 |  Site Learnings   |
   +-------------------+                 +-------------------+
             |                                     |
             +------------------+------------------+
                                |
                                v
                    +-----------------------+
                    |  ego lite (Chromium)  |
                    +-----------------------+
                    | Windows | macOS | Linux|
                    +-----------------------+
```

## Core OS Compatibility Fixes

### 1. Cross-Platform Lifecycle Scripts
All lifecycle commands in `package/ego-browser/package.json` use standalone ES module scripts under `scripts/`:
- `scripts/clean.mjs`: Uses `node:fs` `rmSync` to clean build artifacts cross-platform.
- `scripts/prepare.mjs`: Invokes `lefthook` gracefully without shell-specific conditionals.
- `scripts/validate-env.mjs`: Dynamically loads site skills validation with normalized environment variables.

### 2. Path Resolution (`src/env.ts`)
On Windows, `path.resolve("C:\\Users\\User", "/example")` resets to drive root (`C:\example`). `resolvePath` strips leading slashes when expanding `~` paths so paths resolve properly into `%USERPROFILE%`.

### 3. Security Boundary Validation (`src/learning/index.ts`)
Boundary checks use `path.sep` to ensure that both POSIX slashes (`/`) and Windows backslashes (`\`) are correctly validated when verifying site skill file boundaries.

### 4. PowerShell Setup (`skills/ego-browser/scripts/install.ps1`)
Native PowerShell installer detects existing `ego lite` installations under `%LOCALAPPDATA%\Programs`, handles installer download, and verifies `%USERPROFILE%\.local\bin` on PATH.

## Command Execution Matrix

| Shell | Command Syntax |
|---|---|
| **Bash / zsh (macOS / Linux)** | `ego-browser nodejs <<'EOF'`<br>`console.log('ready')`<br>`EOF` |
| **PowerShell (Windows)** | `@'`<br>`console.log('ready')`<br>`'@ \| ego-browser nodejs` |
| **CMD (Windows)** | `echo console.log('ready') \| ego-browser nodejs` |
