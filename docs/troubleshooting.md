# Troubleshooting

Find your problem below. If it is not here, see [Report a bug](#report-a-bug).

## Setup fails

**Check the basics first.** Extract the whole zip, including the `ytdlp_studio` folder, into a
folder you can write to, then run setup (`Setup.cmd` on Windows, `./setup.sh` on Linux) and read
the result it shows. See [Requirements](requirements.md) for what you need.

**Linux: tkinter, venv or FFmpeg is missing.** Setup names the package to install, such as
`python3-tk`, `python3-venv` or `ffmpeg`. Install it with your package manager and run
`./setup.sh` again.

**Linux: `Permission denied` when running `./setup.sh`.** Your archive tool dropped the file
permissions. Run `bash setup.sh`, or `chmod +x setup.sh run-gui.sh` once.

**Linux: setup says the `.venv` was made on Windows.** Use a separate copy of the app on Linux,
or run `./setup.sh --recreate`; see [Updating and moving](updating.md#move-the-app-to-another-folder).

**Windows blocks the scripts.** Check where the files came from and allow them only if you trust
them. On a work computer, follow your administrator's policy instead of working around it.
`Setup.cmd` sets an execution policy for its own PowerShell process only; it does not change the
policy of the computer.

**Setup says a certificate is not valid yet, or no longer valid.** Setup checks that PyPI can be
reached over verified HTTPS before it installs anything. This error almost always means the
clock of your computer is wrong. On Linux, check `timedatectl status`. On Windows:

1. Open **Settings > Time & language > Date & time**.
2. Turn on **Set time automatically** and check the time zone.
3. Run `w32tm /resync` in a Command Prompt opened as administrator.
4. Run `Setup.cmd` again.

Do not work around this by turning off certificate checks.

**Setup asks for Microsoft C++ Build Tools.** It should not: setup installs yt-dlp without its
optional Brotli package, which has no ready-made Windows package for some new Python versions.
If you still see this, report it as a bug.

## The app does not start

On Linux, run `./run-gui.sh` in a terminal; error messages appear there.

On Windows, if double-clicking `yt-dlp-studio.vbs` does nothing, start the app from PowerShell in
the app folder:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\run-gui.ps1
```

To see error messages while it starts:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\run-gui.ps1 -Foreground
```

The details of a failed start are saved in `startup-error.log` in the [settings folder](privacy.md#what-the-app-stores). Running setup
again repairs missing packages.

## A YouTube download or conversion fails

- **No JavaScript runtime.** yt-dlp needs Deno or Node.js 22+ for YouTube. See
  [Requirements](requirements.md#javascript-runtime-for-youtube). Restart the app after installing.
- **FFmpeg or ffprobe missing.** On Windows, run `Setup.cmd` again; it keeps a checked copy in
  `.venv\tools\ffmpeg`. On Linux, install the `ffmpeg` package. A complete pair on `PATH` works
  on both. With FFmpeg alone, conversion may
  work but SponsorBlock cutting does not.
- **The site changed.** Update yt-dlp; see [Update yt-dlp only](updating.md#update-yt-dlp-only).
- **The video is gone or restricted.** Removed, private, age-restricted or region-locked media
  fail, whatever the app does.

Tick **Details** to see the real error from yt-dlp. A preview and a download are separate
requests, so a working preview does not guarantee a working download.

## Spotify search or artist downloads fail

- **Spotify support is not installed.** Run `Setup.cmd` again and answer **Yes**, run
  `./setup.sh --spotify`, or click
  **Install Spotify Support** in the app.
- **A short link does not preview.** Use the full `https://open.spotify.com/artist/...` link.
- **Discovery failed or stopped.** Retry it. Never treat an incomplete list as the full
  discography.
- **Search stopped working.** Search and artist releases use an unofficial Spotify client that
  can break when Spotify changes; see [Spotify and SpotAPI](disclaimer.md#spotify-and-spotapi).
  Do not share your Spotify sign-in or cookies to work around it.

The generic spotDL message hides the cause: open **Details** for the underlying yt-dlp error.
Failed tracks are saved in a report in the `reports` folder of the [settings folder](privacy.md#what-the-app-stores), and **Retry Selected**
retries just those tracks.

The Spotify downloader searches YouTube Music in English, to work around empty results with
spotDL's default client (see this
[upstream report](https://github.com/spotDL/spotify-downloader/issues/2779)). A match still does
not guarantee that the audio can be downloaded.

An artist link should show a **Discovering** row, followed by one row per release. If you see
one long-running artist row instead, close and reopen the app after an update.

## Mirroring to the NAS fails

1. Open the mirror folder in your file manager and check that your account can create files
   there. On Linux, check that the share is mounted.
2. Check the mirror root and the **Follow the local artist/project folder** option.
3. Retry the job, or click **Sync Now**, once the share is reachable.

Your local downloads stay available while the NAS is offline.

## Report a bug

Open an [issue](https://github.com/Dantdmnl/yt-dlp-studio/issues) with:

- the app version, your operating system and its version, and your Python version;
- whether you used yt-dlp or spotDL;
- the steps that cause the problem;
- whether mirroring, archives and SponsorBlock were on;
- the relevant part of **Details** or `startup-error.log`.

Remove your user name, folder names and private links first; see
[Before you share a log or report](privacy.md#before-you-share-a-log-or-report). Never attach a
cookies file, `settings.json`, download archives or music.

Report security problems privately; see the
[security policy](https://github.com/Dantdmnl/yt-dlp-studio/blob/main/SECURITY.md).
