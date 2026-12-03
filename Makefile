.DEFAULT_GOAL := help

.PHONY: setup install format format-check lint typecheck test check help

help:
	@echo "Available targets:"
	@echo "  setup         Install Python 3.13 with uv and sync dependencies"
	@echo "  install       Sync project dependencies"
	@echo "  format        Format Python files (modifies files)"
	@echo "  format-check  Check formatting without modifying files"
	@echo "  lint          Run Ruff lint checks"
	@echo "  typecheck     Run mypy"
	@echo "  test          Run pytest"
	@echo "  check         Run non-destructive quality checks"

setup:
	uv python install 3.13
	uv sync

install:
	uv sync

format:
	uv run ruff format .

format-check:
	uv run ruff format --check .

lint:
	uv run ruff check .

typecheck:
	uv run mypy

test:
	uv run pytest

check: format-check lint typecheck test
