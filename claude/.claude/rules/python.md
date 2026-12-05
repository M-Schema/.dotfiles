---
paths:
  - "**/*.py"
  - "**/pyproject.toml"
---

# Python
- Target the latest stable Python release. Type hints on all function signatures.
- Env: `uv` for new projects; fall back to `venv` if uv isn't available.
- Test: `pytest` where a test framework is wired up; otherwise plain `assert` statements or skip tests if the assignment doesn't require them. Format/lint: `ruff` (replaces black + isort + flake8).
- Follow PEP 8: snake_case for functions/variables, PascalCase for classes, UPPER_SNAKE_CASE for module constants.
- Prefer dataclasses or `pydantic` over plain dicts for structured data.
- f-strings over `.format()` or `%`.
