#!/usr/bin/env bash
# yt-dlp Studio setup for Linux: creates .venv, installs or updates the packages, checks
# FFmpeg, ffprobe and a JavaScript runtime, and optionally adds an application menu entry.
set -euo pipefail

APP_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
VENV="$APP_DIR/.venv"
VENV_PYTHON="$VENV/bin/python"

spotify=""        # "yes", "no" or "" (ask when interactive)
recreate=0
menu_entry=""     # "yes", "no" or "" (ask when interactive)
python_override=""
interactive=1
[ -t 0 ] || interactive=0

usage() {
    cat <<'USAGE'
Usage: ./setup.sh [options]

  --spotify           Install optional Spotify support
  --no-spotify        Do not install Spotify support
  --menu-entry        Add yt-dlp Studio to the application menu
  --no-menu-entry     Do not add a menu entry
  --recreate          Delete and rebuild .venv (after moving the app folder)
  --python PATH       Use this Python 3.10+ interpreter
  --yes               Do not ask questions; use the options given
  -h, --help          Show this help
USAGE
}

while [ $# -gt 0 ]; do
    case "$1" in
        --spotify) spotify="yes" ;;
        --no-spotify) spotify="no" ;;
        --menu-entry) menu_entry="yes" ;;
        --no-menu-entry) menu_entry="no" ;;
        --recreate) recreate=1 ;;
        --python) shift; python_override="${1:-}" ;;
        --yes) interactive=0 ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
    esac
    shift
done

step() { printf '\n==> %s\n' "$1"; }
detail() { printf '    %s\n' "$1"; }
done_() { printf '    OK: %s\n' "$1"; }
warn() { printf '    WARNING: %s\n' "$1" >&2; }
fail() {
    printf '\nSetup could not continue.\n%s\n' "$1" >&2
    printf '\nRun ./setup.sh again after fixing this. Use --recreate only for a broken or moved .venv.\n' >&2
    exit 1
}

ask_yes_no() {  # ask_yes_no "question" default(y/n) -> exit status 0 for yes
    local answer prompt="[y/N]"
    [ "$2" = "y" ] && prompt="[Y/n]"
    read -r -p "$1 $prompt " answer || answer=""
    answer="$(printf '%s' "$answer" | tr '[:upper:]' '[:lower:]')"
    [ -z "$answer" ] && answer="$2"
    case "$answer" in y|yes) return 0 ;; *) return 1 ;; esac
}

package_hint() {  # package_hint debian fedora arch
    if command -v apt-get >/dev/null 2>&1; then echo "sudo apt install $1"
    elif command -v dnf >/dev/null 2>&1; then echo "sudo dnf install $2"
    elif command -v pacman >/dev/null 2>&1; then echo "sudo pacman -S $3"
    elif command -v zypper >/dev/null 2>&1; then echo "sudo zypper install $2"
    else echo "install $1 with your package manager"
    fi
}

python_ok() {
    [ -n "$1" ] && command -v "$1" >/dev/null 2>&1 &&
        "$1" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 10) else 1)' >/dev/null 2>&1
}

find_python() {
    local candidate
    if [ -n "$python_override" ]; then
        python_ok "$python_override" && { echo "$python_override"; return; }
        echo "    $python_override is not a working Python 3.10 or newer." >&2
        return 1
    fi
    for candidate in python3.14 python3.13 python3.12 python3.11 python3.10 python3 python; do
        if python_ok "$candidate"; then command -v "$candidate"; return; fi
    done
    return 1
}

venv_ok() {
    [ -x "$VENV_PYTHON" ] && python_ok "$VENV_PYTHON"
}

printf 'yt-dlp Studio setup\nProject: %s\n' "$APP_DIR"
[ -f "$APP_DIR/requirements.txt" ] && [ -f "$APP_DIR/ytdlp_studio/gui.py" ] ||
    fail "The app files are incomplete. Extract the whole release zip into one folder."

if [ -z "$spotify" ]; then
    if [ "$interactive" = 1 ]; then
        printf '\nSpotify support adds track, album, playlist and artist downloads.\n'
        printf 'It is optional and can be added later with ./setup.sh --spotify.\n'
        if ask_yes_no "Include Spotify support?" n; then spotify="yes"; else spotify="no"; fi
    elif [ -x "$VENV/bin/spotdl" ]; then
        spotify="yes"  # keep an existing installation up to date
    else
        spotify="no"
    fi
fi

step "Checking virtual environment"
if [ -d "$VENV/Scripts" ] && [ ! -d "$VENV/bin" ] && [ "$recreate" != 1 ]; then
    fail "This .venv was made on Windows, for example in a folder shared with Windows. Use a separate copy of the app on Linux, or run ./setup.sh --recreate to replace it (Windows then needs Setup.cmd again)."
