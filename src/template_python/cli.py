import os
import sys

from template_python import greet


def main() -> int:
    name = sys.argv[1] if len(sys.argv) > 1 else "world"
    try:
        sys.stdout.write(f"{greet(name)}\n")
        sys.stdout.flush()
    except BrokenPipeError:
        os.dup2(os.open(os.devnull, os.O_WRONLY), sys.stdout.fileno())
    return 0
