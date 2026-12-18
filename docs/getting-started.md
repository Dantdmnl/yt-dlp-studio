# Install and first download

This page takes you from the release zip to your first download in about ten minutes. Check
[Requirements](requirements.md) first if you are not sure your PC is ready.

## 1. Install Python

Install **Python 3.10 or newer, 64-bit** from
[python.org](https://www.python.org/downloads/windows/). The default installer options are fine.

## 2. Extract the release

1. Download `yt-dlp-studio-vX.Y.Z.zip` from the
   [releases page](https://github.com/Dantdmnl/yt-dlp-studio/releases).
2. Optional: check the download against the `.zip.sha256` file next to it:

    ```powershell
    Get-FileHash .\yt-dlp-studio-vX.Y.Z.zip -Algorithm SHA256
    ```

3. Extract the **whole** zip into a folder where it can stay, such as
   `%LOCALAPPDATA%\Programs\yt-dlp-studio`. Do not run it from inside the zip.

## 3. Run setup

Double-click **`Setup.cmd`**. Setup:

- asks whether you want Spotify support (you can add it later by running setup again);
- creates a private Python environment (`.venv`) in the app folder;
- installs yt-dlp and the other packages, and a checked copy of FFmpeg and ffprobe;
- adds shortcuts on the Desktop and in the Start Menu.

Setup needs internet access and normally no administrator rights. It shows its result and waits
for a key press before it closes.

For YouTube you also need **Deno** or **Node.js 22+**. If neither is found, setup offers to
install Deno with WinGet. You can also install one yourself; see [Requirements](requirements.md).

## 4. Download something

1. Open **yt-dlp Studio** from the shortcut, or double-click `yt-dlp-studio.vbs`.
2. Paste a link into **Link**. The app shows the title, source and length.
3. Choose **Audio** or **Video**, a **Format** and a **Quality**.
4. Choose a folder in **Save to**.
5. Click **Download** and follow the progress in the **Downloads** list.

Only download material you are allowed to download; see the [disclaimer](disclaimer.md).

## Next steps

- [Downloading](user-guide.md): what every queue button does, and what quality to expect.
- [Search and artist releases](artists.md): find music without a link.
- [Library, NAS and duplicates](library.md): copy downloads to a NAS automatically.
- [Troubleshooting](troubleshooting.md): when setup or a download fails.
