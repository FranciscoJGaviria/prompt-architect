# Prompt Architect 🏛️

> **The Intelligent, Provider-Agnostic AI Directive Engineering Engine**  
> *Transforming everyday instructions into mature, high-performing, production-grade AI directives.*

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platforms: Multi](https://img.shields.io/badge/Platforms-Claude%20%7C%20Gemini%20%7C%20Codex%20%7C%20Cursor-orange.svg)]()
[![Status: Production Ready](https://img.shields.io/badge/Status-Production%20Ready-brightgreen.svg)]()

---

## 🌟 Overview

**Prompt Architect** is a specialized meta-prompting and AI directive engineering engine. It bridges the gap between high-level developer intent and the deep structural precision required for modern AI coding assistants to produce production-grade software without bugs, context gaps, or hallucinations.

Prompt Architect is **100% provider-agnostic** and delivers tailored prompts for:
- **Anthropic Claude Code** (Semantic XML `<role>`, `<task>`, `<requirements>`, `<constraints>`, `<verification_checklist>`)
- **Google Gemini & Antigravity IDE** (Hybrid Markdown/XML architecture)
- **OpenAI Codex & ChatGPT** (Structured Markdown hierarchies)
- **Cursor & Copilot** (`.cursorrules` & prompt directives)

---

## 🧱 The 5 Core Principles

1. **Context-First Triad (Ecosystem + App Type + Architecture)**:
   - Eliminates generic, superficial advice by anchoring every prompt to:
     1. **Target Language & Ecosystem**: Go, TypeScript, Python, Rust, Java/Kotlin, C#/C++.
     2. **Application Domain / Type**: REST API, CLI, Web Frontend, Mobile, Videogames (ECS), Data Pipelines, Embedded/Firmware.
     3. **System Topology & Architecture**: Clean/Hexagonal, Modular Monolith, Microservices, Event-Driven, ECS.
2. **Domain & Language Specificity (Zero Confusion)**:
   - Maps docstring styles accurately (Google style for Python, TSDoc for TypeScript, Go doc for Go, Rustdoc for Rust).
   - Maps domain constraints accurately (POSIX exit codes for CLIs, HTTP semantics for REST APIs, 60 FPS frame budgets for Game Engines).
3. **Advanced Engineering Methodologies**:
   - Built-in support for **TDD** (Red/Green/Refactor), **BDD** (Given/When/Then), **ATDD** (Acceptance Criteria validation), **DDD** (Ubiquitous Language, Aggregates), and **Clean / Hexagonal Architecture** (Ports & Adapters).
4. **Embedded Self-Verification Checklist**:
   - Every synthesized prompt embeds a `<verification_checklist>` directly inside the prompt body, forcing the executing AI to self-review before returning code.
5. **Structured Chain-of-Thought (CoT) for Complex Tasks**:
   - Injects structured reasoning blueprints (`<reasoning_framework>`, `<architectural_tradeoffs>`, `<threat_modeling>`, `<safe_refactoring_steps>`) for deep multi-module tasks.

---

## 🚀 Quick Start & Installation

### Option 1: Universal Interactive Installer

Run the universal installer from the repository root:

```bash
./platforms/install.sh
```

Or pass direct flags:

```bash
# Install to Google Antigravity & Gemini CLI (Global)
./platforms/install.sh --platform antigravity --mode global

# Install to Anthropic Claude Code (Project CLAUDE.md)
./platforms/install.sh --platform claude --mode project

# Install to Cursor / OpenAI Codex (.cursorrules)
./platforms/install.sh --platform cursor

# Install to all platforms
./platforms/install.sh --platform all
```

---

### Option 2: Platform-Specific Installation

#### 🔷 Google Antigravity & Gemini CLI
Installs Prompt Architect as a custom Antigravity agent skill:
```bash
./platforms/antigravity-gemini/install.sh global  # or 'local'
```
*Usage in Antigravity:*
```
Use prompt-architect to design a resilient Go microservice with gRPC and Kafka.
```

#### 🟣 Anthropic Claude Code
Installs Prompt Architect into `CLAUDE.md` or as a custom command:
```bash
./platforms/claude-code/install.sh project  # or 'global'
```
*Usage in Claude Code:*
```
/prompt-architect Refactor this legacy Python CSV processor into clean SOLID classes
```

#### 🟢 Cursor AI & OpenAI Codex
Installs Prompt Architect rules into `.cursorrules`:
```bash
./platforms/codex-cursor/install.sh
```

---

## 📂 Repository Architecture

```
prompt-architect/
├── spec/                                   # Project Specifications & Implementation Plan
│   └── implementation_plan.md
├── src-skill/                              # Core Provider-Agnostic Skill Engine
│   ├── SKILL.md                            # Universal Skill Definition & Instructions
│   ├── app-types/                          # 7 Application Domain Catalogs
│   │   ├── rest_api.md                     # HTTP status, OpenAPI, pagination, rate limits, auth
│   │   ├── cli.md                          # Arg parsing, exit codes, stdout/stderr, stream piping
│   │   ├── web_frontend.md                 # State, a11y, responsive, CWV, routing, optimistic UI
│   │   ├── mobile.md                       # Screen lifecycles, offline storage, push notifications
│   │   ├── videogames.md                   # Game loop, ECS, state machines, frame budget, pooling
│   │   ├── data_pipeline.md                # Batch/streaming, idempotency, schema drift, backfills
│   │   └── embedded_systems.md             # Memory constraints, deterministic latency, interrupts
│   ├── ecosystems/                         # 6 Language & Framework Idiom Catalogs
│   │   ├── python.md                       # PEP 8/257, Google docstrings, pytest, typing, pydantic
│   │   ├── typescript_javascript.md        # TSDoc, strict types, Vitest, Zod, ESM
│   │   ├── golang.md                       # Go doc comments, table-driven tests, idiomatic errors
│   │   ├── java_kotlin.md                  # Javadoc/KDoc, Spring Boot, JUnit 5, Data/Record classes
│   │   ├── rust.md                         # Rustdoc, Result/Option, cargo, clippy
│   │   └── csharp_cpp.md                   # XML doc comments, modern C++ / .NET idioms
│   ├── taxonomy/                           # 10 Full Product Lifecycle Prompt Archetypes
│   │   ├── discovery.md                    # Product/Service Discovery ("The What" & "The Why", JTBD)
│   │   ├── design.md                       # Architecture (DDD, Hexagonal, Microservices, Serverless)
│   │   ├── code.md                         # Implementation, types, idiomatic error contracts
│   │   ├── review.md                       # Quality check & anti-pattern audits
│   │   ├── audit.md                        # Security (OWASP), Ethics & Reliability
│   │   ├── refactor.md                     # Safe refactoring & zero-regression
│   │   ├── test.md                         # Automated test suites (TDD, BDD, ATDD, table-driven, mocks)
│   │   ├── quality.md                      # Manual QA, Smoke Tests, Regression & Post-Construction
│   │   ├── docs.md                         # User README, Developer ARCHITECTURE.md
│   │   └── general.md                      # Adaptive general-purpose tasks
│   ├── patterns/                           # Reference Pattern Catalogs
│   │   ├── architectural_patterns.md       # DDD, Hexagonal, Onion, Modular Monolith, Microservices
│   │   ├── communication_patterns.md       # Sync (REST/gRPC) vs Async (Kafka/RabbitMQ/PubSub)
│   │   ├── established_patterns.md         # SOLID, Strategy, DI, Parameterized Queries, TDD/BDD/ATDD
│   │   └── patterns_to_avoid.md            # Unidiomatic patterns, phantom dependencies, context gaps
│   ├── workflows/                          # 6 Adaptive Interaction Workflows
│   │   ├── 01_detect_context_triad.md      # Language + App Type + Architecture discovery
│   │   ├── 02_classify_intent.md           # Prompt target & archetype detector
│   │   ├── 03_determine_role.md            # Senior persona & domain authority formulation
│   │   ├── 04_harvest_context.md           # Local files, styleguides, remote hubs
│   │   ├── 05_clarification_loop.md        # Targeted discovery & specificity drill-down
│   │   └── 06_synthesize_prompt.md         # CoT, embedded checklist & prompt assembly
│   ├── reasoning/                          # 6 Chain-of-Thought Reasoning Frameworks
│   │   ├── product_discovery_framework.md  # Problem definition, user needs, MVP boundaries
│   │   ├── architectural_reasoning.md      # Topologies, DDD bounded contexts, sync/async trade-offs
│   │   ├── game_architecture_reasoning.md  # Game loop, ECS systems, memory & frame budget
│   │   ├── security_threat_model.md        # OWASP attack scenarios & mitigations
│   │   ├── reliability_failure_modes.md    # Circuit breakers, fallbacks, degradation
│   │   └── safe_refactoring_steps.md       # Pre-flight check, transformation, validation
│   ├── formatters/                         # Platform-Specific Prompt Formatters
│   │   ├── xml_hybrid_formatter.md         # Claude Code & Gemini standard
│   │   ├── markdown_formatter.md           # OpenAI Codex & standard CLI format
│   │   └── cursor_rules_formatter.md       # Cursor / Copilot rule format
│   └── templates/                          # Reusable XML/Markdown Blueprints
│       ├── product_discovery_blueprint.xml # Product discovery prompt blueprint
│       ├── complex_task_blueprint.xml      # With embedded CoT & Verification Checklist
│       ├── standard_task_blueprint.xml     # Lean task with embedded Checklist
│       ├── post_construction_qa_blueprint.xml # Smoke & regression testing prompt blueprint
│       └── verification_checklist_bank.md  # Domain-specific checklist templates
├── platforms/                              # Platform Installers & Adapters
│   ├── antigravity-gemini/                 # Antigravity & Gemini CLI integration
│   ├── claude-code/                        # Claude Code skill & slash command setup
│   ├── codex-cursor/                       # Cursor rules & Codex system presets
│   └── install.sh                          # Universal interactive installer script
└── examples/                               # 9 Real-World Transformation Case Studies
    ├── 01_product_discovery_expense_app/   # Product Discovery & Scope Prompt
    ├── 02_design_hexagonal_microservice/   # Hexagonal/DDD Go Microservice with gRPC & Kafka
    ├── 03_design_modular_cli_python/       # SOLID / Strategy Python CLI
    ├── 04_code_transaction_loader_ts/      # TypeScript Transaction Loader with TSDoc & Zod
    ├── 05_game_ecs_state_machine/          # Videogame ECS component & state machine prompt
    ├── 06_security_authentication_audit/   # OWASP Threat Modeling CoT & Parameterized SQL
    ├── 07_safe_refactoring_cli/            # Safe Refactoring with Zero-Regression Safeguards
    ├── 08_atdd_acceptance_test_suite/      # ATDD Acceptance Test Suite Prompt
    └── 09_post_construction_smoke_test/    # Manual QA & Smoke Test Procedures
```

---

## 📚 Real-World Transformation Examples

Check out the [examples/](examples/) directory for end-to-end case studies comparing raw user requests against transformed, production-ready AI directives:

1. [Example 01: Product Discovery & Scope (Expense Tracking App)](examples/01_product_discovery_expense_app/README.md)
2. [Example 02: Hexagonal Go Microservice Design (gRPC & Kafka)](examples/02_design_hexagonal_microservice/README.md)
3. [Example 03: Modular CLI Design in Python (Strategy Pattern & POSIX Standards)](examples/03_design_modular_cli_python/README.md)
4. [Example 04: TypeScript Implementation (TSDoc, Zod & Vitest)](examples/04_code_transaction_loader_ts/README.md)
5. [Example 05: Videogame ECS Component & State Machine (Rust / Bevy)](examples/05_game_ecs_state_machine/README.md)
6. [Example 06: Security & OWASP Threat Model Audit (STRIDE & Hardened Code)](examples/06_security_authentication_audit/README.md)
7. [Example 07: Safe Refactoring & Zero Regression (Python CLI)](examples/07_safe_refactoring_cli/README.md)
8. [Example 08: ATDD Acceptance Test Suite (Checkout & Discounts)](examples/08_atdd_acceptance_test_suite/README.md)
9. [Example 09: Post-Construction Smoke Testing & Manual QA (Payment Webhook)](examples/09_post_construction_smoke_test/README.md)

---

## 📜 License

GNU AFFERO GENERAL PUBLIC LICENSE. See [LICENSE](LICENSE) for details.
