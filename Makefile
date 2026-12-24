COVERAGE ?= 90
SHELL := bash
recorded = jq --argjson recorded "$$(cat .github/licenses.json 2> /dev/null || echo '{}')" --argjson locked "$$(uv export --quiet --format cyclonedx1.5 --all-extras --no-dev | jq '[.components[]? | "\(.name)@\(.version)"]')" -f .github/recorded.jq

.PHONY: check setup fmt lint test audit lock build sbom

check: lint test audit

setup:
	uv sync --all-extras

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
	uv run --all-extras pip-audit --skip-editable
	set -o pipefail; uv run --isolated --all-extras --no-dev --group licenses pip-licenses --from=all --format=json --ignore-packages template-python | jq -f .github/installed.jq | $(recorded) | jq -f .github/licenses.jq

lock:
	uv lock

build:
	rm -rf dist
	uv build --no-sources

sbom:
	mkdir -p dist
	uv export --format cyclonedx1.5 --all-extras --no-dev --locked --output-file dist/template-python.cdx.json

-include project.mk
