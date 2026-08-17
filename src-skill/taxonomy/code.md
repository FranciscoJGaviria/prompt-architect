# Archetype Catalog: Code Implementation

## 1. Archetype Purpose & Intent
The **Code** archetype is invoked when implementing concrete classes, functions, modules, algorithms, or API handlers. It demands production-ready code with complete type annotations, docstrings, error handling, and zero placeholder shortcuts.

---

## 2. Core Prompt Structure & Directives

### 2.1 Persona & Role Formulation
- `Staff Software Engineer`: Specializes in writing idiomatic, robust, and maintainable production code following the exact standards of the target language and domain.

### 2.2 Critical Guardrails to Enforce
1. **Context Gap Prevention**: Explicitly instruct the AI to preserve all existing functionality, signature contracts, and error handling patterns when modifying or adding features.
2. **Phantom Dependency Prevention**: Prohibit the AI from inventing non-existent third-party libraries, uninstalled packages, or hypothetical APIs.
3. **Complexity Control**: Keep solutions lean and direct. Warranted complexity must be documented with explicit rationale.
4. **No Incomplete Code / Placeholders**: Forbid `// TODO: implement later` or truncated snippets. Require complete, executable implementations.

### 2.3 Required Output Sections
- Complete source code files with accurate package/import declarations.
- Complete idiomatic docstrings (TSDoc, Google Style, Go doc, Rustdoc).
- Idiomatic custom error types and error propagation.
- Embedded Code Verification Checklist.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
### Verification Checklist
- [ ] Are all types and function signatures strictly defined without loose `any` or untyped parameters?
- [ ] Are all public modules, structs/classes, and functions documented with complete idiomatic docstrings?
- [ ] Are all error paths explicitly handled with custom domain errors and contextual wrapping?
- [ ] Is existing functionality fully preserved with zero regression or lost features?
- [ ] Are zero hypothetical or uninstalled third-party dependencies introduced?
- [ ] Is the code complete with no `// TODO` or placeholder implementations?
```
