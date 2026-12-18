import os
import unittest
from pathlib import Path
from unittest.mock import patch

from ytdlp_studio import system


class SystemTests(unittest.TestCase):
    def test_windows_uses_appdata_and_setup_cmd(self):
        with patch.object(system, "IS_WINDOWS", True), patch.dict(os.environ, {"APPDATA": "C:/Users/x/AppData/Roaming"}):
            self.assertEqual(system.config_dir(), Path("C:/Users/x/AppData/Roaming") / "ytdlp-studio")
            self.assertEqual(system.setup_hint(), "run Setup.cmd again")
            self.assertIn("Spotify", system.setup_hint(spotify=True))
            self.assertEqual(system.ffmpeg_hint(), system.setup_hint())

    def test_linux_follows_xdg_and_setup_sh(self):
        with patch.object(system, "IS_WINDOWS", False), patch.dict(os.environ, {"XDG_CONFIG_HOME": "/tmp/xdg"}):
            self.assertEqual(system.config_dir(), Path("/tmp/xdg") / "ytdlp-studio")
            self.assertEqual(system.setup_hint(spotify=True), "run ./setup.sh --spotify")
            self.assertIn("package manager", system.ffmpeg_hint())

    def test_linux_defaults_to_dot_config(self):
        environment = {key: value for key, value in os.environ.items() if key != "XDG_CONFIG_HOME"}
        with patch.object(system, "IS_WINDOWS", False), patch.dict(os.environ, environment, clear=True):
            self.assertEqual(system.config_dir(), Path.home() / ".config" / "ytdlp-studio")

    def test_missing_file_manager_is_reported(self):
        with patch.object(system, "IS_WINDOWS", False), \
             patch.object(system.subprocess, "Popen", side_effect=FileNotFoundError):
            with self.assertRaisesRegex(OSError, "file manager"):
                system.open_folder(Path("/music"))


if __name__ == "__main__":
    unittest.main()
