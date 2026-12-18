# Search and artist releases

Search and artist releases need **Spotify support**. Choose it during setup, or run setup again
with Spotify support: `Setup.cmd` (answer **Yes**) or `./setup.sh --spotify`. Ordinary downloads work without it.

!!! info "Spotify supplies the list, not the audio"
    Spotify provides the catalogue: artists, releases, track lists and metadata. spotDL then
    searches other services, mainly YouTube Music, for matching audio. That metadata does not
    give you permission to download the audio; see the [disclaimer](disclaimer.md).

## Search

1. Click **Find Music / Artist** (Simple) or open the **Find Music** tab (Advanced).
2. Choose **Spotify** or **YouTube**, and on Spotify **Tracks** or **Artists**.
3. Choose 25, 50 or 100 results and search.
4. **Load More** adds the next page and skips links that are already in the list.

Rankings and availability are decided by YouTube and Spotify and can change between searches.

## Browse an artist's releases

1. Search Spotify for **Artists**, select the artist and click **Browse Discography**. You can
   also enter a full `https://open.spotify.com/artist/...` link.
2. The app loads the complete catalogue before it shows anything. If a page is missing or
   repeated, you get an error instead of a partial list; try again.
3. Filter on **Albums**, **Singles / EPs** or **Compilations**.
4. Click **Download Selected**, or **Download Filtered Releases** for the whole visible list.

The browser prepares the jobs in the background and closes once they are in the queue. Close
the browser or click cancel while it prepares to add nothing.

### What counts as a release

- **One edition per release** is selected by default. **All editions** adds deluxe, remastered
  and other editions, which repeat many songs on purpose. A track count is therefore not the
  number of different songs.
- Only the artist's **own releases** are included, not guest appearances on other artists'
  releases, and only what Spotify offers in your region.

### Paste an artist link directly

You can also paste an artist link into the normal **Link** field. The queue then shows a
**Discovering** row while the app loads the catalogue, and replaces it with one job per release
before anything downloads. If discovery fails, the row stays as a failed job you can retry.
Browsing first gives you more control over which releases you get.

## Artist layout

Choose **Artist layout** under **Save to** (Simple), on the **Library** tab (Advanced) or in the
artist browser. The choice is the same in all three places and is saved.

| Layout | Folders and files | Use it when |
| --- | --- | --- |
| **Album folders** | `YEAR - Album Title\01 - Song.mp3`; a second edition with the same title gets `(edition 2)` | You want every release and edition kept apart |
| **One folder** | `Artist - Song.mp3` directly in Save to | You want a flat list of songs |

Good to know:

- With **Album folders**, each release folder has a small `.studio-release.json` file that
  tells editions apart. Keep it with the folder. Older folders with a Spotify ID in their name
  are still recognized.
- With **One folder**, existing files are skipped, not overwritten. Two editions with a song of
  the same name therefore end up as one file. Use Album folders to keep every edition.
- Changing the layout affects new jobs only. Existing files are not moved, and jobs already in
  the queue keep their layout.
- The NAS mirror follows the same layout; see [Library, NAS and duplicates](library.md).

## When a release partly fails

A release job that completes some tracks but not others:

- keeps and mirrors the tracks that downloaded and play correctly;
- stays marked as **failed**, so it is not mistaken for a complete album;
- saves a recovery report in the `reports` folder of the [settings folder](privacy.md#what-the-app-stores);
- lets **Retry Selected** fetch only the failed tracks.

Stopping a download keeps the local files but does not start mirroring. Use **Sync Now** on the
**Sync** tab afterwards if you want them on the NAS.
