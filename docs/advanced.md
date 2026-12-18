# SponsorBlock and advanced settings

## SponsorBlock

[SponsorBlock](https://sponsor.ajay.app/) is a community database of segments in YouTube videos.
With **SponsorBlock** on (Simple view), or **Remove sponsors, outros and non-music** on the
**Cleanup** tab (Advanced), both downloaders cut these segments out before the file is mirrored.
It is on by default for new settings and covers:

sponsors, self-promotion, intros, outros, previews, filler, reminders to like and subscribe, and
non-music sections in music videos.

Good to know:

- Only segments that someone has submitted for that exact video are cut. It is not automatic
  ad detection; untagged parts and other sites are left as they are.
- Turning the option on or off does not change files you already downloaded.
- Cutting needs both FFmpeg and ffprobe. Setup installs them on Windows; on Linux, install
  the `ffmpeg` package. The app reports when one is missing.

## Advanced settings

The **Advanced** tab in the Advanced view holds options most people do not need.

### Clipboard and preview

| Setting | Default | What it does |
| --- | --- | --- |
| **Capture links from clipboard** | On | Every two seconds the app reads the clipboard text and adds any links it finds |
| **Preview pasted links** | On | Fetches information about a pasted link from the site as soon as you paste it |

The clipboard text stays in memory and is not saved. Turn capture off if you copy links you do
not want the app to see or contact, such as private or internal links. See
[Privacy and data](privacy.md#clipboard-and-preview).

### Cookies

Some videos are only available when you are signed in. You can give yt-dlp and spotDL a cookies
file exported from your browser.

!!! danger "A cookies file is your sign-in"
    Anyone with the file can use your account. Keep it outside the app folder, never share it
    or attach it to a bug report, and delete it when you no longer need it. Downloading with an
    account can also break the platform's terms and put that account at risk; see the
    [disclaimer](disclaimer.md#platform-terms).

The app stores only the path to the file, not its contents.

### Templates and extra arguments

- **Filename template**: yt-dlp's
  [output template](https://github.com/yt-dlp/yt-dlp#output-template), for example
  `%(artist,creator,uploader|Unknown)s - %(title)s.%(ext)s`.
- **Spotify filename**: spotDL's own format, for example `{artists} - {title}.{output-ext}`.
- **Extra yt-dlp args** and **Extra spotDL args**: passed to the downloader as they are. They can change what the
  downloader does; check the result with **Preview Command** before you download.

### Other yt-dlp options

On the **Format** tab: embed thumbnail, embed metadata, download subtitles, keep source files,
allow playlists, download archive and filesystem-safe names. These apply to yt-dlp only.
