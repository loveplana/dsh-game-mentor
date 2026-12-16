"""Run with python tests/install.py. Use a temporary DSH_HOME for every case."""
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]


class LegacyInstall(unittest.TestCase):
    def check_install(self, command):
        with tempfile.TemporaryDirectory(prefix="mentor test ") as directory:
            work = Path(directory)
            home = work / "导师 home"
            for name in ("install.sh", "install.bat", "install-legacy.ps1"):
                shutil.copy(ROOT / name, work)
            shutil.copytree(ROOT / "game-mentor", work / "game-mentor")

            def run():
                return subprocess.run(command, cwd=work, env=dict(os.environ, DSH_HOME=str(home)),
                                      stdout=subprocess.PIPE, stderr=subprocess.STDOUT)

            dest = home / ".agent-presets/game-mentor"
            skill = Path("skills/game-concept/SKILL.md")
            result = run()
            self.assertEqual(result.returncode, 0, result.stdout)
            self.assertEqual((dest / skill).read_bytes(), (ROOT / "game-mentor" / skill).read_bytes())
            (dest / skill).write_text("custom")
            result = run()
            self.assertEqual(result.returncode, 0, result.stdout)
            backups = list(home.glob("game-mentor.*/backup"))
            self.assertEqual(len(backups), 1)
            self.assertEqual((backups[0] / skill).read_text(), "custom")
            self.assertEqual((dest / skill).read_bytes(), (ROOT / "game-mentor" / skill).read_bytes())
            (work / "game-mentor" / skill).unlink()
            self.assertNotEqual(run().returncode, 0)
            self.assertTrue((dest / skill).is_file())

    @unittest.skipUnless(os.name == "nt", "Windows only")
    def test_windows(self):
        self.check_install(["cmd.exe", "/d", "/c", "install.bat", "--no-pause"])

    def test_shell(self):
        shell = "sh"
        if os.name == "nt":
            shell = Path(shutil.which("git")).parents[1] / "bin/bash.exe"
            if not shell.exists():
                self.skipTest("Git Bash missing")
        self.check_install([shell, "install.sh"])


if __name__ == "__main__":
    unittest.main()
