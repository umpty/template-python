import errno
import os
import sys

from template_python import greet

CLOSED_PIPE = errno.EINVAL if sys.platform == "win32" else errno.EPIPE


def main() -> int:
    name = sys.argv[1] if len(sys.argv) > 1 else "world"
    try:
        sys.stdout.write(f"{greet(name)}\n")
        sys.stdout.flush()
    except OSError as error:
        os.dup2(os.open(os.devnull, os.O_WRONLY), sys.stdout.fileno())
        if error.errno != CLOSED_PIPE:
            sys.stderr.write(f"template-python: {error.strerror}\n")
            return 1
    return 0
