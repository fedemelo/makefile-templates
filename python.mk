# Python project Makefile template
#
# Usage: copy into your repo as `Makefile`, then adjust:
#   - PACKAGE: your import package name (for `python -m $(PACKAGE)` style run targets)
#   - APP: module:app path if this is a web service (uvicorn), otherwise remove `run`
#   - the extras name in `pip install -e ".[dev]"` if your pyproject uses a different one

PACKAGE := your_package
APP := app.main:app

.PHONY: install format lint test run

install:
	python3 -m venv .venv
	.venv/bin/pip install -e ".[dev]"

format:
	.venv/bin/ruff format .
	.venv/bin/ruff check --fix .

lint:
	.venv/bin/ruff check .

test:
	.venv/bin/pytest

run:
	.venv/bin/uvicorn $(APP) --reload
