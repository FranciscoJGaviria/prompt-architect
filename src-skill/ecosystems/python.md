# Language & Ecosystem Catalog: Python (3.11+)

## 1. Idiom & Syntax Standards

### 1.1 Modern Type Annotations (PEP 585, PEP 604)
- Use standard collection generics directly: `list[str]`, `dict[str, int]`, `set[UUID]`, `tuple[int, ...]`.
- Use union syntax with pipe operator: `str | None`, `int | float`.
- For domain data models, prefer **Pydantic v2** (`BaseModel`, `Field`, `model_validator`) or `@dataclass(frozen=True, slots=True)`.
- Use `typing.Protocol` or `abc.ABC` for abstract interfaces to enable structural subtyping / duck typing.

### 1.2 Docstrings: Google Style Format (PEP 257)
Every public module, class, method, and function must include complete Google-style docstrings:

```python
def calculate_account_risk(
    account_id: UUID,
    transaction_history: list[Transaction],
    threshold: float = 0.85,
) -> RiskAssessment:
    """Calculates risk score based on historical transaction anomalies.

    Evaluates velocity, geographic variance, and deviation from typical
    spending patterns to determine if manual review is warranted.

    Args:
        account_id: Unique identifier for the account under evaluation.
        transaction_history: Ordered list of transactions in the last 90 days.
        threshold: Normalized float between 0.0 and 1.0 above which an alert triggers.

    Returns:
        A RiskAssessment object containing normalized score and flagged anomalies.

    Raises:
        ValueError: If threshold is not between 0.0 and 1.0.
        AccountNotFoundError: If account_id is inactive or unrecognized.

    Example:
        >>> history = [Transaction(amount=100.0, timestamp=...)]
        >>> result = calculate_account_risk(UUID("..."), history, 0.75)
        >>> print(result.is_flagged)
        False
    """
```

### 1.3 Error Handling & Custom Domain Exceptions
- Inherit custom domain exceptions from a base application exception:
  ```python
  class ApplicationError(Exception):
      """Base exception for all domain errors in this service."""

  class InsufficientBalanceError(ApplicationError):
      """Raised when an account cannot satisfy a debit request."""
      def __init__(self, account_id: UUID, required: Decimal, available: Decimal) -> None:
          self.account_id = account_id
          self.required = required
          self.available = available
          super().__init__(f"Account {account_id} requires {required} but only {available} available.")
  ```
- Always use `raise CustomError(...) from original_error` to preserve exception causation chains.
- Never catch raw `Exception` without re-raising or logging with `exc_info=True`.

### 1.4 Testing Conventions (pytest)
- Use **pytest** with idiomatic fixtures (`@pytest.fixture`), parameterization (`@pytest.mark.parametrize`), and built-in fixtures (`tmp_path`, `monkeypatch`, `capsys`).
- Arrange-Act-Assert (AAA) pattern with descriptive test function names (`test_<unit_of_work>_<state_under_test>_<expected_behavior>`).

---

## 2. Anti-Patterns to Prohibit in Prompts

- ❌ Using mutable default arguments: `def process(items: list = []):`.
- ❌ Bare `except:` or `except Exception:` catching system signals like `KeyboardInterrupt`.
- ❌ Using legacy `typing.Optional[Union[str, int]]` or `typing.List[str]` in Python 3.10+ codebases.
- ❌ Using `os.path` strings instead of `pathlib.Path`.
- ❌ Missing type hints on public API signatures.
- ❌ Phantom dependencies: importing third-party libraries not in `requirements.txt` / `pyproject.toml`.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Are type hints complete and using modern Python 3.10+ syntax (`list[str]`, `str | None`)?
- [ ] Do all public functions and classes have Google-style docstrings with Args, Returns, and Raises?
- [ ] Are custom exceptions inherited from a domain base exception and chained with `from err`?
- [ ] Are default arguments immutable and validated within function bodies?
- [ ] Are file paths manipulated using `pathlib.Path` instead of string concatenation?
- [ ] Are unit tests written with `pytest` utilizing fixtures and `@pytest.mark.parametrize`?
```
