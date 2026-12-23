import sys

from template_python import greet


def main() -> int:
    name = sys.argv[1] if len(sys.argv) > 1 else "world"
    sys.stdout.write(f"{greet(name)}\n")
    return 0
