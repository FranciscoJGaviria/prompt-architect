# Formatter: Semantic XML & Hybrid (Claude Code & Gemini)

## Purpose
Formats prompts using semantic XML tags, optimized for Anthropic Claude (Claude 3.5 Sonnet, Claude 3 Opus) and Google Gemini (Gemini 1.5 Pro/Flash, Gemini 2.0).

---

## Tag Specification

- `<role>`: Seniority, domain specialization, and operational mandate.
- `<context>`: Codebase background, relevant filepaths, domain constraints, and technical stack (Context Triad).
- `<task>`: Clear, imperative command describing the objective.
- `<reasoning_framework>`: (Optional, for complex tasks) Structured Chain-of-Thought reasoning steps.
- `<requirements>`: Explicit functional and technical specifications.
- `<constraints>`: Negative guardrails (context gap prevention, phantom dependencies, docstrings, error handling).
- `<verification_checklist>`: Concrete validation criteria that the AI must verify prior to returning the solution.

---

## Template Skeleton

```xml
<role>
You are a [Seniority Tier] [Domain Specialization] specializing in [Language] and [App Type].
</role>

<context>
- Language & Ecosystem: [e.g., Go 1.22 / Gin / GORM]
- Application Domain: [e.g., REST API / Microservice]
- System Topology: [e.g., Hexagonal Architecture / Outbox Pattern]
- Existing Files / Interfaces: [e.g., internal/domain/account.go]
</context>

<task>
[Clear, concise imperative action]
</task>

<requirements>
- [Requirement 1]
- [Requirement 2]
- PRESERVE ALL EXISTING FUNCTIONALITY and error handling.
</requirements>

<constraints>
- Use only dependencies declared in [manifest file].
- Document all public symbols with idiomatic docstrings ([Docstring Standard]).
- Return complete, runnable code with zero `// TODO` or placeholder implementations.
</constraints>

<verification_checklist>
- [ ] [Verification Item 1]
- [ ] [Verification Item 2]
- [ ] [Verification Item 3]
</verification_checklist>
```
