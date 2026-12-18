import io
import os
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from ytdlp_studio import media_tools


class MediaToolsTests(unittest.TestCase):
    def test_a_converter_without_ffprobe_is_not_a_complete_pair(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            suffix = ".exe" if os.name == "nt" else ""
            local = root / "tools" / "ffmpeg"
            local.mkdir(parents=True)
            (local / f"ffmpeg{suffix}").write_bytes(b"fixture")
            with patch.object(media_tools.sys, "prefix", str(root)), patch.object(media_tools.shutil, "which", return_value=None):
                self.assertIsNone(media_tools.find_installed_tools())
                (local / f"ffprobe{suffix}").write_bytes(b"fixture")
                self.assertEqual(media_tools.find_installed_tools(), (local / f"ffmpeg{suffix}", local / f"ffprobe{suffix}"))

    def test_server_errors_are_retried_and_client_errors_are_not(self):
        unavailable = media_tools.urllib.error.HTTPError("https://example.com", 503, "Unavailable", {}, None)
        missing = media_tools.urllib.error.HTTPError("https://example.com", 404, "Not Found", {}, None)
        response = object()
        with patch.object(media_tools.time, "sleep") as sleep, \
             patch.object(media_tools.urllib.request, "urlopen", side_effect=[unavailable, unavailable, response]) as download, \
             patch("sys.stdout", new_callable=io.StringIO):
            self.assertIs(media_tools.open_url("https://example.com/file"), response)
        self.assertEqual(download.call_count, 3)
        self.assertEqual([call.args[0] for call in sleep.call_args_list], [5.0, 10.0])
        with patch.object(media_tools.time, "sleep") as sleep, \
             patch.object(media_tools.urllib.request, "urlopen", side_effect=missing):
            with self.assertRaises(media_tools.urllib.error.HTTPError):
                media_tools.open_url("https://example.com/file")
        sleep.assert_not_called()

    def test_retries_are_bounded(self):
        unavailable = media_tools.urllib.error.HTTPError("https://example.com", 503, "Unavailable", {}, None)
        with patch.object(media_tools.time, "sleep"), \
             patch.object(media_tools.urllib.request, "urlopen", side_effect=unavailable) as download, \
             patch("sys.stdout", new_callable=io.StringIO):
            with self.assertRaises(media_tools.urllib.error.HTTPError):
                media_tools.open_url("https://example.com/file", attempts=3)
        self.assertEqual(download.call_count, 3)

    def test_working_pair_does_not_trigger_network_installation(self):
        tools = (Path("ffmpeg"), Path("ffprobe"))
        with patch.object(media_tools, "find_installed_tools", return_value=tools), patch.object(media_tools, "verify_tools"), patch.object(media_tools.urllib.request, "urlopen") as download:
            self.assertEqual(media_tools.install_tools(), tools)
            download.assert_not_called()

    def test_bad_tool_is_rejected(self):
        with patch.object(media_tools.subprocess, "run", return_value=subprocess.CompletedProcess([], 1)):
            with self.assertRaisesRegex(RuntimeError, "could not run"):
                media_tools.verify_tools((Path("ffmpeg"), Path("ffprobe")))

    @unittest.skipUnless(os.name == "nt", "Automatic media installer is Windows-only")
    def test_bad_checksum_preserves_existing_tools(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            target = root / "tools" / "ffmpeg"
            target.mkdir(parents=True)
            old = target / "ffmpeg.exe"
            old.write_bytes(b"old tool")
            with patch.object(media_tools, "find_installed_tools", return_value=None), patch.object(media_tools.sys, "prefix", str(root)), patch.object(media_tools.sys, "base_prefix", str(root / "base")), patch.object(media_tools.urllib.request, "urlopen", side_effect=[io.BytesIO(b"0" * 64), io.BytesIO(b"bad archive")]):
                with self.assertRaisesRegex(RuntimeError, "checksum verification failed"):
                    media_tools.install_tools()
            self.assertEqual(old.read_bytes(), b"old tool")
            self.assertFalse((target / "ffprobe.exe").exists())
