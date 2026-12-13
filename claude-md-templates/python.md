# Project: <NAME>
<One sentence: what this service/library does and who uses it.>

## Commands
- Install: `uv sync` <!-- or: pip install -e ".[dev]" -->
- Test all: `uv run pytest -q`
- Test one: `uv run pytest -q path/to/test_file.py::test_name`
- Lint + format: `uv run ruff check . --fix && uv run ruff format .`
- Types: `uv run mypy src`

## Layout
- `src/<pkg>/`: application code
- `tests/`: mirrors `src/` (test for `src/pkg/foo.py` lives in `tests/test_foo.py`)
- <anything surprising, e.g. "generated code in src/pkg/gen/, never edit by hand">

## Conventions
- Python <3.12>. Type hints on all public functions.
- Prefer small pure functions; no new global state.
- Use `logging`, never `print`, outside scripts.
- <Error handling rule, e.g. "raise domain errors from src/pkg/errors.py">

## Definition of done
Tests pass, ruff clean, mypy clean, and new behavior has a test.

## Don't
- Don't add dependencies without asking.
- Don't change public APIs in `src/<pkg>/__init__.py` without saying so.
