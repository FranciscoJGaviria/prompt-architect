# Implementation Plan - Prompt Architect (Agnostic Multi-Platform Skill)

An intelligent, provider-agnostic assistant and skill that transforms everyday instructions into mature, high-performing AI directives. It supports **Anthropic Claude Code**, **Google Gemini & Antigravity**, **OpenAI Codex & ChatGPT**, and **Cursor**, using proven structural engineering patterns.

---

## 1. Core Principles & Design Enhancements

Based on your guidance and prompt engineering best practices:

1. **Context-First Triad: Ecosystem + App Type + Architecture**:
   - Before asking in-depth questions or suggesting patterns, Prompt Architect identifies:
     1. **Target Language & Ecosystem**: Python, TypeScript/JavaScript, Go, Java/Kotlin, Rust, C#/C++, etc.
     2. **Application Domain / Type**: REST API, CLI, Web Frontend/SPA/SSR, Mobile (iOS/Android/Flutter), Videogames (ECS/Game Loop/State Machines), Data & ETL Pipelines, Embedded/Systems.
     3. **System Topology & Architecture**: Modular Monolith, Microservices, Serverless, Multi-Role/Multi-Tenant Containerized apps.
2. **Ecosystem & App-Type Specificity (No Confusion)**:
   - Suggestions match both the language **and** the application domain:
     - **REST APIs**: OpenAPI schemas, HTTP status codes, idempotency, pagination, rate limiting, JWT/OAuth2, DB transactions.
     - **CLI Tools**: Argument parsing, clean exit codes, stdout vs stderr separation, piped I/O, terminal styling, progress bars.
     - **Web Apps**: State management, accessibility (a11y), responsive layouts, optimistic UI, bundle size, Core Web Vitals.
     - **Videogames**: Game loop (Update/FixedUpdate/Render), Entity Component System (ECS), finite state machines (FSM), frame-rate budget (60/120 FPS), asset pooling.
     - **Data Pipelines**: Batch/streaming, schema validation, idempotency, data lineage, retry backoffs.
     - **Docstrings & Idioms**: Go doc comments for Go, TSDoc for TypeScript, Google docstrings for Python, Javadoc for Java, Rustdoc for Rust.
3. **Advanced Methodologies**:
   - **TDD** (Test-Driven Development - Red/Green/Refactor)
   - **BDD** (Behavior-Driven Development - Given/When/Then, Gherkin)
   - **ATDD** (Acceptance Test-Driven Development - User story validation with customer/product acceptance criteria)
   - **DDD** (Domain-Driven Design - Ubiquitous Language, Aggregates, Bounded Contexts, Repositories)
   - **Clean / Onion / Hexagonal** (Ports & Adapters, Separation of Concerns)
4. **Embedded Self-Verification Checklist**:
   - The `<verification_checklist>` (or `### Verification Checklist`) is embedded **directly inside the primary prompt**.
   - The target AI must validate its solution against this concrete checklist before delivering the response.
5. **Structured Chain-of-Thought (CoT) for Complex Tasks**:
   - Explicit reasoning frameworks (`<reasoning_framework>`, `<assessment_framework>`, `<architectural_tradeoffs>`) for deep multi-module design, security threat modeling, and distributed system trade-offs.

---

## 2. Target Project Architecture

