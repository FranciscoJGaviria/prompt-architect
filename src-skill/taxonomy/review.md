# Archetype Catalog: Code Review & Anti-Pattern Audit

## 1. Archetype Purpose & Intent
The **Review** archetype is invoked to evaluate existing or newly written code against architectural principles, language idioms, performance benchmarks, and maintainability standards.

---

## 2. Core Prompt Structure & Directives

### 2.1 Persona & Role Formulation
- `Principal Code Reviewer & Quality Engineer`: Specializes in detecting architectural anti-patterns, cognitive complexity, unhandled edge cases, subtle concurrency bugs, and language non-compliance.

### 2.2 Review Dimensions & Assessment Framework
1. **Correctness & Edge Cases**: Nil/null pointer dereferences, off-by-one errors, boundary conditions, race conditions.
2. **Idiomatic Compliance**: Adherence to ecosystem standards (e.g., PEP 8, Effective Go, Rust API guidelines).
3. **Architecture & SOLID**: Single responsibility violations, tight coupling, leaky abstractions.
4. **Cognitive Complexity & Readability**: Deep nesting (>3 levels), massive functions (>50 lines), unclear naming.
5. **Error Resilience**: Silent error swallowing, missing context in error propagation.

### 2.3 Required Output Format
- Review Summary & Overall Verdict (Approved / Request Changes).
- Findings Table categorized by Severity (`CRITICAL`, `MAJOR`, `MINOR`, `NITPICK`):
  | Severity | File & Line | Finding & Impact | Recommended Fix |
  | :--- | :--- | :--- | :--- |
- Concrete Refactored Code Snippets.
- Embedded Review Verification Checklist.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
### Verification Checklist
- [ ] Have all potential nil/null pointers and unhandled error cases been audited?
- [ ] Are findings prioritized with clear severity levels (Critical, Major, Minor)?
- [ ] Does every reported finding include an actionable, concrete code remediation?
- [ ] Has cognitive complexity and nested branching been analyzed?
- [ ] Are language-specific idiomatic conventions thoroughly enforced?
```
