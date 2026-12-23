import subprocess
import sys
from pathlib import Path

SCRIPT = Path(sys.executable).with_name("template-python")


def run(*args: str) -> str:
    return subprocess.run([SCRIPT, *args], check=True, capture_output=True, text=True).stdout


def test_prints_greeting() -> None:
    assert run() == "hello, world\n"


def test_greets_given_name() -> None:
    assert run("umpty") == "hello, umpty\n"