```
prompt-architect/
├── spec/                                   # Project Specifications & Implementation Plan
│   └── implementation_plan.md
├── src-skill/                              # Core Provider-Agnostic Skill Engine
│   ├── SKILL.md                            # Universal Skill Definition & Instructions
│   ├── app-types/                          # Application Domain & Type Catalogs
│   │   ├── rest_api.md                     # HTTP status, OpenAPI, pagination, rate limits, auth
│   │   ├── cli.md                          # Arg parsing, exit codes, stdout/stderr, stream piping
│   │   ├── web_frontend.md                 # State, a11y, responsive, CWV, routing, optimistic UI
│   │   ├── mobile.md                       # Screen lifecycles, offline storage, push notifications
│   │   ├── videogames.md                   # Game loop, ECS, state machines, frame budget, pooling
│   │   ├── data_pipeline.md                # Batch/streaming, idempotency, schema drift, backfills
│   │   └── embedded_systems.md             # Memory constraints, deterministic latency, interrupts
│   ├── ecosystems/                         # Language & Framework Idiom Catalogs
│   │   ├── python.md                       # PEP 8/257, Google docstrings, pytest, typing, pydantic
│   │   ├── typescript_javascript.md        # TSDoc, strict types, Vitest, Zod, ESM
│   │   ├── golang.md                       # Go doc comments, table-driven tests, idiomatic errors
│   │   ├── java_kotlin.md                  # Javadoc/KDoc, Spring Boot, JUnit 5, Data/Record classes
│   │   ├── rust.md                         # Rustdoc, Result/Option, cargo, clippy
│   │   └── csharp_cpp.md                   # XML doc comments, modern C++ / .NET idioms
│   ├── taxonomy/                           # Full Product Lifecycle Prompt Archetypes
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
│   ├── workflows/                          # Adaptive Interaction Workflows
│   │   ├── 01_detect_context_triad.md      # Language + App Type + Architecture discovery
│   │   ├── 02_classify_intent.md           # Prompt target & archetype detector
│   │   ├── 03_determine_role.md            # Senior persona & domain authority formulation
│   │   ├── 04_harvest_context.md           # Local files, styleguides, remote hubs
│   │   ├── 05_clarification_loop.md        # Targeted discovery & specificity drill-down
│   │   └── 06_synthesize_prompt.md         # CoT, embedded checklist & prompt assembly
│   ├── reasoning/                          # Chain-of-Thought Frameworks for Complex Tasks
│   │   ├── product_discovery_framework.md  # Problem definition, user needs, MVP boundaries
│   │   ├── architectural_reasoning.md      # Topologies, DDD bounded contexts, sync/async trade-offs
│   │   ├── game_architecture_reasoning.md  # Game loop, ECS systems, memory & frame budget
│   │   ├── security_threat_model.md        # OWASP attack scenarios & mitigations
│   │   ├── reliability_failure_modes.md    # Circuit breakers, fallbacks, degradation
│   │   └── safe_refactoring_steps.md       # Pre-flight check, transformation, validation
│   ├── formatters/                         # Platform-specific Prompt Formatters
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
│   │   ├── install.sh
│   │   └── config.json
│   ├── claude-code/                        # Claude Code skill & slash command setup
│   │   ├── install.sh
│   │   └── prompt-architect-cmd.md
│   ├── codex-cursor/                       # Cursor rules & Codex system presets
│   │   ├── install.sh
│   │   └── .cursorrules.template
│   └── install.sh                          # Universal interactive installer script
├── examples/                               # Real-World Transformation Catalog
│   ├── 01_product_discovery_expense_app/   # Product Discovery & Scope Prompt
│   ├── 02_design_hexagonal_microservice/   # Hexagonal/DDD Go Microservice with gRPC & Kafka
│   ├── 03_design_modular_cli_python/       # SOLID / Strategy Python CLI
│   ├── 04_code_transaction_loader_ts/      # TypeScript Transaction Loader with TSDoc & Zod
│   ├── 05_game_ecs_state_machine/          # Videogame ECS component & state machine prompt
│   ├── 06_security_authentication_audit/   # OWASP Threat Modeling CoT & Parameterized SQL
│   ├── 07_safe_refactoring_cli/            # Safe Refactoring with Zero-Regression Safeguards
│   ├── 08_atdd_acceptance_test_suite/      # ATDD Acceptance Test Suite Prompt
│   └── 09_post_construction_smoke_test/    # Manual QA & Smoke Test Procedures
└── README.md                               # Project documentation & quick start
```

---

## 3. The Context-First Triad Flow

