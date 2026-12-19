"""Platform-specific locations, repair hints and desktop integration."""

from __future__ import annotations

import os
import subprocess
import sys
from pathlib import Path

IS_WINDOWS = os.name == "nt"
EXECUTABLE_SUFFIX = ".exe" if IS_WINDOWS else ""


def config_dir() -> Path:
    """%APPDATA% on Windows; $XDG_CONFIG_HOME (default ~/.config) elsewhere."""
    if IS_WINDOWS and os.environ.get("APPDATA"):
        return Path(os.environ["APPDATA"]) / "ytdlp-studio"
    return Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config") / "ytdlp-studio"


def setup_hint(spotify: bool = False) -> str:
    """The step a user takes to install or repair the environment, as a lowercase phrase."""
    if IS_WINDOWS:
        return "run Setup.cmd again and answer Yes to Spotify support" if spotify else "run Setup.cmd again"
    return "run ./setup.sh --spotify" if spotify else "run ./setup.sh"


def ffmpeg_hint() -> str:
    """Setup installs FFmpeg on Windows; on Linux it comes from the distribution."""
    if IS_WINDOWS:
        return setup_hint()
    return "install FFmpeg with your package manager, for example: sudo apt install ffmpeg"


def open_folder(path: Path) -> None:
    """Open a folder in the platform's file manager."""
    # sys.platform lets type checkers on other systems see that os.startfile exists here.
    if IS_WINDOWS and sys.platform == "win32":
        os.startfile(path)
        return
    opener = "open" if sys.platform == "darwin" else "xdg-open"
    try:
        subprocess.Popen([opener, str(path)], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                         start_new_session=True)
    except FileNotFoundError as exc:
        raise OSError(f"{opener} was not found; open {path} in your file manager.") from exc
