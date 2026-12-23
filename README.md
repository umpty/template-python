<img src=".github/logo.svg" width="72" height="72" alt="">

# template-python

Starting point for umpty Python projects.

## Install

```sh
uv add template-python
```

## Usage

```python
from template_python import greet

greet("world")
```

## Development

```sh
uv sync
uv run ruff check
uv run ruff format
uv run pytest
```

## License

[MIT](LICENSE)