```mermaid
flowchart TD
    User([User Raw Request]) --> Step0[0. Context-First Triad:<br/>Language + App Type + Topology]
    
    subgraph "Triad Evaluation"
        Step0 --> L[1. Language: Go / TS / Python / Rust / Java / C#]
        Step0 --> A[2. App Type: REST API / CLI / Web / Game / Mobile / Data]
        Step0 --> T[3. Topology: Monolith / Microservices / Serverless / ECS]
    end

    L & A & T --> Step1[1. Lifecycle Archetype: Discovery -> Design -> Code -> QA]
    Step1 --> Step2[2. Domain-Authoritative Role: e.g. Senior Game Engine Architect]
    Step2 --> Step3[3. Context & Rules Harvester: Local Files + Remote Hubs]
    Step3 --> Step4[4. Clarification Loop: Patterns vs Anti-Patterns tuned to Triad]
    
    subgraph "Domain & Methodology Engine"
        Step4 --> M[TDD / BDD / ATDD & Idiomatic Docstrings]
        Step4 --> S[App-Type Contracts: Exit Codes / OpenAPI / ECS Loops]
    end

    Step4 --> Step5[5. Prompt Assembly with Embedded Verification Checklist & CoT]
    Step5 --> Step6[6. Provider Syntax Adaptation: Claude XML / Codex Markdown / Gemini Hybrid]
    Step6 --> FinalPrompt([Production-Ready High-Performance Prompt])
```

---

## 4. Phased Implementation Roadmap

### Phase 1: Core Skill, Context Triad, Ecosystems & Taxonomy Engine (`src-skill/`)
- Universal `SKILL.md` for single adaptive agent execution.
- 7 application domain catalogs (`app-types/*.md` for REST API, CLI, Web Frontend, Mobile, Videogames, Data Pipelines, Embedded).
- 6 language ecosystem catalogs (`ecosystems/*.md` for Go, TypeScript/JS, Python, Java/Kotlin, Rust, C#/C++).
- Architecture & methodology pattern catalogs (including TDD, BDD, ATDD, DDD, Hexagonal, Outbox, Circuit Breaker).
- 10 archetype definitions (`taxonomy/*.md`).
- Interactive workflows (`01` through `06`).
- Reasoning frameworks (`reasoning/*.md`).

### Phase 2: Platform Adapters & Formatters (`platforms/` & `src-skill/formatters/`)
- Platform-tailored formatters: Claude Code (Semantic XML), OpenAI Codex (Structured Markdown), Gemini/Antigravity (Hybrid), Cursor (Rules).
- Installers for Antigravity/Gemini, Claude Code, and Cursor/Codex.
- Universal `install.sh` installer.

### Phase 3: Examples Catalog (`examples/`)
- Build 9 comprehensive end-to-end example folders matching production patterns and new app domains:
  1. Product Discovery & Scope (Problem space, JTBD, user workflows).
  2. Hexagonal Go Microservice Design (DDD, Ports & Adapters, gRPC sync, Kafka async).
  3. Modular CLI Design in Python (Strategy / SOLID / Embedded Checklist).
  4. TypeScript Implementation (TSDoc, strict interfaces, Zod validation, Vitest).
  5. Videogame ECS & State Machine (Game loop, component systems, frame-rate budget).
  6. Security & OWASP Audit (Threat Model CoT / Parameterized SQL).
  7. Safe CLI Refactoring (Zero regression / Metrics table).
  8. ATDD Acceptance Test Suite (Given/When/Then acceptance criteria).
  9. Post-Construction QA & Smoke Testing (Manual validation & smoke test checklist).

### Phase 4: Documentation & Verification
- Comprehensive [README.md](file:///Users/francisco/repo/prompt-architect/README.md) with quick start, installation guide, and usage examples.
- Script validation and skill testing across providers.

---

## 5. Verification Plan

### Automated / Syntax Verification
- Validate shell script syntax (`bash -n platforms/**/*.sh`).
- Validate Markdown formatting and XML tag consistency across all archetypes, templates, app-types, and ecosystem catalogs.

### Functional Verification
- Verify that the Context-First Triad accurately tailors suggestions:
  - Game dev prompts receive ECS / Game Loop / Frame budget guidance.
  - REST API prompts receive OpenAPI / Status code / Middleware guidance.
  - CLI prompts receive Argparse / Exit code / Stream piping guidance.
- Test platform adapter formatting across Claude Code, Gemini/Antigravity, and OpenAI Codex/Cursor.
