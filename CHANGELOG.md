# Changelog

## 0.3.2 - 2026-12-18

- Mirror nested folders to the matching place: the app remembers which local folder belongs to the mirror you choose, so `D:\Music\Covers\Artist` goes to `\\NAS\...\Music\Covers\Artist` instead of `\\NAS\...\Artist`, whichever of those folders you chose the mirror from. Existing settings are carried over.
- Refuse the local folder, or a folder inside or around it, as mirror under **Browse**, and name both folders when a download stops for that reason.
- Show an error from **Download Selected** in Find Music in a dialog and in the main window, which kept saying *Preparing download jobs...*.

## 0.3.1 - 2026-12-18

- Write the release checksum file with Unix line endings, so `sha256sum -c` accepts it on Linux.
- Fix a download staying on **Syncing** for minutes with a large library: mirroring read every file that was already on the NAS in full to compare it. It now skips a copy with the same size and modification time without reading it, and compares by content only when the size matches but the time does not.
- Make duplicate review after a download fast: with **Exact files only**, only files that share a size are hashed, instead of every file in the library.
- Keep going when a duplicate cannot be moved, for example because a player has it open: the file stays in place with a message, the other duplicates are still moved and the download no longer ends as **Failed** without mirroring.
- Show **Syncing** while a partly successful download is reviewed and mirrored, not only after a complete one.

## 0.3.0 - 2026-12-18

- Add Linux support: `setup.sh` installs or updates the app, checks Python, Tk, FFmpeg and a JavaScript runtime, and can add an application menu entry; `run-gui.sh` starts it. Settings follow the XDG location (`~/.config/ytdlp-studio`), folders open in the desktop's file manager and repair messages name the right setup command for each platform.
- Running setup again now updates yt-dlp, and Spotify support if installed, within the supported version ranges, so a site change can be fixed without a new release. Setup keeps existing Spotify support without asking again.
- Show a dialog when the app cannot start on Linux, and use native fonts outside Windows.
- `install.ps1` accepts `-Python` to choose the interpreter.
- Retry the FFmpeg download on Windows up to three times when the server is busy or the network drops, instead of failing setup at the first error.
- Ship `setup.sh` and `run-gui.sh` in the release zip with Unix line endings and execute permissions.
- Test both setup scripts in CI on Windows (Python 3.10 and 3.14) and Linux (Python 3.12, GUI under Xvfb), with and without Spotify support; lint with stricter Ruff rules and ShellCheck; pin all workflow actions to commit hashes and add Dependabot.
- Add a documentation website, built with Zensical and published to GitHub Pages, with task-based pages for downloading, artist releases, the library, advanced settings, updating and a glossary.
- Add a privacy page that lists every file the app stores, every service it contacts and how to remove everything.
- Add a disclaimer and legal notice covering warranty, affiliation, copyright in the EU and the Netherlands, platform terms, the unofficial Spotify client and the GDPR.
- Correct the update instructions: running setup again does not update an installed yt-dlp.
- Shorten the README and add contributing, security and agent guidelines.

## 0.2.3 - 2026-10-19

- Clarify that downloads, conversion and mirroring require user authorization and remain subject to local law, source licenses and platform terms.
- Explain that Spotify metadata lookup does not authorize downloading matching audio from external services.
- Add official third-party terms guidance to the README, user guide, CLI documentation and troubleshooting guide.

## 0.2.2 - 2026-10-19

- Avoid native C++ builds during setup by omitting yt-dlp's optional Brotli dependency from core requirements.
- Detect PyPI TLS and system-clock failures before pip installation and provide actionable repair guidance.
- Offer an explicit WinGet installation path for Deno during interactive setup.
- Detect Deno installed in the standard per-user location even when the current PATH is stale.
- Add a temporary VBS loading status while the hidden launcher starts the GUI.
- Improve runtime, setup and troubleshooting documentation and add regression coverage.

## 0.2.1 - 2026-10-10

