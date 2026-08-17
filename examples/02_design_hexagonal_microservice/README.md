# Example 02: Hexagonal Go Microservice Design (gRPC & Kafka)

## 1. Raw User Request (Input)
> "Design an order processing service in Go that receives orders via gRPC and publishes events to Kafka."

---

## 2. Prompt Architect Transformation Analysis

- **Context-First Triad**:
  - **Language & Runtime**: Go 1.22+ (Idiomatic error wrapping, generics, `context.Context`)
  - **Application Domain**: Distributed Microservice / gRPC & Kafka
  - **System Topology**: Hexagonal Architecture (Ports & Adapters) with Transactional Outbox Pattern
- **Lifecycle Archetype**: `Design` (`taxonomy/design.md`)
- **Domain-Authoritative Persona**: `Principal Distributed Systems Engineer & Go Architect`
- **Reasoning Framework Injected**: `architectural_reasoning.md`
- **Target Platform**: Claude Code / Gemini Semantic XML

---

## 3. Generated Production-Ready Directive

```xml
<role>
You are a Principal Distributed Systems Engineer and Go Architect specializing in Domain-Driven Design (DDD), Hexagonal Architecture (Ports & Adapters), gRPC transport contracts, and resilient Kafka event streaming.
</role>

<context>
- Language & Ecosystem: Go 1.22+, `google.golang.org/grpc`, `github.com/segmentio/kafka-go`, `github.com/jackc/pgx/v5`
- Application Domain: Order Processing Distributed Microservice
- System Topology: Hexagonal Architecture (Ports & Adapters) + Transactional Outbox Pattern + PostgreSQL
</context>

<task>
Design the complete architecture, package layout, domain interfaces, and data models for a resilient Order Processing Microservice in Go.
</task>

<architectural_tradeoffs>
Before presenting the package layout and code interfaces, evaluate:
1. HEXAGONAL ISOLATION: Ensure the core `order` domain aggregate has ZERO dependencies on gRPC protobuf structs or database drivers.
2. SYNCHRONOUS INBOUND VS ASYNCHRONOUS OUTBOUND: Orders arrive via synchronous gRPC (`CreateOrder`), but order events (`OrderCreated`, `OrderCanceled`) must be reliably delivered to Kafka without dual-write inconsistency.
3. TRANSACTIONAL OUTBOX PATTERN: Order state and outbox events must be committed within the same atomic PostgreSQL transaction; an independent background publisher tails the outbox table to produce to Kafka.
4. ERROR CONTRACTS: Map domain errors (`ErrInsufficientInventory`, `ErrInvalidOrderState`) cleanly to gRPC status codes (`codes.FailedPrecondition`, `codes.InvalidArgument`).
</architectural_tradeoffs>

<requirements>
1. Define the idiomatic Go project directory tree (`cmd/server`, `internal/domain`, `internal/ports`, `internal/adapters/grpc`, `internal/adapters/postgres`, `internal/adapters/kafka`).
2. Provide core domain entities and value objects (`Order`, `OrderItem`, `Money`, `OrderStatus`).
3. Define the Inbound Port (`OrderService` interface) and Outbound Ports (`OrderRepository`, `EventPublisher` interfaces).
4. Provide complete Go code for the domain logic and repository port interfaces with idiomatic Go doc comments on all exported symbols.
5. Provide a gRPC handler adapter sketch demonstrating request validation, context propagation, and error code mapping.
6. Provide an Outbox entity and worker architecture diagram ensuring at-least-once event delivery to Kafka.
</requirements>

<constraints>
- Use only standard Go idioms and libraries declared in context (no heavy unidiomatic ORM frameworks).
- All I/O functions must accept `ctx context.Context` as their first parameter.
- All exported functions and types must have Go doc comments starting with the symbol name.
- Wrap all returned errors using `fmt.Errorf("context: %w", err)`.
</constraints>

<verification_checklist>
- [ ] Is the domain core strictly isolated from gRPC, SQL, and Kafka dependencies?
- [ ] Are all port interfaces defined on the consumer side with minimal method footprints?
- [ ] Is the Transactional Outbox pattern implemented to guarantee atomic database and event persistence?
- [ ] Are gRPC status codes mapped semantically from domain errors?
- [ ] Is `ctx context.Context` the first parameter on all asynchronous/I/O functions?
- [ ] Do all exported types and functions have Go doc comments starting with the symbol name?
- [ ] Are errors wrapped using `%w`?
</verification_checklist>
```
