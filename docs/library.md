# Library, NAS and duplicates

## Mirror to a NAS

Mirroring copies completed downloads to a second location, usually a NAS. Downloads always
finish on your computer first.

1. Choose a local **Save to** folder.
2. Tick **Mirror to NAS** (Simple) or **Mirror completed downloads to a second library** on the
   **Sync** tab (Advanced), and choose the mirror folder, for example `\\NAS\Media\Music`.

With **Follow the local artist/project folder** on (the default), the app remembers which local
folder belongs to the mirror folder you choose, and later local folders keep their whole path below
it. Choose the mirror of the folder shown under **Save to**, or a folder above it with the same name:

| Save to when you choose | Mirror you choose | Later Save to | Files are copied to |
| --- | --- | --- | --- |
| `D:\Music` | `\\NAS\Media\Music` | `D:\Music\Covers\Artist` | `\\NAS\Media\Music\Covers\Artist` |
| `D:\Music\Covers\Artist` | `\\NAS\Media\Music\Covers\Artist` | `D:\Music` | `\\NAS\Media\Music` |
| `D:\Music\Covers\Artist` | `\\NAS\Media\Music` | `D:\Music\Other` | `\\NAS\Media\Music\Other` |
| `D:\Downloads\Artist` | `\\NAS\Audio` (another name) | `D:\Downloads\Band` | `\\NAS\Audio\Band` |

A local folder outside the remembered part, such as one on another drive, goes into the mirror
with its own folder name. **Mirror to** (Simple) and **Mirror folder** (Sync tab) always show where
files will go. Turn the option off on the **Sync** tab to copy straight into the folder you chose.
The [artist layout](artists.md#artist-layout) applies on both sides.

The mirror can never be the local folder, or a folder inside or around it: **Browse** refuses such a
folder, and a download stops before it starts and names both folders.

How mirroring behaves:

- Missing folders on the NAS are created. Your account must be allowed to write there. On
  Linux, mount the share first (for example under `/mnt/nas`) and choose that folder.
- Each file is copied to a temporary name and then renamed, so the NAS never holds a half-copied
  file.
- A file whose copy on the NAS has the same size and modification time is skipped without being
  read, so a mirror of a large library stays fast. A copy with the same size but another time is
  compared once by content; if it matches, its time is corrected and it is skipped from then on.
- Partial downloads, download archives and the `_duplicates_review` folder are not copied.
- If the NAS is offline, the local download stays. Retry the job or click **Sync Now** later.
- Mirroring only copies. It never deletes files on the NAS that are not in your local library.
  It is not a two-way sync.

Local and mirror folders must be different folders.

## Download archives

With **Download archive file** on, each downloader keeps a list of what it already downloaded
and skips those links next time:

| Downloader | Archive file |
| --- | --- |
| yt-dlp | `download-archive.txt` |
| spotDL | `spotdl-archive.txt` |

The archives are in your library folder. Turning the option off stops using and creating them,
but does not delete them. An archive only knows the exact links it saw; a re-upload or the same
song from the other downloader is not recognized.

spotDL also scans the tagged songs already in the folder and skips matches. With album folders,
archives and scans are per release, so a song can appear on several albums on purpose.

## Find and review duplicates

**Duplicate review**, on the **Cleanup** tab, looks at all supported media in the library,
whichever downloader made it.

| Method | Finds | Certainty |
| --- | --- | --- |
| **Exact files only** | Files whose bytes are identical | Certain |
| Exact files only off | Also files whose title and metadata look like the same song | A suggestion; check every match |

1. Click **Scan Only** first and look at the candidates in the log.
2. **Move to Review Folder** moves the candidates to a `_duplicates_review` folder. Nothing is deleted.
   A file that cannot be moved, for example because a player has it open, stays where it is and
   the log says so; the other candidates are still moved.
3. Check the review folder and delete what you do not want yourself.

Keep a backup before library maintenance.

**Move exact duplicates after downloads** uses exact matches only. When duplicates are also
handled on the mirror, a copy on the NAS is moved only after its bytes are checked against the local
duplicate; a different recording on the NAS is left alone.

No method can promise that a playlist contains no two recordings of the same song.

## Older folder names

Libraries from before version 0.2.1 can have release folders with a Spotify ID in the name.
The app still recognizes them. To rename them to the readable layout, see
[Legacy folder migration](development.md#legacy-folder-migration); this needs a Git checkout.