- Expose shared Album folders / One folder choices in Simple, Advanced and the artist browser, preserving saved preferences and queued-job snapshots.
- Keep flat artist filenames inside the chosen local/NAS roots even when custom templates contain subfolders; retain separate release statuses and optional shared archives.
- Expand layout, native filename, mirror idempotence, persistence, CLI and retry tests.
- Resolve Windows short-path aliases before mirroring, preserve readable filenames and reject files outside the chosen library.
- Expand directly pasted artist links into visible release jobs before downloading, with cancellable discovery and separate active/pending counts in both views.
- Prevent Spotify discovery's import-time native shell popup and hide dependency shell calls in GUI/background hosts.
- Keep releases private and marked prerelease pending full artist-download acceptance; the old 0.2.0 ZIP does not contain these fixes.
- Prepare discography queues off the UI thread and close the browser after successful queueing.
- Hide nested synchronous/async FFmpeg and runtime children; retain Windows process-tree ownership after parent exit.
- Stop active and pending downloads together without automatic restart; distinguish pending-only cancellation.
- Use English YouTube Music lookup as a scoped compatibility fix while retaining native spotDL matching.
- Surface original extraction errors, persist recovery reports, retry failed tracks and mirror validated audio from partial albums.
- Use readable release folders with internal edition identity; add hash-validated, reversible local/NAS migration tooling.
- Add responsive GUI, child-process, partial-download, naming and migration safety regressions.

## 0.2.0 - 2026-10-10

- Added double-click setup with optional Spotify selection, shortcuts, clearer repair guidance and JavaScript runtime feedback.
- Simplified the quick start and separated the user guide, CLI examples and troubleshooting documentation.
- Expanded private-data/download/cache ignore rules, moved development artifacts under build, and added repository hygiene checks.
- Added private-file leak tests, SHA-256 release checksums and test-gated release packaging.
- Added a ClipGrab-inspired paste/preview/download flow, separate format/quality selectors, metadata-only previews, and artist review.
- Added debounced, cancellable previews with stale-response protection and optional automatic inspection.
- Added queue folder access and terminal-entry cleanup without deleting downloads.
- Organized runtime code into the `ytdlp_studio` package, retained existing launchers and CLI commands, and centralized the version.
- Fixed masked yt-dlp post-processing failures, unbounded video-quality fallbacks, misleading maintenance success, and delayed queue events after removal.
- Hardened Spotify ID/count validation, process-tree cancellation, installer deletion boundaries, and silent-launch feedback.
- Added hermetic GUI, preview, CLI, media-tools, and runnable-release tests; added lint/coverage and a Python 3.10/3.12 CI matrix.
- Added an allowlisted source-release builder with version/tag matching and updated user/contributor/release docs.

## 0.1.0 - Initial Development

- Added paged Spotify track/artist and YouTube search with 25/50/100-result pages, Load More, cancellation, and unique result handling.
- Added complete paged artist release discovery, release-type filters including EPs, optional alternate editions, and `--discography` CLI support.
- Added separate retryable album jobs, collision-resistant album folders, and matching NAS album hierarchy; preserved archive and flat-folder options.
- Added discovery validation and regression tests for capped/repeated pages, same-title editions, cancellation, Unicode, GUI pagination, and album mirrors.

- Added a default Simple download view with shared format, destination, SponsorBlock, and NAS controls; retained Advanced mode and optional log details.

- Enabled SponsorBlock removal for new settings, with a shared Cleanup control for sponsors, outros, and non-music sections.
- Added `--no-sponsorblock`, complete FFmpeg/ffprobe installation with checksum verification, and actual segment-cutting checks.
- Passed the media-tools path to spotDL's native SponsorBlock processors as well as its converter.

- Added optional spotDL installation, automatic Spotify routing, and separate Spotify settings.
- Added YouTube/Spotify music search, a visible session queue, retry, and pending-job cancellation.
- Added manual mirroring and validation of local/NAS folder combinations.
- Protected mirror files with atomic replacement and excluded archives and duplicate review files.
- Fixed silent-process cancellation and added job failure recovery and regression checks.
- Limited automatic duplicate cleanup to byte-identical recordings.

- Added the Tkinter GUI for yt-dlp downloads with clipboard link detection.
- Added ttkbootstrap-powered visual styling, a professional app header, tabbed settings, and a cleaner activity panel.
- Added audio/video presets, metadata and thumbnail embedding, cookies support, SponsorBlock, and archive toggling.
- Added optional sync to a second folder, including matched artist/project folders for NAS-style libraries.
- Added duplicate review tooling for mixed yt-dlp and other music downloader libraries.
- Added hidden-window launch scripts, foreground debug launch, and optional Desktop/Start Menu shortcuts.
- Improved installer and launcher feedback, including first-run setup prompts and clearer repair guidance.
- Added installer pause behavior for manual runs, with `-NoPause` for launchers and automation.
- Added a GitHub release workflow that packages the app into a zip when a `v*` tag is pushed.
