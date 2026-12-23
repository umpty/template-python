COVERAGE ?= 90

.PHONY: check setup fmt lint test audit lock build

check: lint test audit

setup:
	uv sync

fmt:
	uv run ruff check --fix-only
	uv run ruff format

lint:
	uv run ruff format --check
	uv run ruff check
	uv run mypy
	uv run deptry src

test:
	uv run pytest --cov-fail-under=$(COVERAGE)

audit:
	uv run pip-audit --skip-editable

lock:
	uv lock

build:
	rm -rf dist
	uv build --no-sources

-include project.mk
