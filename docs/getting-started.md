# Install and first download

This page takes you from the release zip to your first download in about ten minutes. Check
[Requirements](requirements.md) first if you are not sure your computer is ready.

## 1. Install Python and the system tools

=== "Windows"

    Install **Python 3.10 or newer, 64-bit** from
    [python.org](https://www.python.org/downloads/windows/). The default installer options are
    fine. Setup installs FFmpeg for you.

=== "Linux"

    Install Python with Tk support, the venv module and FFmpeg from your distribution. On
    Debian and Ubuntu:

    ```bash
    sudo apt install python3 python3-venv python3-tk ffmpeg
    ```

    On Fedora: `sudo dnf install python3 python3-tkinter ffmpeg`. On Arch:
    `sudo pacman -S python tk ffmpeg`. Python 3.10 or newer is required.

## 2. Extract the release

1. Download `yt-dlp-studio-vX.Y.Z.zip` from the
   [releases page](https://github.com/Dantdmnl/yt-dlp-studio/releases).
2. Optional: check the download against the `.zip.sha256` file next to it, with
   `Get-FileHash .\yt-dlp-studio-vX.Y.Z.zip -Algorithm SHA256` on Windows or
   `sha256sum yt-dlp-studio-vX.Y.Z.zip` on Linux.
3. Extract the **whole** zip into a folder where it can stay, such as
   `%LOCALAPPDATA%\Programs\yt-dlp-studio` on Windows or `~/.local/opt/yt-dlp-studio` on Linux.
   Do not run it from inside the zip.

## 3. Run setup

=== "Windows"

    Double-click **`Setup.cmd`**. It shows its result and waits for a key press before it
    closes.

=== "Linux"

    Open a terminal in the app folder and run:

    ```bash
    ./setup.sh
    ```

    If your file manager extracted the zip without permissions, run `bash setup.sh` instead.
    Run `./setup.sh --help` for the options, such as `--spotify` and `--yes`.

Setup:

- asks whether you want Spotify support (you can add it later by running setup again);
- creates a private Python environment (`.venv`) in the app folder;
- installs or updates yt-dlp and the other packages;
- on Windows, installs a checked copy of FFmpeg and ffprobe; on Linux, checks that they are
  installed;
- adds shortcuts on the Desktop and in the Start Menu (Windows), or an application menu entry if
  you want one (Linux).

Setup needs internet access and no administrator rights.

For YouTube you also need **Deno** or **Node.js 22+**. If neither is found, setup on Windows
offers to install Deno with WinGet; on Linux it tells you how. See
[Requirements](requirements.md#javascript-runtime-for-youtube).

## 4. Download something

1. Open **yt-dlp Studio**: from the shortcut or menu entry, by double-clicking
   `yt-dlp-studio.vbs` (Windows), or with `./run-gui.sh` (Linux).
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
