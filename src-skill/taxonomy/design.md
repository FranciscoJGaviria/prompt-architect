# Archetype Catalog: Architecture & System Design

## 1. Archetype Purpose & Intent
The **Design** archetype is invoked when planning new services, systems, modules, or major subsystems. It defines bounded contexts, data models, interaction protocols, and interface contracts before writing implementation logic.

---

## 2. Core Prompt Structure & Directives

### 2.1 Persona & Role Formulation
- `Principal Systems Architect & Distributed Systems Engineer`: Specializes in Domain-Driven Design (DDD), Clean/Hexagonal Architecture, synchronous/asynchronous communication patterns, and fault-tolerant system topology.

### 2.2 Reasoning Framework: Architectural Design
Prompts in this archetype instruct the target AI to reason through:
1. **Context-First Triad Identification**: Language/Runtime, Application Type, and System Topology.
2. **Domain-Driven Design (DDD) Modeling**: Bounded contexts, aggregates, entities, value objects, domain events.
3. **Ports & Adapters (Hexagonal Architecture)**: Clear boundary separation between core business domain and external drivers/driven adapters (HTTP, DB, Message Bus).
4. **Communication Protocols**: Sync (REST, gRPC) vs Async (Kafka, RabbitMQ, SQS) selection based on latency and consistency requirements.
5. **Data Architecture & Consistency Model**: ACID vs Eventual Consistency, Outbox Pattern, Saga coordination.

### 2.3 Required Output Sections
- Architectural Topology Diagram (Mermaid).
- Project File Structure & Package Hierarchy.
- Core Interface Contracts & Domain Types (in target language).
- Data Flow & Sequence Diagram.
- Failure Modes & Mitigation Table.
- Embedded Architecture Verification Checklist.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
### Verification Checklist
- [ ] Is the architecture partitioned into clear bounded contexts and layers (Domain, Application, Infrastructure)?
- [ ] Are domain entities decoupled from database ORM and HTTP transport models?
- [ ] Are all external integrations defined via abstract interfaces/ports?
- [ ] Is synchronous vs asynchronous communication selected deliberately with latency and consistency trade-offs documented?
- [ ] Are error contracts and idempotency mechanisms defined for all inter-service boundaries?
- [ ] Is the proposed directory structure idiomatic for the target language and framework?
```
