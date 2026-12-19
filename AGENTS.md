# Working on yt-dlp Studio

These instructions apply to the entire repository.

## Repository map

- `ytdlp_studio/` is the application package; [docs/development.md](docs/development.md#structure) describes each module. `gui.py` and `browser.py` are Tk; `backend.py`, `cli.py` and `catalogue.py` must import without Tk.
- Root `ytdlp_wrapper.py` and `media_tools.py` are compatibility launchers for existing shortcuts; `Setup.cmd` and `install.ps1` install on Windows, `run-gui.ps1` and `yt-dlp-studio.vbs` launch. On Linux, `setup.sh` installs and `run-gui.sh` launches.
- `tests/` holds unit and GUI tests (`test_*.py`) plus explicit integration scripts (`integration_*.py`, `gui_smoke.py`) that CI runs separately.
- `tools/build_release.py` builds the source zip from an allowlist; `.github/workflows/release.yml` runs it for a pushed `v*` tag after the tests pass. Never create releases by hand.
- `docs/` is the Zensical documentation website (`zensical.toml`, `.github/workflows/docs.yml`); see [docs/documentation.md](docs/documentation.md).

## Constraints

- Never commit cookies, settings, logs, download archives, reports, media or personal paths. Tests use fixtures and temporary folders, never a real library, and never download real media.
- Mirroring and duplicate handling must never delete user files: they copy, or move into `_duplicates_review`.
- Every queued job snapshots its settings; do not read Tk variables from worker threads.
- Windows and Linux are both supported. Put platform differences in `ytdlp_studio/system.py`; user-facing repair messages use `setup_hint()` or `ffmpeg_hint()`, never a hard-coded script name. Shell scripts keep LF endings and pass ShellCheck; PowerShell, `.cmd` and `.vbs` keep CRLF (`.gitattributes`).
- Child processes must stay hidden and owned by the job (`processes.py`), so Stop ends the whole tree.
- `APP_VERSION` in `ytdlp_studio/version.py` is the single version. The README must show it in bold and stay at most 80 lines; tests check both.
- Update the docs page that describes a behaviour when you change it, using the labels the app shows. Keep legal text in `docs/disclaimer.md` and link to it. Every page in `docs/` must be in `nav` in `zensical.toml`; links from `docs/` to files outside it use full GitHub URLs.
- `docs/privacy.md` lists every file the app writes and every service it contacts; update it when either changes.
- Record user-visible changes under `## Unreleased` in `CHANGELOG.md`.

## Verify

See [docs/development.md](docs/development.md#setup-and-checks) for the full list. At minimum:

```powershell
.\.venv\Scripts\python.exe -m ruff check .
.\.venv\Scripts\python.exe -m pyright
.\.venv\Scripts\python.exe -B -m unittest discover -s tests -v
```

For documentation changes, also run the strict docs build from [docs/documentation.md](docs/documentation.md).
