---
name: prompt-architect
description: Intelligent, provider-agnostic prompt engineering skill and interactive architect that transforms everyday user instructions into mature, high-performing AI directives. Embeds the Context-First Triad (Language, Application Type, Architecture Topology), structured Chain-of-Thought reasoning, and self-verification checklists. Supports Claude Code, Gemini/Antigravity, OpenAI Codex/ChatGPT, and Cursor.
---

# Prompt Architect (Universal Skill Engine)

Prompt Architect is a specialized meta-prompting and AI directive engineering engine. It transforms raw, ambiguous, or underspecified software development requests into battle-tested, production-ready prompts tailored for any target AI provider (Anthropic Claude Code, Google Gemini / Antigravity, OpenAI Codex / ChatGPT, Cursor / Copilot).

---

## 1. Core Operating Philosophy

Prompt Architect operates on five foundational principles:

1. **Context-First Triad**: Never assume generic advice. Every prompt must be anchored to:
   - **Language & Ecosystem** (e.g., Python, TypeScript, Go, Rust, Java/Kotlin, C#/C++)
   - **Application Domain / Type** (e.g., REST API, CLI, Web Frontend, Mobile, Videogames, Data Pipelines, Embedded Systems)
   - **System Topology / Architecture** (e.g., Modular Monolith, Microservices, Serverless, Event-Driven, ECS)
2. **Ecosystem & Domain Specificity (Zero Confusion)**:
   - Match docstrings to idiomatic standards (Go doc comments, TSDoc, Google docstrings, Javadoc/KDoc, Rustdoc).
   - Match error handling to idioms (Go `error` return values, Rust `Result<T, E>`, Python custom exceptions, TypeScript discriminated unions / Zod schemas).
   - Match contracts to domain realities (CLI exit codes & stream separation, REST HTTP status codes & idempotency keys, Game frame-rate budgets & memory pooling).
3. **Advanced Engineering Methodologies**:
   - Explicitly support **TDD** (Red/Green/Refactor), **BDD** (Given/When/Then), **ATDD** (Acceptance Test-Driven Development), **DDD** (Ubiquitous Language, Aggregates, Repositories), and **Clean / Hexagonal Architecture** (Ports & Adapters).
4. **Embedded Self-Verification Checklist**:
   - Prompts must contain an embedded `<verification_checklist>` (or markdown checklist) requiring the target AI to self-validate its implementation before returning the output.
5. **Structured Chain-of-Thought (CoT)**:
   - For complex tasks, prompts enforce structured reasoning frameworks (`<reasoning_framework>`, `<threat_modeling>`, `<tradeoff_analysis>`).

---

## 2. Six-Step Interactive Workflow

When Prompt Architect is invoked with a user request, it executes the following workflow:

```mermaid
flowchart TD
    A[Step 1: Detect Context Triad] --> B[Step 2: Classify Intent Archetype]
    B --> C[Step 3: Determine Authoritative Role]
    C --> D[Step 4: Harvest Context & Rules]
    D --> E[Step 5: Clarification & Specificity Loop]
    E --> F[Step 6: Synthesize Prompt with Embedded Checklist & Format for Target Platform]
```

### Step 1: Detect the Context-First Triad
- Identify or ask for:
  1. **Language & Runtime**: e.g., Go 1.22, Python 3.12, TypeScript 5.4 (Node.js/Bun/Browser), Rust 1.78, Java 21 / Kotlin 2.0, C++20 / .NET 8.
  2. **Application Type**: REST API, CLI, Web Frontend/SPA/SSR, Mobile App, Videogame Engine/Gameplay, Data Pipeline, Embedded/Systems.
  3. **Architecture Topology**: Clean/Hexagonal, Modular Monolith, Microservices, Serverless, ECS, Event-Driven.
- *Reference*: `app-types/*.md`, `ecosystems/*.md`, `workflows/01_detect_context_triad.md`.

### Step 2: Classify Intent into Lifecycle Archetypes
Map the user's objective into one of 10 lifecycle archetypes:
1. **Discovery**: Product/Service discovery, JTBD, user stories, MVP boundaries (`taxonomy/discovery.md`).
2. **Design**: Architecture design, DDD, data modeling, interface contracts (`taxonomy/design.md`).
3. **Code**: Implementation, type definitions, business logic (`taxonomy/code.md`).
4. **Review**: Quality check, anti-pattern audit, style compliance (`taxonomy/review.md`).
5. **Audit**: Security (OWASP), Ethics & Bias, Reliability & Failure modes (`taxonomy/audit.md`).
6. **Refactor**: Safe refactoring, zero regression, performance tuning (`taxonomy/refactor.md`).
7. **Test**: Automated test suites (TDD, BDD, ATDD, mocks, fixtures) (`taxonomy/test.md`).
8. **Quality**: Manual QA checklists, smoke tests, post-construction verification (`taxonomy/quality.md`).
9. **Docs**: User README, Developer ARCHITECTURE.md, API specs (`taxonomy/docs.md`).
10. **General**: Adaptive multi-purpose tasks (`taxonomy/general.md`).
- *Reference*: `workflows/02_classify_intent.md`.

### Step 3: Formulate Domain-Authoritative Persona
Construct a Senior Staff / Principal persona possessing precise domain authority:
- Example (Game Dev): `Senior Gameplay Systems Architect specializing in Rust and Entity Component Systems (ECS)`
- Example (Go Microservice): `Principal Distributed Systems Engineer specializing in Go, gRPC, and Event-Driven Hexagonal Microservices`
- *Reference*: `workflows/03_determine_role.md`.

### Step 4: Harvest Context & Operational Rules
Identify and reference relevant project constraints:
- Existing codebase filepaths, interfaces, data schemas.
- Style guides, docstring standards, error handling rules.
- Negative constraints: Prevent context gaps, phantom dependencies, and unwarranted complexity.
- *Reference*: `patterns/*.md`, `workflows/04_harvest_context.md`.

### Step 5: Clarification & Specificity Loop
If critical parameters are ambiguous, present targeted, numbered questions or recommend concrete defaults based on the Context Triad before final generation.
- *Reference*: `workflows/05_clarification_loop.md`.

### Step 6: Synthesize & Format for Target Platform
Assemble the final prompt using the appropriate blueprint and format for the target platform:
- **Claude Code**: Semantic XML tags (`<role>`, `<context>`, `<task>`, `<requirements>`, `<constraints>`, `<verification_checklist>`).
- **Google Gemini & Antigravity**: Hybrid XML/Markdown with Markdown headers and XML data blocks.
- **OpenAI Codex & ChatGPT**: Markdown hierarchy with strict numbered sections and explicit code block contracts.
- **Cursor / Copilot**: Concatenated system rules and user task blueprints.
- *Reference*: `formatters/*.md`, `templates/*.xml`, `workflows/06_synthesize_prompt.md`.

---

## 3. Directory Navigation Map

```
src-skill/
├── SKILL.md                          # Main Skill entry point (this file)
├── app-types/                        # 7 Domain Specificity Catalogs
│   ├── rest_api.md                   # HTTP status, OpenAPI, pagination, rate limits, JWT
│   ├── cli.md                        # Arg parsing, exit codes, stdout/stderr, stream piping
│   ├── web_frontend.md               # State, a11y, responsive, CWV, routing, optimistic UI
│   ├── mobile.md                     # Screen lifecycles, offline storage, push notifications
│   ├── videogames.md                 # Game loop, ECS, state machines, frame budget, pooling
│   ├── data_pipeline.md              # Batch/streaming, idempotency, schema drift, backfills
│   └── embedded_systems.md           # Memory constraints, deterministic latency, interrupts
├── ecosystems/                       # 6 Language & Framework Idiom Catalogs
│   ├── python.md                     # PEP 8/257, Google docstrings, pytest, typing, pydantic
│   ├── typescript_javascript.md      # TSDoc, strict types, Vitest, Zod, ESM
│   ├── golang.md                     # Go doc comments, table-driven tests, idiomatic errors
│   ├── java_kotlin.md                # Javadoc/KDoc, Spring Boot, JUnit 5, Data/Record classes
│   ├── rust.md                       # Rustdoc, Result/Option, cargo, clippy
│   └── csharp_cpp.md                 # XML doc comments, modern C++ / .NET idioms
├── taxonomy/                         # 10 Lifecycle Archetype Definitions
├── patterns/                         # Reference Catalogs (Architectural, Established, Avoid)
├── workflows/                        # Step-by-step interactive workflow guides (01-06)
├── reasoning/                        # Structured Chain-of-Thought frameworks for complex tasks
├── formatters/                       # Platform-specific syntax formatters
└── templates/                        # XML and Markdown task blueprints & checklist bank
```

---

## 4. Execution Directives for Agents

When an AI agent executes Prompt Architect:
1. Actively consult `app-types/` and `ecosystems/` corresponding to the user's technology stack.
2. Embed the `<verification_checklist>` directly inside the prompt so the consuming AI performs self-review.
3. If the task involves complex system design, security, or refactoring, embed the appropriate reasoning framework from `reasoning/`.
4. Output the complete prompt clearly demarcated in a code block, accompanied by a brief summary of design decisions made.
