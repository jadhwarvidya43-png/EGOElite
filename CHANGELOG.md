# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.0-win] - 2026-07-29

### Added
- **Windows Platform Support**: Full native support for Windows 10 and Windows 11 without requiring WSL or Git Bash.
- **PowerShell Installer**: `skills/ego-browser/scripts/install.ps1` for automated Windows setup, `ego lite` detection, and PATH configuration.
- **Cross-Platform NPM Scripts**: Added `scripts/clean.mjs`, `scripts/prepare.mjs`, and `scripts/validate-env.mjs` for OS-agnostic npm lifecycle execution.
- **Windows Documentation**: Added PowerShell heredoc examples (`@' ... '@ | ego-browser nodejs`) and CMD examples across documentation and skill guides.

### Fixed
- **Windows Home Path Resolution**: Fixed `resolvePath` in `src/env.ts` when resolving `~` paths on Windows to avoid resetting to drive root (`C:\`).
- **Path Boundary Security Check**: Updated `relativeSitePath` in `src/learning/index.ts` to use `path.sep` for Windows backslash (`\`) boundary verification.
- **Build Script Permissions**: Wrapped `chmod` in `scripts/build.mjs` to safely ignore POSIX permission errors on Windows filesystems.
