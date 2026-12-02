"""Exercise the prompt in a real Zsh session with an isolated home."""

import fcntl
import os
import pty
import re
import select
import shlex
import signal
import struct
import subprocess
import tempfile
import termios
import time
from pathlib import Path


THEME = Path(__file__).resolve().parents[1] / "imperium.zsh-theme"
PROMPT_READY = b"\x1b[?2004h"
DURATION = r"VOX \d{2}:\d{2} \| \d+\.\ds"


def read_prompt(terminal):
    """Wait for Zsh to enable bracketed paste at the next input line."""
    deadline = time.monotonic() + 15
    output = bytearray()
    while PROMPT_READY not in output:
        remaining = deadline - time.monotonic()
        if remaining <= 0 or not select.select([terminal], [], [], remaining)[0]:
            raise AssertionError(f"Zsh prompt did not appear: {bytes(output)!r}")
        output.extend(os.read(terminal, 65536))
    return output.decode("utf-8")


def expect(output, *strings):
    for string in strings:
        assert string in output, f"{string!r} missing from {output!r}"


def main():
    with tempfile.TemporaryDirectory() as temporary:
        home = Path(temporary).resolve()
        project = home / "forge"
        nested = project / "src" / "unit" / "name %n!"
        nested.mkdir(parents=True)
        subprocess.run(["git", "init", "-q", "-b", "main", project], check=True)

        pid, terminal = pty.fork()
        if not pid:
            os.chdir(home)
            env = {
                "PATH": os.environ["PATH"],
                "HOME": str(home),
                "ZDOTDIR": str(home),
                "TERM": "xterm-256color",
                "LC_ALL": "C.UTF-8",
            }
            os.execvpe("zsh", ["zsh", "-fi"], env)

        def run(command):
            os.write(terminal, (command + "\n").encode())
            return read_prompt(terminal)

        try:
            fcntl.ioctl(terminal, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 150, 0, 0))
            read_prompt(terminal)
            plugin = THEME.with_name("imperium.plugin.zsh")
            expect(run(f"source {shlex.quote(str(plugin))}"), "IMPERIUM", "VOX", "\ue0b0")
            expect(run("cd forge"), "~/forge", "⚑ main")
            expect(run("cd src"), "~/forge/src", "⚑ main")
            expect(run(f"setopt promptbang; cd {shlex.quote(str(nested))}"),
                   "~/forge/…/name %n!", "⚑ main")

            # Empty Enter still collapses the old prompt to a single chevron.
            empty = run("")
            assert empty.count("IMPERIUM") == 1 and empty.count("❯") == 2, repr(empty)

            failure = run("sleep 3.2; false")
            expect(failure, "EXCOMMUNICATUS 1")
            assert re.search(DURATION, failure), repr(failure)
            history, active = run("cd ~").rsplit("IMPERIUM", 1)
            assert re.search(DURATION, history), repr(history)
            assert not re.search(DURATION, active), repr(active)
            assert "⚑ main" not in active and "EXCOMMUNICATUS" not in active, repr(active)

            ascii_prompt = run(f"IMPERIUM_ASCII=1; source {shlex.quote(str(THEME))}; cd forge")
            expect(ascii_prompt, "git main", "+-")
            assert "\ue0b0" not in ascii_prompt.rsplit("IMPERIUM", 1)[-1], repr(ascii_prompt)

            run("IMPERIUM_TRANSIENT=0")
            empty = run("")
            assert empty.count("IMPERIUM") == 1 and "+-" in empty, repr(empty)
            assert not re.search(r"\x1b\[\d*A", empty), repr(empty)
        finally:
            os.close(terminal)
            try:
                os.kill(pid, signal.SIGHUP)
            except ProcessLookupError:
                pass
            os.waitpid(pid, 0)

    print("Zsh prompt smoke test passed.")


if __name__ == "__main__":
    main()
