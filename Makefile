COVERAGE ?= 90
LICENSES = 0BSD;Apache;BSD;BSL-1.0;BlueOak-1.0.0;CC-BY-4.0;CC0-1.0;CDLA-Permissive-2.0;ISC;MIT;MPL-2.0;Mozilla Public License 2.0;OFL-1.1;PSF-2.0;Python Software Foundation;Unicode-3.0;Zlib

.PHONY: check setup fmt lint test audit lock build sbom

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
	uv run --isolated --no-dev --group licenses pip-licenses --from=mixed --partial-match --ignore-packages template-python --allow-only="$(LICENSES)"

lock:
	uv lock

build:
	rm -rf dist
	uv build --no-sources

sbom:
	mkdir -p dist
	uv export --format cyclonedx1.5 --no-dev --locked --output-file dist/template-python.cdx.json

-include project.mk
