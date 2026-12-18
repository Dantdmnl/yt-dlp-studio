# Requirements

| What | Needed for | Notes |
| --- | --- | --- |
| Windows 10 or 11 (64-bit), or Linux with a desktop | Everything | CI tests Windows and Ubuntu; macOS is not tested |
| Python 3.10 or newer | Everything | CI tests 3.10 and 3.14 on Windows and 3.12 on Linux |
| Tk support for Python | The app window | Included with Python on Windows; `python3-tk` or similar on Linux |
| Internet access | Setup and downloads | Setup downloads packages from PyPI, and on Windows FFmpeg from gyan.dev |
| Deno, or Node.js 22 or newer | YouTube | See below |
| FFmpeg and ffprobe | Conversion and SponsorBlock | Installed by setup on Windows; from your distribution on Linux |
| Spotify support | Spotify links, search and artist releases | Optional; choose it during setup |
| A shared folder you can write to | NAS mirroring | Optional |

Administrator rights are not needed, except to install system packages on Linux.

## JavaScript runtime for YouTube

yt-dlp needs a JavaScript runtime to handle YouTube pages. yt-dlp Studio looks for:

- `deno` or `node` (version 22 or newer) on `PATH`;
- Deno in its standard per-user location, `~/.deno/bin` (`%USERPROFILE%\.deno\bin` on Windows).

=== "Windows"

    ```powershell
    winget install --id DenoLand.Deno --exact
    ```

=== "Linux"

    Install Node.js 22 or newer from your distribution if it is recent enough, or follow the
    [Deno installation guide](https://docs.deno.com/runtime/getting_started/installation/).

Or use the installers for [Deno](https://docs.deno.com/runtime/getting_started/installation/)
or [Node.js](https://nodejs.org/en/download). Restart the app afterwards so it sees the new
`PATH`.

## Disk space

The app and its environment take a few hundred megabytes; on Windows most of it is FFmpeg. Your
library needs whatever your downloads take; video at high quality takes much more space than
audio.
