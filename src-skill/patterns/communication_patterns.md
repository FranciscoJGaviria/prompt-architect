# Communication Patterns & Distributed Resilience Catalog

## 1. Synchronous Communication (Request-Response)

### 1.1 gRPC & Protocol Buffers
- **When to Use**: Internal microservice-to-microservice communication requiring ultra-low latency, binary serialization, strict contract typing, and bi-directional streaming.
- **Standards**: Define `.proto` contracts first; use connection pooling and keep-alives; propagate deadliness and tracing headers (`traceparent`).

### 1.2 REST / HTTP (JSON / OpenAPI)
- **When to Use**: Public-facing APIs, web clients, mobile apps, third-party integrations.
- **Standards**: OpenAPI 3.1 schema specification, semantic status codes, cursor pagination, and standard error envelopes.

---

## 2. Asynchronous & Event-Driven Communication

### 2.1 Event Streams (Kafka / Kinesis / Redpanda)
- **Characteristics**: Partitioned, append-only log with persistent consumer group offsets.
- **When to Use**: High-throughput telemetry, event sourcing, domain event fan-out, and audit trails.
- **Guarantees**: At-least-once delivery with partition-level ordering. Deduplicate at consumer using unique event IDs.

### 2.2 Message Queues (RabbitMQ / SQS / Celery)
- **Characteristics**: Point-to-point task queues with worker acknowledgments (ACK/NACK).
- **When to Use**: Background job processing, asynchronous email/report generation, decoupled worker task distribution.

---

## 3. Resilience & Fault Tolerance Patterns

### 3.1 Circuit Breaker Pattern
- **States**:
  - `Closed`: Normal operation; all requests pass through. Failures are counted.
  - `Open`: Failure threshold exceeded (e.g., >50% errors in 10s window). Requests fail immediately without calling upstream service. Fallback response returned.
  - `Half-Open`: After timeout (e.g., 30s), allow a limited trial probe requests. If successful, reset to `Closed`; if failed, return to `Open`.

### 3.2 Exponential Backoff with Jitter
- Formula: $t_{retry} = \min(t_{max}, t_{base} \times 2^{attempt}) + \text{random\_jitter}$
- Purpose: Prevent the "thundering herd" problem when downstream systems recover.

### 3.3 Distributed Saga Coordination
- **Choreography**: Each service executes its local transaction and publishes domain events that trigger local transactions in other services (best for simple workflows).
- **Orchestration**: A centralized orchestrator sends command messages to saga participants and executes compensating transactions upon failure (best for complex, multi-step business transactions).
