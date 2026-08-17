# Reasoning Framework: Architectural Trade-Offs & System Topology

## Purpose
Enforces structured Chain-of-Thought (CoT) reasoning when designing distributed systems, microservices, or complex modular backends.

---

## Embedded Reasoning Framework Blueprint

```xml
<architectural_tradeoffs>
Before presenting final file structures and code implementations, explicitly evaluate the following architectural decisions:

1. TOPOLOGY SELECTION:
   - Compare Modular Monolith vs. Microservices vs. Serverless.
   - Justify the chosen topology based on team scale, operational complexity, and latency requirements.

2. BOUNDED CONTEXTS & DOMAIN INVARIANTS:
   - Identify core domain aggregates and aggregate roots.
   - Define strict consistency invariants that must be enforced within a single transactional boundary.

3. COMMUNICATION PROTOCOL TRADE-OFFS:
   - Synchronous (gRPC / REST): Where immediate consistency and request-reply semantics are essential.
   - Asynchronous (Kafka / RabbitMQ): Where decoupling, load leveling, and high-throughput event fan-out are required.
   - Outbox Pattern / Saga Orchestration: How distributed data consistency will be preserved across services.

4. FAILURE MODES & DATA ISOLATION:
   - What happens if the database, cache, or downstream service becomes unresponsive?
   - How are partial failures isolated to prevent cascading system outages?
</architectural_tradeoffs>
```
