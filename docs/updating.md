# Updating and moving

## Install a new version

1. Close the app.
2. Back up anything important.
3. Extract the new release zip over the existing app folder.
4. Run `Setup.cmd` again. Choose Spotify support again if you use it.

Your settings stay in `%APPDATA%\ytdlp-studio`. Setup does not touch your music or NAS files.
See the [changelog](https://github.com/Dantdmnl/yt-dlp-studio/blob/main/CHANGELOG.md) for what
changed.

If the app was still open while you updated, close it and start it again so it uses the new
files.

## Update yt-dlp only

Sites change often, and a download that suddenly fails is often fixed by a newer yt-dlp.
Running `Setup.cmd` again does **not** update a yt-dlp that is already installed. Update it from
PowerShell in the app folder, with the app closed:

```powershell
.\.venv\Scripts\python.exe -m pip install --upgrade -r requirements.txt
```

This updates yt-dlp and its helpers within the versions the app supports.

## Move the app to another folder

The `.venv` folder cannot be moved: it contains the absolute path of the app folder. After
moving the app, rebuild only the environment, from PowerShell in the new folder:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -Recreate -Spotify -Shortcuts
```

Leave out `-Spotify` if you do not use it. `-Recreate` deletes the app's `.venv` and builds it
again; do not use it as a normal update step. Shortcuts made earlier still point to the old
folder; `-Shortcuts` makes new ones.

If Python was removed or moved, install a supported version first; see
[Requirements](requirements.md).
