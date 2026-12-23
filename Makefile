.PHONY: check fmt lint test audit

check: lint test audit

fmt:
	uv run ruff format
	uv run ruff check --fix

lint:
	uv run ruff format --check
	uv run ruff check
	uv run mypy

test:
	uv run pytest

audit:
	uv run pip-audit
