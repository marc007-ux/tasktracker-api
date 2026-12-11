.PHONY: help install run test lint format clean
PY  := .venv/bin/python
PIP := .venv/bin/pip

# TP1, Task 7 -- the command centre of the project.
# Recipe lines MUST start with a real TAB, never spaces.
# TODO 4: write the `help` target. It prints every target of this file
#         together with the text of its `##` comment. One line of grep
#         piped into awk is enough:
#           grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST)
#         Check it with:  make help

install:            ## create the venv and install runtime + dev dependencies
	test -d .venv || python3.12 -m venv .venv
	$(PIP) install --quiet --upgrade pip
	$(PIP) install --quiet -r requirements.txt -r requirements-dev.txt

run:                ## start the development server
	.venv/bin/flask --app app run --debug

test:               ## run the test suite (TP3)
	$(PY) -m pytest -q

lint:               ## static checks (TP3)
	.venv/bin/ruff check app tests
	.venv/bin/black --check app tests

format:             ## rewrite files to the house style
	.venv/bin/black app tests
	.venv/bin/ruff check --fix app tests

clean:              ## remove the venv and all caches
	rm -rf .venv .pytest_cache .ruff_cache .coverage
	find . -name __pycache__ -type d -exec rm -rf {} +

help:               ## list the targets
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "} {printf "  %-10s %s\n", $$1, $$2}'
