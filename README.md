<img src=".github/logo.svg" width="72" height="72" alt="">

# template-python

Starting point for umpty Python projects.

## Install and update

```sh
uv tool install git+https://github.com/umpty/template-python@release
uv tool upgrade template-python
```

As a library: `uv add git+https://github.com/umpty/template-python --branch release`, and `uv lock --upgrade-package template-python` to update.

## Usage

```sh
template-python world
```

```python
from template_python import greet

greet("world")
```

## Development

```sh
make check
```

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
