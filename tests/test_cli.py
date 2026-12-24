import os
import subprocess
import sys
from importlib.metadata import version
from pathlib import Path

SCRIPT = Path(sys.executable).with_name("template-python")


def run(*args: str) -> str:
    return subprocess.run([SCRIPT, *args], check=True, capture_output=True, text=True).stdout


def test_prints_greeting() -> None:
    assert run() == "hello, world\n"


def test_greets_given_name() -> None:
    assert run("umpty") == "hello, umpty\n"


def test_prints_version() -> None:
    assert run("--version") == f"{version('template-python')}\n"


def test_prints_help() -> None:
    assert "exit codes" in run("--help")


def test_refuses_an_unknown_option() -> None:
    result = subprocess.run([SCRIPT, "--unknown"], check=False, capture_output=True, text=True)
    assert result.returncode == 2
    assert "usage: template-python" in result.stderr


def test_stops_quietly_when_output_is_closed() -> None:
    reader, writer = os.pipe()
    os.close(reader)
    try:
        result = subprocess.run([SCRIPT], check=False, stdout=writer, stderr=subprocess.PIPE)
    finally:
        os.close(writer)
    assert (result.returncode, result.stderr) == (0, b"")


def test_reports_output_that_cannot_be_written() -> None:
    with Path(os.devnull).open("rb") as read_only:
        result = subprocess.run(
            [SCRIPT], check=False, stdout=read_only, stderr=subprocess.PIPE, text=True
        )
    assert result.returncode == 1
    assert result.stderr.startswith("template-python: ")
