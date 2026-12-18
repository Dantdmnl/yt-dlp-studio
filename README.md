# yt-dlp Studio

A desktop app for Windows and Linux for downloading music and video with yt-dlp and,
optionally, spotDL. Paste a link, choose a format and a folder, and download. Review an artist's
releases, cut sponsor segments and mirror your library to a NAS from the same queue.

Version **0.3.1**, a public prerelease. Distributed as a source zip, not a standalone program.
Not affiliated with yt-dlp, YouTube, Spotify or spotDL.

![yt-dlp Studio Simple view](docs/assets/gui-simple.png)

> [!WARNING]
> The app does not give you the right to download anything. Only download material you made,
> have permission for, or that its source licenses for downloading. Downloading from an unlawful
> source is not allowed in the EU, and platform terms such as YouTube's restrict downloading.
> Read the [disclaimer and legal notice](docs/disclaimer.md) first.

## Get started

1. Install **Python 3.10 or newer**. On Linux, also install Tk support and FFmpeg, for example
   `sudo apt install python3-venv python3-tk ffmpeg`.
2. Download the zip from [Releases](https://github.com/Dantdmnl/yt-dlp-studio/releases) and
   extract the **whole** zip into a permanent folder.
3. Run setup: double-click **`Setup.cmd`** on Windows, or run **`./setup.sh`** on Linux.
4. Open **yt-dlp Studio** from the shortcut or menu entry.

For YouTube you also need Deno or Node.js 22+. Run setup again to update yt-dlp. The full steps
are in [Install and first download](docs/getting-started.md).

## Documentation

| Topic | Page |
| --- | --- |
| Install, requirements, updating | [Getting started](docs/getting-started.md), [Requirements](docs/requirements.md), [Updating and moving](docs/updating.md) |
| Using the app | [Downloading](docs/user-guide.md), [Search and artist releases](docs/artists.md), [Library, NAS and duplicates](docs/library.md), [SponsorBlock and advanced settings](docs/advanced.md) |
| Scripting | [Command line](docs/cli.md) |
| Problems | [Troubleshooting](docs/troubleshooting.md) |
| Privacy and legal | [Privacy and data](docs/privacy.md), [Disclaimer and legal notice](docs/disclaimer.md) |
| Contributing | [Development](docs/development.md), [Contributing](CONTRIBUTING.md), [Security policy](SECURITY.md) |

## Features

- **Simple and Advanced views** on one queue; every job keeps its own settings and can be retried.
- **Spotify artist releases:** search an artist, filter albums, singles and EPs, and queue the
  releases you want. Spotify supplies metadata only; spotDL finds matching audio elsewhere.
- **SponsorBlock** cuts community-tagged sponsors, intros, outros and non-music sections.
- **NAS mirroring:** downloads finish locally, then completed files are copied to the NAS.
- **Safe library tools:** duplicates are moved to a review folder, never deleted.

## Privacy

No account, no telemetry, nothing sent to the authors. Settings and failure reports are stored
in `%APPDATA%\ytdlp-studio` (Windows) or `~/.config/ytdlp-studio` (Linux); download archives in
your library list what you downloaded. See [Privacy and data](docs/privacy.md) for every file,
every service the app contacts, and how to remove everything.

## License

The source code is available under the [MIT License](LICENSE). yt-dlp, spotDL, SpotAPI, FFmpeg
and the services they use have their own licenses and terms. See the [changelog](CHANGELOG.md)
for what changed in each version.
