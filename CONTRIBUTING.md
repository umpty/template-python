# Contributing

This project follows the [umpty handbook](https://github.com/umpty/handbook). Read `process.md` there before the first change.

```sh
make check
```

runs everything CI runs: lint, tests with coverage, dependency audit. `make fmt` formats. A change is ready when `make check` passes.

## Requirements

- [uv](https://docs.astral.sh/uv/) 0.14 or newer
- make
- `make setup` installs the rest
