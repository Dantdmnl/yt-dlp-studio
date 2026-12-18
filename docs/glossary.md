# Terms explained

Short explanations of the words these pages use, in alphabetical order.

**Artist layout**
:   How releases of an artist are stored: in a folder per album (**Album folders**) or all songs
    in one folder (**One folder**). See [Artist layout](artists.md#artist-layout).

**Cookies file**
:   A text file exported from your browser that holds your sign-in to a site. yt-dlp can use it
    to download as if you were signed in. Treat it like a password; see
    [Cookies](advanced.md#cookies).

**Deno, Node.js**
:   Programs that run JavaScript. yt-dlp needs one of them for YouTube. See
    [Requirements](requirements.md#javascript-runtime-for-youtube).

**Discography**
:   All releases of one artist. In this app: the artist's own albums, singles, EPs and
    compilations on Spotify, not guest appearances.

**Download archive**
:   A text file in which a downloader writes every link it downloaded, so it can skip them next
    time. See [Download archives](library.md#download-archives).

**Edition**
:   One version of a release. A deluxe or remastered album is another edition of the same
    release, often with mostly the same songs.

**FFmpeg, ffprobe**
:   Programs that convert audio and video and read their details. Needed for format conversion
    and SponsorBlock. Setup installs both.

**Mirror**
:   A copy of your library in a second place, usually a NAS. The app copies completed downloads
    there; it never deletes there. See [Mirror to a NAS](library.md#mirror-to-a-nas).

**NAS**
:   Network-attached storage: a storage device or shared folder on your network, reached through
    a path such as `\\NAS\Media`.

**Provider**
:   The downloader that handles a link: yt-dlp or spotDL. With **Auto**, Spotify links go to
    spotDL and everything else to yt-dlp.

**Release**
:   An album, single, EP or compilation.

**SponsorBlock**
:   A community database of sponsor and other segments in YouTube videos, used to cut them out.
    See [SponsorBlock](advanced.md#sponsorblock).

**spotDL**
:   A downloader that reads a track list and metadata from Spotify, then searches other services,
    mainly YouTube Music, for matching audio. It does not download audio from Spotify.

**SpotAPI**
:   An unofficial library this app uses for Spotify search and artist releases. See
    [Spotify and SpotAPI](disclaimer.md#spotify-and-spotapi).

**yt-dlp**
:   The open-source downloader that does most of the work in this app. It supports
    [many sites](https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md).

**`.venv`**
:   The private Python environment in the app folder that holds yt-dlp, spotDL, FFmpeg and the
    other packages. Setup makes it; it cannot be moved. See [Updating and moving](updating.md).
