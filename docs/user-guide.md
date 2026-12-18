# Downloading

The app starts in the **Simple** view. Switch to **Advanced** at the top right for more
controls; both views use the same queue and settings.

## Download one link

1. Paste a link into **Link**, or click **Paste**.
2. The app shows a preview: title, source, length or the number of items in a playlist. The
   preview fetches information only, no media. If the preview fails, you can still try the
   download.
3. Choose **Audio** or **Video**, a **Format**, a **Quality** and a **Save to** folder.
4. Click **Download**.

Editing the link cancels a preview that is still running. If you prefer to start previews
yourself, turn off **Preview pasted links** in Advanced; see
[SponsorBlock and advanced settings](advanced.md#clipboard-and-preview).

## Download many links

In **Advanced**, open the **Links** tab:

1. Paste links into the field and click **Add Links**, or click **Clipboard** to add every link
   on the clipboard.
2. Leave the provider on **Auto** to send Spotify links to spotDL and other links to yt-dlp.
3. Click **Start Download**.

**Preview Command** shows the exact command the app will run, without downloading.

## The download queue

Every job remembers the settings it was added with: folder, format, provider, archive and
mirror. Changing a setting afterwards only affects new jobs.

The counter shows **Queued** (waiting) and **Active** (running) jobs separately.

| Button | What it does | What it does not do |
| --- | --- | --- |
| **Stop Downloads** | Stops the running job, the waiting jobs and any artist discovery in progress | Restart them; add them again to retry |
| **Cancel Queued** | Removes the waiting jobs and any discovery in progress | Stop the job that is running |
| **Retry Selected** | Retries the selected failed job. For Spotify it retries only the tracks that failed, with the original settings | Redo tracks that already succeeded |
| **Open Folder** | Opens the folder of the selected job | |
| **Remove Finished** | Clears finished, failed and cancelled jobs from the list | Delete any downloaded file |

Tick **Details** in the Simple view to see the log of the running job. In Advanced the log is
always visible; **Copy Log** copies it.

!!! note "The queue is not saved"
    The queue lives only as long as the app is open. Keep the links you may need later.

## Formats and quality

| Choice | Options |
| --- | --- |
| Audio formats | MP3, M4A, Opus, FLAC |
| Video | Presets up to a maximum resolution, such as 1080p MP4 |

Quality is a ceiling, not a promise:

- **Video quality** is the highest resolution the app will take. It never upscales.
- **FLAC** stores the audio losslessly, but cannot restore quality that the source already
  lost. A FLAC file made from a YouTube stream is no better than that stream.
- **A higher MP3 bitrate** does not improve the source recording; it only makes the file larger.

Spotify downloads use spotDL's own settings for metadata, cover art, bitrate and file names.
yt-dlp's filename templates, subtitles and "keep source files" do not apply to them. spotDL
finds audio by matching, so the result can be a different recording than the one on Spotify;
listen to unfamiliar matches.

## Where things end up

- Downloads go to the **Save to** folder, or to a subfolder per album; see
  [artist layout](artists.md#artist-layout).
- With **Mirror to NAS** on, completed files are copied to your NAS afterwards; see
  [Library, NAS and duplicates](library.md).
- Settings are saved when you click **Save Settings**, start a download or close the app; see
  [Privacy and data](privacy.md) for what is stored where.