fi
if [ -e "$VENV" ] && { [ "$recreate" = 1 ] || ! venv_ok; }; then
    if [ "$recreate" = 1 ]; then detail "Recreate was requested."
    else detail "The existing .venv does not work, for example after moving the app or upgrading Python."; fi
    [ -L "$VENV" ] && fail "$VENV is a symbolic link. Remove it yourself, then run setup again."
    detail "Removing $VENV"
    rm -rf -- "$VENV"
fi

if [ ! -x "$VENV_PYTHON" ]; then
    step "Finding Python 3.10+"
    python="$(find_python)" || fail "Python 3.10 or newer was not found. Install it, for example: $(package_hint 'python3 python3-venv python3-tk' 'python3 python3-tkinter' 'python tk')"
    done_ "Using $python ($("$python" --version 2>&1))"

    "$python" -c 'import tkinter' >/dev/null 2>&1 ||
        fail "Python's Tk support (tkinter) is missing; the app window needs it. Install it: $(package_hint python3-tk python3-tkinter tk)"
    "$python" -c 'import ensurepip, venv' >/dev/null 2>&1 ||
        fail "Python's venv module is missing. Install it: $(package_hint python3-venv python3 python)"

    step "Creating project virtual environment"
    "$python" -m venv "$VENV" || fail "Python failed to create the virtual environment."
    done_ "Created $VENV"
else
    done_ "Using existing .venv"
fi

venv_ok || fail "The project virtual environment does not have a working Python."
"$VENV_PYTHON" -c 'import tkinter' >/dev/null 2>&1 ||
    fail "Tk support (tkinter) is missing for $("$VENV_PYTHON" --version 2>&1). Install it: $(package_hint python3-tk python3-tkinter tk)"

step "Checking secure access to PyPI"
if ! probe="$("$VENV_PYTHON" -c "import urllib.request; urllib.request.urlopen('https://pypi.org/simple/pip/', timeout=15).close()" 2>&1)"; then
    case "$probe" in
        *CERTIFICATE_VERIFY_FAILED*|*"not yet valid"*|*expired*)
            fail "PyPI's HTTPS certificate could not be verified. Check that the system clock and time zone are correct (timedatectl status). Do not disable certificate verification." ;;
        *) fail "PyPI could not be reached over HTTPS. Check your internet connection, proxy or firewall. Details: $probe" ;;
    esac
fi
done_ "PyPI is reachable over a verified HTTPS connection"

step "Installing or updating Python packages"
"$VENV_PYTHON" -m pip install --upgrade pip || fail "pip upgrade failed."
# --upgrade keeps yt-dlp current within the version ranges in requirements.txt.
"$VENV_PYTHON" -m pip install --upgrade -r "$APP_DIR/requirements.txt" || fail "Dependency installation failed."
done_ "Core packages are installed and up to date"

if [ "$spotify" = "yes" ]; then
    step "Installing optional Spotify support"
    "$VENV_PYTHON" -m pip install --upgrade -r "$APP_DIR/requirements-spotify.txt" ||
        fail "Spotify support installation failed. Core downloads remain available."
    done_ "spotDL is installed in the project .venv"
fi

step "Checking FFmpeg and ffprobe"
if command -v ffmpeg >/dev/null 2>&1 && command -v ffprobe >/dev/null 2>&1; then
    done_ "$(command -v ffmpeg) and $(command -v ffprobe)"
else
    warn "FFmpeg and ffprobe are needed to convert audio and for SponsorBlock cutting."
    warn "Install them: $(package_hint ffmpeg ffmpeg ffmpeg)"
fi

step "Checking JavaScript runtime for YouTube"
if command -v deno >/dev/null 2>&1 || command -v node >/dev/null 2>&1 || [ -x "$HOME/.deno/bin/deno" ]; then
    done_ "Deno or Node.js found"
else
    warn "YouTube needs Deno or Node.js 22+. See https://docs.deno.com/runtime/getting_started/installation/"
fi

if [ -z "$menu_entry" ]; then
    if [ "$interactive" = 1 ] && ask_yes_no "Add yt-dlp Studio to the application menu?" y; then menu_entry="yes"; else menu_entry="no"; fi
fi
if [ "$menu_entry" = "yes" ]; then
    step "Adding application menu entry"
    applications="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
    mkdir -p "$applications"
    case "$APP_DIR" in
        *[\"\`\$\\%]*) fail "The app folder path contains a quote, \$, \\ or %; move the app to a simpler path for a menu entry." ;;
    esac
    cat > "$applications/yt-dlp-studio.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=yt-dlp Studio
Comment=Download music and video with yt-dlp
Exec="$APP_DIR/run-gui.sh"
Path=$APP_DIR
Terminal=false
Categories=AudioVideo;Network;
DESKTOP
    done_ "Created $applications/yt-dlp-studio.desktop"
fi

printf '\nSetup complete. Start yt-dlp Studio from the application menu, or run:\n  %s/run-gui.sh\n' "$APP_DIR"
