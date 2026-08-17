# Reasoning Framework: Reliability, Resilience & Failure Modes

## Purpose
Enforces structured Chain-of-Thought (CoT) reasoning for high-availability distributed systems, error recovery, and graceful degradation.

---

## Embedded Reasoning Framework Blueprint

```xml
<reliability_assessment>
Before finalizing system contracts and integration logic, evaluate the following failure scenarios:

1. DOWNSTREAM DEPENDENCY OUTAGE:
   - What occurs when external APIs (payment gateways, notification services) return 5xx errors or time out?
   - Is a Circuit Breaker configured with Closed/Open/Half-Open state transitions?
   - What fallback behavior is returned to the user (cached data, queued job, degraded response)?

2. TRANSIENT NETWORK INSTABILITY:
   - Are retries bounded (e.g., max 3 attempts) and configured with exponential backoff and randomized jitter?
   - Are retry attempts idempotent to prevent duplicate mutations?

3. RESOURCE EXHAUSTION & BULKHEAD ISOLATION:
   - Are database connection pools, HTTP client pools, and worker threads strictly isolated per critical dependency?
   - Can a slow non-critical analytics service consume all worker threads and crash the payment API?

4. CASCADING FAILURE CHAINS:
   - What is the blast radius of a single service failure?
   - How are deadlines / timeouts propagated across multi-hop distributed calls?
</reliability_assessment>
```
