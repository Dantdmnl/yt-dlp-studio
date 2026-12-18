#!/usr/bin/env bash
# Start yt-dlp Studio on Linux. Runs setup first when the app is not installed yet.
set -euo pipefail

APP_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
cd -- "$APP_DIR"

if [ ! -f ytdlp_wrapper.py ] || [ ! -f ytdlp_studio/gui.py ]; then
    echo "The app files are incomplete. Extract the whole release zip into one folder." >&2
    exit 1
fi

if [ ! -x .venv/bin/python ]; then
    if [ ! -t 0 ]; then
        echo "yt-dlp Studio is not installed yet. Run ./setup.sh in $APP_DIR first." >&2
        exit 1
    fi
    echo "yt-dlp Studio is not installed yet; running setup first."
    ./setup.sh
fi

exec .venv/bin/python ytdlp_wrapper.py "$@"
