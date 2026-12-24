import os
import subprocess
import sys
from pathlib import Path

import pytest

SCRIPT = Path(sys.executable).with_name("template-python")


def run(*args: str) -> str:
    return subprocess.run([SCRIPT, *args], check=True, capture_output=True, text=True).stdout


def test_prints_greeting() -> None:
    assert run() == "hello, world\n"


def test_greets_given_name() -> None:
    assert run("umpty") == "hello, umpty\n"


@pytest.mark.skipif(
    sys.platform == "win32", reason="Windows reports a closed pipe as another error"
)
def test_stops_quietly_when_output_is_closed() -> None:
    reader, writer = os.pipe()
    os.close(reader)
    try:
        result = subprocess.run([SCRIPT], check=False, stdout=writer, stderr=subprocess.PIPE)
    finally:
        os.close(writer)
    assert (result.returncode, result.stderr) == (0, b"")
