import argparse
import errno
import os
import sys
from importlib.metadata import version

from template_python import greet

CLOSED_PIPE = errno.EINVAL if sys.platform == "win32" else errno.EPIPE


def main() -> int:
    if sys.stdout is None:
        return 1
    parser = argparse.ArgumentParser(
        prog="template-python",
        allow_abbrev=False,
        epilog="exit codes: 0 done, 1 failed, 2 wrong usage. example: template-python world",
    )
    parser.add_argument("name", nargs="?", default="world", help="who to greet")
    parser.add_argument("--version", action="version", version=version("template-python"))
    try:
        try:
            name: str = parser.parse_args().name
            sys.stdout.write(f"{greet(name)}\n")
        finally:
            sys.stdout.flush()
    except OSError as error:
        os.dup2(os.open(os.devnull, os.O_WRONLY), sys.stdout.fileno())
        if error.errno != CLOSED_PIPE:
            sys.stderr.write(f"template-python: {error.strerror}\n")
            return 1
    return 0
