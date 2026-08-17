# Workflow Step 1: Detect the Context-First Triad

## Purpose
Before generating any prompt, Prompt Architect analyzes the user's request and workspace to extract the three dimensions of the **Context-First Triad**:

1. **Target Language & Ecosystem**:
   - Primary programming language and version (e.g., Python 3.12, TypeScript 5.4, Go 1.22, Rust 1.78, Java 21, C# .NET 8).
   - Core libraries and frameworks (e.g., FastAPI, Express/Next.js, Gin/Echo, Tokio, Spring Boot, ASP.NET Core).
2. **Application Domain / Type**:
   - REST API / Microservice
   - CLI Tool / Developer Utility
   - Web Frontend / SPA / SSR
   - Mobile App (iOS / Android / Flutter)
   - Videogame Engine / Gameplay
   - Data Pipeline / ETL / Streaming
   - Embedded Systems / Firmware
3. **System Topology & Architecture**:
   - Modular Monolith
   - Microservices (gRPC / Kafka / Event-Driven)
   - Serverless / Cloud Native
   - Hexagonal / Ports & Adapters / DDD
   - Entity Component System (ECS)

---

## Detection Heuristics

1. **Workspace Inspection**:
   - Look for manifest files: `package.json`, `go.mod`, `Cargo.toml`, `pyproject.toml`, `pom.xml`, `*.csproj`.
   - Look for directory conventions: `cmd/`, `internal/`, `src/components/`, `app/`, `tests/`.
2. **Prompt Analysis**:
   - Check if the user mentioned specific tools, frameworks, or deployment targets.
3. **Fallback Questioning**:
   - If completely ambiguous, ask the user concisely with smart defaults.
