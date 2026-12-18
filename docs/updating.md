# Updating and moving

## Install a new version

1. Close the app.
2. Back up anything important.
3. Extract the new release zip over the existing app folder.
4. Run setup again: double-click `Setup.cmd` (Windows) or run `./setup.sh` (Linux).

Your settings stay in `%APPDATA%\ytdlp-studio` (Windows) or `~/.config/ytdlp-studio` (Linux).
Setup does not touch your music or NAS files. If Spotify support is installed, setup keeps it
and updates it. See the
[changelog](https://github.com/Dantdmnl/yt-dlp-studio/blob/main/CHANGELOG.md) for what changed.

If the app was still open while you updated, close it and start it again so it uses the new
files.

## Update yt-dlp only

Sites change often, and a download that suddenly fails is often fixed by a newer yt-dlp. Close
the app and run setup again: since version 0.3.0 it updates yt-dlp, and Spotify support if you
have it, to the newest versions the app supports.

## Move the app to another folder

The `.venv` folder cannot be moved: it contains the absolute path of the app folder. After
moving the app, rebuild only the environment, from a terminal in the new folder:

=== "Windows"

    ```powershell
    powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -Recreate -Spotify -Shortcuts
    ```

    Leave out `-Spotify` if you do not use it. Shortcuts made earlier still point to the old
    folder; `-Shortcuts` replaces them.

=== "Linux"

    ```bash
    ./setup.sh --recreate --spotify --menu-entry
    ```

    Leave out `--spotify` if you do not use it. `--menu-entry` points the menu entry at the new
    folder.

`--recreate` and `-Recreate` delete the app's `.venv` and build it again; do not use them as a
normal update step. If Python was removed or moved, install a supported version first; see
[Requirements](requirements.md).

Use a separate copy of the app on each operating system. Setup on Linux refuses to replace a
`.venv` made on Windows unless you add `--recreate`.
