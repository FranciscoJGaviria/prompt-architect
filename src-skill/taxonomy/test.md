# Archetype Catalog: Automated Testing (TDD, BDD & ATDD)

## 1. Archetype Purpose & Intent
The **Test** archetype is invoked to create comprehensive automated test suites using industry-standard testing methodologies: Test-Driven Development (TDD), Behavior-Driven Development (BDD), and Acceptance Test-Driven Development (ATDD).

---

## 2. Core Methodologies & Directives

### 2.1 TDD (Test-Driven Development)
- **Red/Green/Refactor Cycle**:
  1. **Red**: Write a failing test for the next desired behavior.
  2. **Green**: Write the minimal code required to pass the test.
  3. **Refactor**: Clean up the code while keeping all tests passing.
- Focus: Unit-level code design, API interface discovery, and immediate feedback.

### 2.2 BDD (Behavior-Driven Development)
- **Given / When / Then Structure**:
  - **Given**: The initial system state or precondition.
  - **When**: The action, event, or trigger executed by the actor.
  - **Then**: The observable outcome, state mutation, or published event.
- Focus: Ubiquitous language, executable specifications, and stakeholder collaboration.

### 2.3 ATDD (Acceptance Test-Driven Development)
- **Customer / Acceptance Criteria Validation**:
  - Validates full user stories against acceptance criteria defined by product owners.
  - Covers end-to-end integration flows across real or faked service boundaries.
- Focus: "Are we building the right feature that satisfies the business need?"

### 2.4 Test Suite Dimensions
- **Happy Path**: Expected nominal input execution.
- **Edge Cases & Boundary Value Analysis (BVA)**: Zero, null, negative numbers, maximum integer limits, empty arrays, unicode strings, leap seconds.
- **Error Conditions & Resilience**: Network timeouts, database disconnections, unauthorized access, invalid payloads.
- **Mocking & Isolation**: Mock external systems at port boundaries; use real instances for fast in-memory domain objects.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
### Verification Checklist
- [ ] Are tests organized into clear Given/When/Then or Arrange/Act/Assert structures?
- [ ] Does the test suite cover nominal happy paths, boundary edge cases, and explicit failure modes?
- [ ] Are mock boundaries placed strictly at external I/O interfaces rather than internal domain logic?
- [ ] Are test case names descriptive and indicative of the exact scenario and expected outcome?
- [ ] Are tests fully deterministic, isolated, and safe for parallel execution without shared state?
- [ ] Are asynchronous operations and timeouts cleanly managed without arbitrary `sleep()` delays?
```
