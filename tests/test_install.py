"""Runs install.sh with a stand-in node and npm in a temporary folder. Nothing is downloaded or installed.

python3 -m unittest discover -s tests
"""
import os
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parent.parent / "install.sh"

NODE = """#!/bin/sh
case "$1" in
  -v) echo "v$FAKE_NODE.1.0" ;;
  *) echo "$FAKE_NODE" ;;
esac
"""
NPM = """#!/bin/sh
echo "npm $*" >> "$FAKE_LOG"
case "$1" in
  install)
    [ -z "$FAKE_NPM_FAILS" ] || exit 243
    mkdir -p "$FAKE_BIN"
    printf '#!/bin/sh\\necho 0.10.0\\n' > "$FAKE_BIN/imagine"
    chmod +x "$FAKE_BIN/imagine" ;;
  prefix) [ -z "$FAKE_NO_PREFIX" ] || exit 1; echo "$FAKE_PREFIX" ;;
esac
"""


class InstallTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name).resolve()
        self.tools = self.root / "tools"
        self.prefix = self.root / "my prefix"  # the space catches missing quotes
        self.log = self.root / "npm.log"
        self.write(self.tools / "node", NODE)
        self.write(self.tools / "npm", NPM)
        for name in ("sh", "mkdir", "chmod", "dirname"):
            (self.tools / name).symlink_to(shutil.which(name))

    def write(self, path, text):
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text)
        path.chmod(0o755)

    def install(self, *path, script=None, bin_dir=None, **env):
        """Runs the script the way the README does, piped into sh. PATH holds only the folders given here."""
        env = {"PATH": os.pathsep.join(map(str, [*path, self.tools])), "FAKE_NODE": "22", "FAKE_LOG": str(self.log),
               "FAKE_PREFIX": str(self.prefix), "FAKE_BIN": str(bin_dir or self.prefix / "bin"), **env}
        return subprocess.run([self.tools / "sh"], input=SCRIPT.read_text() if script is None else script,
                              env=env, capture_output=True, text=True, timeout=30)

    def assert_installed(self, result):
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("Installed: imagine 0.10.0", result.stdout)
        self.assertIn("imagine login", result.stdout)
        self.assertIn("npm install -g --no-fund --no-audit @imagineartofficial/mcp", self.log.read_text())

    def test_says_nothing_about_path_when_it_works(self):
        result = self.install(self.prefix / "bin")
        self.assert_installed(result)
        self.assertNotIn("PATH", result.stdout)

    def test_bin_folder_reached_through_a_symlink_is_the_same_copy(self):
        (self.root / "link").symlink_to(self.prefix / "bin")
        result = self.install(self.root / "link")
        self.assert_installed(result)
        self.assertNotIn("PATH", result.stdout)

    def test_prints_a_working_path_line_when_the_folder_is_missing(self):
        result = self.install()
        self.assert_installed(result)
        self.assertIn(f"{self.prefix}/bin is not on your PATH", result.stdout)
        line = next(line for line in result.stdout.splitlines() if line.strip().startswith("export PATH="))
        check = subprocess.run([self.tools / "sh", "-c", line + "\nimagine --version"], env={"PATH": str(self.tools)},
                               capture_output=True, text=True)
        self.assertEqual(check.stdout, "0.10.0\n", check.stderr)

    def test_names_an_older_copy_that_comes_first(self):
        self.write(self.root / "brew/imagine", "#!/bin/sh\necho 0.4.0\n")
        result = self.install(self.root / "brew", self.prefix / "bin")
        self.assert_installed(result)
        self.assertIn("Another copy comes first", result.stdout)
        self.assertIn(f"{self.root}/brew/imagine", result.stdout)

    def test_windows_prefix_without_a_bin_folder(self):
        result = self.install(self.prefix, bin_dir=self.prefix)
        self.assert_installed(result)
        self.assertNotIn("PATH", result.stdout)

    def test_still_succeeds_when_npm_cannot_name_its_prefix(self):
        self.assert_installed(self.install(self.prefix / "bin", FAKE_NO_PREFIX="1"))

    def test_failed_npm_install_stops_with_advice(self):
        result = self.install(FAKE_NPM_FAILS="1")
        self.assertEqual(result.returncode, 1)
        self.assertIn("npm could not install globally", result.stderr)
        self.assertNotIn("Installed", result.stdout)

    def test_old_or_unreadable_node_installs_nothing(self):
        for version, message in (("18", "you have v18.1.0"), ("", "could not read your Node version")):
            with self.subTest(version):
                result = self.install(FAKE_NODE=version)
                self.assertEqual(result.returncode, 1)
                self.assertIn(message, result.stderr)
                self.assertFalse(self.log.exists())

    def test_missing_npm_installs_nothing(self):
        (self.tools / "npm").unlink()
        result = self.install()
        self.assertEqual(result.returncode, 1)
        self.assertIn("with npm", result.stderr)

    def test_download_cut_off_anywhere_runs_nothing(self):
        text = SCRIPT.read_text()
        for end in range(0, text.rindex('main "$@"'), 97):
            self.install(script=text[:end])
            self.assertFalse(self.log.exists(), f"npm ran from the first {end} characters")


if __name__ == "__main__":
    unittest.main()
