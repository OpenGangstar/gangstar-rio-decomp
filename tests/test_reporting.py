import contextlib
import io
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import __main__ as cli
from tools.bytematch import export
from tools.project import ROOT


class ReportingTests(unittest.TestCase):
    def test_probe_report_excludes_library_matches_from_game_progress(self):
        evidence = json.loads((ROOT / "config/android-arm-evidence.json").read_text())
        records = {"probe": {"png_access_version_number": {
            "origin": "libraries", "section": ".text", "size": 8, "sha256": "0" * 64}}}
        config = {"units": {"probe": {"source": "tests/probes/libpng.c", "symbols": {
            "png_access_version_number": {"address": "0x8633a0", "kind": "code"}}}}}
        probes = 1
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            with (patch("tools.bytematch.CONFIG", config),
                  contextlib.redirect_stdout(io.StringIO())):
                export(evidence["inventory"], records, out)
            progress = json.loads((out / "progress.json").read_text())
            report = json.loads((out / "report.json").read_text())
            self.assertEqual(progress["scope"], "gameloft_game_only")
            self.assertEqual(progress["verified_probe_functions"], probes)
            self.assertNotIn("decompiled_functions", progress)
            self.assertEqual(progress["linked_code_bytes"], 0)
            self.assertEqual(progress["linked_data_bytes"], 0)
            self.assertEqual(report["measures"]["matched_functions"], 0)
            self.assertEqual(report["measures"]["complete_code"], 0)

    def test_failed_ci_removes_stale_reports(self):
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            for name in ("report.json", "progress.json"):
                (out / name).write_text("{}")
            with (patch.object(cli, "BUILD", out),
                  patch.object(cli, "verify", side_effect=ValueError("probe mismatch")),
                  patch("sys.argv", ["tools", "ci"]),
                  contextlib.redirect_stderr(io.StringIO())):
                self.assertEqual(cli.main(), 1)
            self.assertFalse((out / "report.json").exists())
            self.assertFalse((out / "progress.json").exists())

    def test_mismatched_evidence_does_not_publish_report(self):
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            with (patch.object(cli, "BUILD", out),
                  patch.object(cli, "load_retail"),
                  patch.object(cli, "inventory", return_value={}),
                  patch.object(cli, "split_sections"),
                  patch.object(cli, "retail_records", return_value={}),
                  patch.object(cli, "prepare_targets"),
                  patch.object(cli, "verify") as verify,
                  patch.object(cli, "export") as publish,
                  patch("sys.argv", ["tools", "build"]),
                  contextlib.redirect_stderr(io.StringIO())):
                self.assertEqual(cli.main(), 1)
            verify.assert_not_called()
            publish.assert_not_called()


if __name__ == "__main__":
    unittest.main()
