# Workflow Step 4: Harvest Context & Operational Rules

## Purpose
Harvest existing workspace files, interface signatures, data structures, and negative constraints to ground the generated prompt in reality and prevent hallucinations.

---

## Context Elements to Extract

1. **Existing Code & Signatures**:
   - Relevant interfaces, types, schemas, and public signatures.
   - Example: `@models/user.py`, `internal/domain/order.go`.
2. **Ecosystem & Style Conventions**:
   - Specific docstring formats (Google style, TSDoc, Go doc, Rustdoc).
   - Strict typing policies and linter/formatter configurations.
3. **Negative Constraints & Anti-Patterns**:
   - Context gap prevention: "Preserve all existing error handling and function signatures."
   - Dependency constraints: "Use standard library only" or "Use existing dependencies from `go.mod`."
   - Architectural constraints: "Do not import database models into the domain package."
