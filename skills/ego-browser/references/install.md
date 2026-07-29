# Install ego lite

Read this file only when ego lite isn't installed yet, or when the user asks to install ego lite. For day-to-day browser work, go back to `SKILL.md`.

The ego-browser skill depends on the ego lite browser: the `ego-browser` command is provided by the ego lite app. Once ego lite is installed and you've gone through onboarding once, the environment is ready and there are no further environment issues.

ego lite website: https://lite.ego.app/

## Install steps (macOS)

The install script lives at `scripts/install.sh` in this skill and supports macOS. It will:

- Download the ego lite installer (a DMG) for your CPU architecture (arm64 / x64).
- Install `ego lite.app` to `/Applications` (falling back to `~/Applications` when needed).
- Strip the quarantine attribute to keep Gatekeeper from blocking the first launch.
- After installing, launch the `ego lite` app.

Run the script (use the script's actual path under this skill's directory):

```bash
sh skills/ego-browser/scripts/install.sh
```

## Install steps (Windows)

The Windows installer script lives at `scripts/install.ps1`. Run it via PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File skills/ego-browser/scripts/install.ps1
```

It will:
- Check for an existing `ego lite` installation under `%LOCALAPPDATA%\Programs` or `%ProgramFiles%`.
- Download and run the `egolite-setup.exe` installer if not present.
- Launch `ego lite.exe`.
- Verify `%USERPROFILE%\.local\bin` is on the session PATH.

## After installing: confirm `ego-browser` is available

Once the user has finished onboarding, confirm the command is ready:

### macOS / Linux / Git Bash:
```bash
command -v ego-browser
```

### Windows PowerShell:
```powershell
Get-Command ego-browser
```

If it reports that the command isn't found, `~/.local/bin` (or `%USERPROFILE%\.local\bin`) is most likely not on the current PATH.

Once the command exists, verify the runtime with a minimal command:

### macOS / Linux:
```bash
ego-browser nodejs <<'EOF'
console.log('ego-browser ready')
EOF
```

### Windows PowerShell:
```powershell
@'
console.log('ego-browser ready')
'@ | ego-browser nodejs
```

### Windows Command Prompt (CMD):
```cmd
echo console.log('ego-browser ready') | ego-browser nodejs
```

Printing `ego-browser ready` means the environment is ready.

## After that, return to the original task

Once the environment is ready, return to the user's original task and continue with the task space flow in `SKILL.md` — start from `taskSpaces.useOrCreate(name)` and proceed as usual.

## Troubleshooting

- **Download failed**: verify network connectivity and retry, or download the installer manually from https://lite.ego.app/.
- **Gatekeeper blocks launch (macOS)**: the script strips quarantine automatically; if blocked, allow ego lite under System Settings → Privacy & Security.
- **Command still unavailable after onboarding**: confirm `~/.local/bin` or `%USERPROFILE%\.local\bin` is on PATH; or reopen ego lite to complete onboarding.
