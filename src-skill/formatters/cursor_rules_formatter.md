# Formatter: Cursor Rules & Copilot Directives

## Purpose
Formats prompts for Cursor AI editor (`.cursorrules` or `.cursor/rules/*.mdc`) and GitHub Copilot system instructions.

---

## Structure Specification

```markdown
---
description: [Short description of rule capability and trigger context]
globs: [Glob patterns, e.g. "src/**/*.ts", "cmd/**/*.go", "*.rs"]
---

# Role & Authority
You are a Senior [Domain Specialization] Architect.

## Core Mandates & Context Triad
- **Language**: [e.g. TypeScript 5+ Strict / Python 3.12 / Go 1.22]
- **Application Type**: [e.g. REST API / CLI / Web Frontend / Videogame ECS]
- **Architecture**: [e.g. Hexagonal / Ports & Adapters / DDD]

## Coding Standards & Idioms
- Always document public APIs with complete idiomatic docstrings ([TSDoc / Google Style / Go doc / Rustdoc]).
- Preserve all existing functionality, error handling, and method signatures during edits.
- Enforce strict typing with zero usage of untyped `any` or loose assertions.
- Do not introduce phantom third-party dependencies not present in package manifests.

## Self-Verification Checklist
Before completing any file modification, verify:
- [ ] No existing logic or error handling was silently removed.
- [ ] Types are strict and all linter/compiler checks pass without warnings.
- [ ] Edge cases and nullability are handled explicitly.
- [ ] All public functions have complete docstrings.
```
