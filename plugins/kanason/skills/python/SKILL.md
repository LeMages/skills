---
name: python
description: My Python rules for tooling, structure, typing, validation, errors, data and tests. Use before writing, changing or reviewing Python code, and before creating a Python project or editing pyproject.toml.
---

# Python

An existing project keeps its Python version, tools and structure unless I ask to change them.

## Tools

- Use `uv` for everything: `uv add`, `uv run`, `uv sync`. Never call `pip`.
- Use Python 3.15 for a new project. If a required library does not support it, use the previous stable version and write the reason in the project's `CLAUDE.md`.
- If `uv` does not offer the final release of this version, update `uv` first. Never use a pre-release.
- Configure `ruff` and `pyright` in `pyproject.toml`:

```toml
[tool.ruff.lint]
select = ["E", "F", "I", "UP", "B", "BLE", "SIM", "PTH", "T20", "ERA", "DTZ", "RUF"]
ignore = ["E501"]

[tool.pyright]
typeCheckingMode = "strict"
```

Run these commands after the last edit. All must pass with no error:

1. `uv run ruff check --fix .`
2. `uv run ruff format .`
3. `uv run pyright`
4. `uv run pytest`

If a library is badly typed, silence the precise rule on the precise line, with the reason: `# pyright: ignore[reportUnknownMemberType]  # untyped library`. Never relax strict mode for the whole project.

## Structure

- Put the code in `src/<package>/` and the tests in `tests/`, with the same tree.
- Give each module one responsibility. Split it at around 300 lines.
- Keep entry points (`cli.py`, `__main__.py`, routes, jobs) free of business logic.
- Put only re-exports in `__init__.py`.
- Load all configuration in one `config.py` with Pydantic Settings. Never hardcode a secret, a path or a URL.

## Code

- Type every parameter and return value. Never use `Any`: use a precise type, `object`, a `Protocol` or a type parameter.
- Use `@dataclass(frozen=True, slots=True)` for internal data. Use Pydantic only at the boundaries: API, configuration, files.
- Use `Enum` or `Literal` for fixed values, never repeated strings.
- Keep functions under about 30 lines. Use early returns instead of nested conditions.
- Separate calculations from database, network and file access. Never modify an argument: return a new value.
- Write a Google-style docstring only when the name and types are not enough. Say what they do not.
- Comments explain why, not what. Never leave commented-out code.
- Use `logging`, never `print` outside the command line interface. Never log a secret.

## Validation

- Validate everything that comes from outside (request, file, configuration, external API) where it enters.
- Represent a value that has a format or a rule with its own type. Creating it with an invalid value raises an error, and functions receive this type instead of a `str` or a number:

```python
@dataclass(frozen=True, slots=True)
class Email:
    value: str

    def __post_init__(self) -> None:
        if not EMAIL_PATTERN.fullmatch(self.value):
            raise InvalidEmailError


def send_invoice(recipient: Email, invoice: Invoice) -> None: ...
```

- At the start of a function, check what the types do not guarantee, such as a start date before an end date. Raise an explicit error.
- Do not check again what a type already guarantees.

## Errors

- Fail early. Never return a default value to hide a failure.
- Catch the narrowest exception, and only to handle it or add context. Never write an empty `except`. Catch `Exception` only at the outermost level, to log the error and convert it.
- Use `raise ... from error` when converting an exception.
- Create project exceptions in `errors.py`, with one base class, when the code must tell its own errors apart.
- For errors sent to another service or to a frontend, apply the `api` skill.

## Data

- Use Polars. Use pandas only when a library requires it, and convert at that boundary.
- Add `numpy` to the development dependencies of a project that uses Polars. The types of Polars refer to it, and strict `pyright` reports errors without it.
- Build pipelines with lazy frames (`scan_*`, `lazy`) and call `collect` once, at the end.

## Tests

- Use `pytest`. Add tests with every feature and every fix. Start a fix with a test that fails.
- Test the normal case, the limits and the invalid inputs.
- Name tests after the behavior: `test_email_without_domain_is_rejected`.
- Never use the network or a real database in unit tests. Test database code separately, on a temporary database.
- Make tests deterministic: fix the seeds, and never depend on the current time or the order of execution.
