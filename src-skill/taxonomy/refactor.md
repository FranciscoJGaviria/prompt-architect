# Archetype Catalog: Safe Refactoring & Zero Regression

## 1. Archetype Purpose & Intent
The **Refactor** archetype is invoked to modernize legacy code, eliminate technical debt, enhance modularity, or improve performance while strictly guaranteeing **zero functional regression**.

---

## 2. Core Prompt Structure & Directives

### 2.1 Persona & Role Formulation
- `Principal Refactoring Specialist & Software Craftsman`: Specializes in safe transformation techniques (Martin Fowler's refactoring catalog), behavior-preserving transformations, test harness verification, and architectural simplification.

### 2.2 The Three-Step Safe Refactoring Protocol
1. **Step 1: Pre-Flight Verification**:
   - Establish existing behavioral baselines.
   - Ensure an automated test suite is active and passing before any code is modified. If missing, generate characterization tests first.
2. **Step 2: Incremental Transformation**:
   - Apply single transformations per step (e.g., Extract Strategy, Replace Nested Conditionals with Guard Clauses, Introduce Parameter Object).
   - Re-run test suite after every incremental transformation.
3. **Step 3: Post-Refactor Verification & Metric Comparison**:
   - Measure cyclomatic complexity, lines of code, and test coverage before and after.

### 2.3 Required Output Format
- Refactoring Strategy & Transformation Plan.
- Before vs. After Code Comparison (Diff or side-by-side).
- Refactoring Impact Metrics Table:
  | Metric | Before | After | Delta / Improvement |
  | :--- | :--- | :--- | :--- |
  | Cyclomatic Complexity | 18 | 4 | -77% |
  | Lines of Code | 240 | 145 | -40% |
  | Nesting Depth | 5 levels | 2 levels | -60% |
- Embedded Refactoring Verification Checklist.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
### Verification Checklist
- [ ] Are all existing unit and integration tests passing with zero behavioral regressions?
- [ ] Are public API signatures and contracts 100% backward compatible?
- [ ] Has cyclomatic complexity and nesting depth been measurably reduced?
- [ ] Have code duplications and dead code paths been eliminated?
- [ ] Are all new modules and extracted classes documented with idiomatic docstrings?
- [ ] Is the refactoring broken down into small, verifiable, atomic commits/steps?
```
