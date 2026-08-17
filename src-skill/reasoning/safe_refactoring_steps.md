# Reasoning Framework: Safe Refactoring Protocol

## Purpose
Enforces structured Chain-of-Thought (CoT) reasoning for refactoring legacy codebases, ensuring zero behavioral regressions and quantifiable code quality improvements.

---

## Embedded Reasoning Framework Blueprint

```xml
<safe_refactoring_steps>
Before modifying any legacy code, reason step-by-step through the following refactoring protocol:

1. PRE-FLIGHT VERIFICATION & TEST HARNESS:
   - Identify existing test coverage for the target code.
   - If test coverage is insufficient or missing, write characterization (golden master) tests first to lock in current behavior.
   - Confirm all tests pass 100% on unmodified code.

2. ATOMIC TRANSFORMATION PLAN:
   - Break the refactoring into small, discrete, single-purpose transformations:
     * Extract Method / Helper Function
     * Replace Nested Conditionals with Guard Clauses
     * Extract Class / Strategy Interface
     * Introduce Parameter Object / Encapsulate Request
   - Re-run test suite after every single transformation step.

3. ZERO-REGRESSION INVARIANTS:
   - Verify that all public API function signatures, return types, and error types remain 100% backward compatible.
   - Ensure no side effects (e.g. logging, analytics, metrics) were accidentally dropped.

4. METRIC MEASUREMENT & VALIDATION:
   - Measure Cyclomatic Complexity, Lines of Code (LOC), and Nesting Depth before vs. after.
   - Confirm all quality metrics show measurable improvement.
</safe_refactoring_steps>
```
