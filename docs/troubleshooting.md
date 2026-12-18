# Troubleshooting

Find your problem below. If it is not here, see [Report a bug](#report-a-bug).

## Setup fails

**Check the basics first.** Extract the whole zip, including the `ytdlp_studio` folder, into a
folder you can write to, then double-click `Setup.cmd` and read the result it shows. You need
Windows 10 or 11 (64-bit), Python 3.10+ and internet access; see [Requirements](requirements.md).

**Windows blocks the scripts.** Check where the files came from and allow them only if you trust
them. On a work computer, follow your administrator's policy instead of working around it.
`Setup.cmd` sets an execution policy for its own PowerShell process only; it does not change the
policy of the computer.

**Setup says a certificate is not valid yet, or no longer valid.** Setup checks that PyPI can be
reached over verified HTTPS before it installs anything. This error almost always means the
clock of your PC is wrong:

1. Open **Settings > Time & language > Date & time**.
2. Turn on **Set time automatically** and check the time zone.
3. Run `w32tm /resync` in a Command Prompt opened as administrator.
4. Run `Setup.cmd` again.

Do not work around this by turning off certificate checks.

**Setup asks for Microsoft C++ Build Tools.** It should not: setup installs yt-dlp without its
optional Brotli package, which has no ready-made Windows package for some new Python versions.
If you still see this, report it as a bug.

## The app does not start

If double-clicking `yt-dlp-studio.vbs` does nothing, start the app from PowerShell in the app
folder:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\run-gui.ps1
```

To see error messages while it starts:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\run-gui.ps1 -Foreground
```

The details of a failed start are saved in `%APPDATA%\ytdlp-studio\startup-error.log`. Running
`Setup.cmd` again repairs missing packages.

## A YouTube download or conversion fails

- **No JavaScript runtime.** yt-dlp needs Deno or Node.js 22+ for YouTube. See
  [Requirements](requirements.md#javascript-runtime-for-youtube). Restart the app after installing.
- **FFmpeg or ffprobe missing.** Run `Setup.cmd` again. Setup keeps a checked copy in
  `.venv\tools\ffmpeg`; a complete pair on `PATH` also works. With FFmpeg alone, conversion may
  work but SponsorBlock cutting does not.
- **The site changed.** Update yt-dlp; see [Update yt-dlp only](updating.md#update-yt-dlp-only).
- **The video is gone or restricted.** Removed, private, age-restricted or region-locked media
  fail, whatever the app does.

Tick **Details** to see the real error from yt-dlp. A preview and a download are separate
requests, so a working preview does not guarantee a working download.

## Spotify search or artist downloads fail

- **Spotify support is not installed.** Run `Setup.cmd` again and answer **Yes**, or click
  **Install Spotify Support** in the app.
- **A short link does not preview.** Use the full `https://open.spotify.com/artist/...` link.
- **Discovery failed or stopped.** Retry it. Never treat an incomplete list as the full
  discography.
- **Search stopped working.** Search and artist releases use an unofficial Spotify client that
  can break when Spotify changes; see [Spotify and SpotAPI](disclaimer.md#spotify-and-spotapi).
  Do not share your Spotify sign-in or cookies to work around it.

The generic spotDL message hides the cause: open **Details** for the underlying yt-dlp error.
Failed tracks are saved in a report in `%APPDATA%\ytdlp-studio\reports`, and **Retry Selected**
retries just those tracks.

The Spotify downloader searches YouTube Music in English, to work around empty results with
spotDL's default client (see this
[upstream report](https://github.com/spotDL/spotify-downloader/issues/2779)). A match still does
not guarantee that the audio can be downloaded.

An artist link should show a **Discovering** row, followed by one row per release. If you see
one long-running artist row instead, close and reopen the app after an update.

## Mirroring to the NAS fails

1. Open the mirror folder in File Explorer and check that your Windows account can create files
   there.
2. Check the mirror root and the **Follow the local artist/project folder** option.
3. Retry the job, or click **Sync Now**, once the share is reachable.

Your local downloads stay available while the NAS is offline.

## Report a bug

Open an [issue](https://github.com/Dantdmnl/yt-dlp-studio/issues) with:

- the app version, and your Windows and Python versions;
- whether you used yt-dlp or spotDL;
- the steps that cause the problem;
- whether mirroring, archives and SponsorBlock were on;
- the relevant part of **Details** or `startup-error.log`.

Remove your user name, folder names and private links first; see
[Before you share a log or report](privacy.md#before-you-share-a-log-or-report). Never attach a
cookies file, `settings.json`, download archives or music.

Report security problems privately; see the
[security policy](https://github.com/Dantdmnl/yt-dlp-studio/blob/main/SECURITY.md).
