"""Tests for install.sh argument handling.

Runs install.sh with stub `node`, `npm` and `imagine` commands on PATH, so
nothing is really installed. The stubs record every call they receive.
"""

import os
import subprocess
import tempfile
import unittest
from pathlib import Path

INSTALL_SH = Path(__file__).resolve().parent.parent / "install.sh"


class InstallArgsTest(unittest.TestCase):
    def run_install(self, *args):
        with tempfile.TemporaryDirectory() as tmp:
            bin_dir = Path(tmp) / "bin"
            bin_dir.mkdir()
            log = Path(tmp) / "calls.log"

            stubs = {
                "node": '#!/bin/sh\necho "node $*" >> "$CALLS_LOG"\n'
                'case "$*" in\n'
                '  *process.versions.node*) echo 22 ;;\n'
                '  "-v") echo v22.11.0 ;;\n'
                "esac\n",
                "npm": '#!/bin/sh\necho "npm $*" >> "$CALLS_LOG"\nexit 0\n',
                "imagine": '#!/bin/sh\necho "imagine $*" >> "$CALLS_LOG"\n'
                "echo 0.0.0-test\n",
            }
            for name, script in stubs.items():
                path = bin_dir / name
                path.write_text(script)
                path.chmod(0o755)

            env = dict(os.environ)
            env["PATH"] = f"{bin_dir}:{env['PATH']}"
            env["CALLS_LOG"] = str(log)
            result = subprocess.run(
                ["sh", str(INSTALL_SH), *args],
                capture_output=True,
                text=True,
                env=env,
            )
            calls = log.read_text() if log.exists() else ""
            return result, calls

    def test_help_prints_usage_and_does_not_install(self):
        for flag in ("--help", "-h"):
            with self.subTest(flag=flag):
                result, calls = self.run_install(flag)
                self.assertEqual(result.returncode, 0)
                self.assertIn("Usage:", result.stdout)
                self.assertNotIn("npm", calls)

    def test_unknown_argument_fails_and_does_not_install(self):
        for args in (("--dry-run",), ("--bogus",), ("--help", "extra")):
            with self.subTest(args=args):
                result, calls = self.run_install(*args)
                self.assertEqual(result.returncode, 2)
                self.assertIn("Usage:", result.stderr)
                self.assertNotIn("npm", calls)

    def test_no_arguments_installs_as_before(self):
        result, calls = self.run_install()
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("npm install -g", calls)
        self.assertIn("@imagineartofficial/mcp", calls)


if __name__ == "__main__":
    unittest.main()
