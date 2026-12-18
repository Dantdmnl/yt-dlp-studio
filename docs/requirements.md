# Requirements

| What | Needed for | Notes |
| --- | --- | --- |
| Windows 10 or 11, 64-bit | Everything | Other systems are not tested |
| Python 3.10 or newer, 64-bit | Everything | From [python.org](https://www.python.org/downloads/windows/); CI tests 3.10 and 3.12 |
| Internet access | Setup and downloads | Setup downloads packages from PyPI and FFmpeg from gyan.dev |
| Deno, or Node.js 22 or newer | YouTube | Setup can install Deno with WinGet; see below |
| FFmpeg and ffprobe | Conversion and SponsorBlock | Installed and checked by setup |
| Spotify support | Spotify links, search and artist releases | Optional; choose it during setup |
| A shared folder you can write to | NAS mirroring | Optional |

Administrator rights are normally not needed.

## JavaScript runtime for YouTube

yt-dlp needs a JavaScript runtime to handle YouTube pages. yt-dlp Studio looks for:

- `deno` or `node` (version 22 or newer) on `PATH`;
- Deno in its standard per-user location, `%USERPROFILE%\.deno\bin\deno.exe`.

To install Deno yourself:

```powershell
winget install --id DenoLand.Deno --exact
```

Or use the installers for [Deno](https://docs.deno.com/runtime/getting_started/installation/)
or [Node.js](https://nodejs.org/en/download). Restart the app afterwards so it sees the new
`PATH`.

## Disk space

The app and its environment take a few hundred megabytes, most of it FFmpeg. Your library needs
whatever your downloads take; video at high quality takes much more space than audio.
