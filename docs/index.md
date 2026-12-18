# yt-dlp Studio

yt-dlp Studio is a desktop app for Windows and Linux for downloading music and video with
[yt-dlp](https://github.com/yt-dlp/yt-dlp) and, optionally,
[spotDL](https://github.com/spotDL/spotify-downloader). Paste a link, choose a format and a
folder, and download. Advanced controls, artist release review and NAS mirroring are there when
you need them, on the same download queue.

![The Simple view: a link field, format and quality choices, a Save to folder and the download queue](assets/gui-simple.png){ loading=lazy }

!!! warning "Download only what you are allowed to download"
    The app does not give you the right to download anything. Read the
    [disclaimer and legal notice](disclaimer.md) before you use it.

## What do you want to do?

| Your situation | Start with |
| --- | --- |
| I want to install the app and download my first file | [Install and first download](getting-started.md) |
| I want to know what my computer needs | [Requirements](requirements.md) |
| I want to know what each button in the queue does | [Downloading](user-guide.md) |
| I want to find an artist and pick albums | [Search and artist releases](artists.md) |
| I want a copy of my library on a NAS, or to clean up duplicates | [Library, NAS and duplicates](library.md) |
| I want to remove sponsor segments, or use cookies or my own templates | [SponsorBlock and advanced settings](advanced.md) |
| I want to script downloads | [Command line](cli.md) |
| Something does not work | [Troubleshooting](troubleshooting.md) |
| I want to install a new version or move the app | [Updating and moving](updating.md) |
| I want to know what the app stores and sends | [Privacy and data](privacy.md) |
| I do not recognize a term | [Terms explained](glossary.md) |

## What it does

- **One queue for two downloaders.** Links from Spotify go to spotDL, everything else goes to
  yt-dlp. You can also choose the provider yourself.
- **Simple and Advanced views.** Simple shows the link, format, quality and folder. Advanced
  adds batch links, templates, subtitles, cookies, library tools and a command preview.
- **Artist releases.** Search Spotify for an artist, review albums, singles and EPs, and queue
  the releases you want, each as its own job you can retry.
- **NAS mirroring.** Downloads finish on your computer first, then completed files are copied to the
  same folder on a NAS.
- **Safe library tools.** Possible duplicates are moved to a review folder, never deleted.

## What it is not

- It is not a standalone program: it is a source zip that needs Python and a one-time setup.
- It does not download audio from Spotify. Spotify only supplies the track list and metadata;
  spotDL looks for matching audio on other services. See [Terms explained](glossary.md).
- It does not decide what you may download. You do; see the [disclaimer](disclaimer.md).

The app is a prerelease. Artist downloads in particular still need more real-world testing.
