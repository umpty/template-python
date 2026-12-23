.PHONY: check setup fmt lint test audit lock

check: lint test audit

setup:
	uv sync

fmt:
	uv run ruff format
	uv run ruff check --fix

lint:
	uv run ruff format --check
	uv run ruff check
	uv run mypy
	uv run deptry .

test:
	uv run pytest

audit:
	uv run pip-audit

lock:
	uv lock
