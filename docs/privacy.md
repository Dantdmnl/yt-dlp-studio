# Privacy and data

yt-dlp Studio runs on your computer. It has no account, no telemetry and no update check, and it sends
nothing to its authors. It does contact the sites you download from and a few services it needs;
this page lists them, what the app stores, and how to remove it.

## What the app stores

### In the settings folder

The settings folder is `%APPDATA%\ytdlp-studio` on Windows and `~/.config/ytdlp-studio` on Linux
(or `$XDG_CONFIG_HOME/ytdlp-studio` when that variable is set).

| File | Contents | Removed by |
| --- | --- | --- |
| `settings.json` | Your preferences, the Save to and mirror folders, templates, extra arguments, and the **path** to a cookies file if you chose one | You |
| `reports\<job>.json` | For a failed or partly failed job: the links, the output folder, the paths of completed files and the error output of the downloader | You; they are not removed automatically |
| `reports\library-migration-*.json` | A record of renamed folders, made by the migration tool | You |
| `startup-error.log` | The technical error when the app could not start; contains paths, which include your user name | Overwritten at the next failed start, or you |

### In your library folders

| File | Contents | Removed by |
| --- | --- | --- |
| `download-archive.txt`, `spotdl-archive.txt` | Every link you downloaded with the archive on; together, a history of what you downloaded | You; turning the archive off does not delete them |
| `.studio-release.json` | Spotify album ID and title of a release folder | Deleted with the folder |
| `_duplicates_review\` | Files moved there by duplicate review | You |

Mirroring does not copy the archives or the review folder to the NAS. `.studio-release.json`
is copied with its release folder.

### In the app folder and elsewhere

- `.venv\`: Python packages and FFmpeg. Contains no personal data.
- Shortcuts on the Desktop and in the Start Menu (Windows), or
  `~/.local/share/applications/yt-dlp-studio.desktop` (Linux), if setup made them.
- A cookies file, wherever you saved it. The app reads it only when it starts a download.

The download queue and the log are kept in memory only and are gone when you close the app.

## What the app sends, and to whom

| When | To | What they see |
| --- | --- | --- |
| Preview, search, download | The site of the link, such as YouTube | Your IP address and the requested video; with a cookies file, also your account |
| Spotify links, search, artist releases | Spotify | Your IP address and what you look up. Search and artist releases use [SpotAPI](https://github.com/Aran404/SpotAPI), an **unofficial** client; see the [disclaimer](disclaimer.md#spotify-and-spotapi) |
| Spotify downloads | YouTube Music and other services spotDL searches | Your IP address and the track searched for |
| SponsorBlock on | [SponsorBlock](https://sponsor.ajay.app/) | Your IP address and the first characters of a hash of the video ID, not the ID itself |
| Setup | PyPI; on Windows also gyan.dev (FFmpeg) and, if you choose it, WinGet for Deno | Your IP address and the packages downloaded |
| Open on Source | Your web browser opens the page | As any visit to that site |

The services on this list have their own privacy policies. The authors of yt-dlp Studio receive
none of this data.

## Clipboard and preview

With **Capture links from clipboard** on (the default), the app reads the clipboard text about
every two seconds while it is open, and adds the links it finds to the link list. The text is
kept in memory only and never saved.

With **Preview pasted links** on (the default), the app contacts the site as soon as a link is
added. A private or internal link you copy can therefore be fetched without you clicking
anything. Turn off one or both options on the **Advanced** tab if that is not what you want.

## Before you share a log or report

Logs, recovery reports and `startup-error.log` can contain your user name, folder
names, links and the titles of what you downloaded. Before you attach one to a bug report:

- replace your user name and folder names with placeholders;
- remove links you do not want to share;
- never attach `settings.json`, a cookies file or download archives.

## Removing everything

1. Close the app.
2. Delete the settings folder.
3. Delete the app folder, including `.venv`, and the shortcuts or menu entry.
4. Delete your cookies file, if you made one.
5. Optional: delete `download-archive.txt`, `spotdl-archive.txt` and `.studio-release.json`
   files in your library, and the `_duplicates_review` folder.

Your downloaded media stay where they are until you delete them.

## The GDPR (AVG)

When you use the app for yourself, at home, the General Data Protection Regulation does not
apply to that use (Article 2(2)(c), the household exemption). The authors never receive your
data, so they are neither controller nor processor. If you use the app for an organization,
that organization is responsible for what it downloads and stores. See the
[disclaimer](disclaimer.md#personal-data).
