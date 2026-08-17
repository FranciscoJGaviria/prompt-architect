# Application Domain Catalog: REST APIs & Microservices

## 1. Domain Overview
RESTful services, HTTP APIs, and Microservice boundaries require strict adherence to HTTP semantics, contract-first design, secure authentication, transactional integrity, and resilient communication.

---

## 2. Core Architectural & Domain Standards

### 2.1 HTTP Semantics & Status Codes
- **200 OK**: Successful retrieval or synchronous update with response body.
- **201 Created**: Resource created; MUST include `Location` header or resource payload with canonical ID/URI.
- **202 Accepted**: Asynchronous job or event queued for processing.
- **204 No Content**: Successful action returning no body (e.g., DELETE, certain updates).
- **400 Bad Request**: Malformed payload, invalid syntax, or unparsable JSON.
- **401 Unauthorized**: Missing, expired, or invalid authentication credentials.
- **403 Forbidden**: Authenticated caller lacks permissions/role (RBAC/ABAC) for this specific resource.
- **404 Not Found**: Resource does not exist (or concealed for security).
- **409 Conflict**: State conflict (e.g., duplicate unique key, version mismatch / optimistic lock violation).
- **422 Unprocessable Entity**: Syntactically valid JSON failing domain business validation rules.
- **429 Too Many Requests**: Rate limit exceeded; include `Retry-After` header.
- **500 Internal Server Error**: Unhandled server error (MUST sanitize internal stack traces in production).
- **502/503/504**: Gateway / Upstream dependency failures with circuit breaking.

### 2.2 API Contract & Schema Standards
- **OpenAPI 3.1 / Swagger**: Contract-first design with explicit schema definitions, examples, and request/response types.
- **Idempotency**: All `PUT`, `DELETE`, and idempotent `POST` endpoints must support `Idempotency-Key` headers for safe retries.
- **Pagination**: Use cursor-based pagination (`cursor`, `limit`, `has_more`, `next_cursor`) for dynamic collections; limit max page size (default 20, max 100).
- **Filtering & Sorting**: Standardized query parameters (`?filter[status]=active&sort=-created_at&page[limit]=20`).
- **Resource Naming**: Plural nouns for resource collections (`/api/v1/orders`, `/api/v1/orders/{id}/items`).

### 2.3 Security & Authentication
- **Authentication**: JWT with asymmetric signing (RS256/EdDSA) or OAuth2 Bearer tokens with short expiry (15 min) and rotating refresh tokens.
- **Input Validation**: Strict schema validation at the HTTP boundary before domain logic execution.
- **Data Protection**: Zero raw PII in application logs; sanitize authorization headers and passwords.
- **CORS & Headers**: Strict CORS origin whitelisting, Security headers (`Content-Security-Policy`, `X-Content-Type-Options: nosniff`, `Strict-Transport-Security`).
- **Rate Limiting**: IP-based and token/tenant-based token bucket or leaky bucket rate limiting.

### 2.4 Reliability & Database Transactions
- **Transactional Boundaries**: Atomic unit-of-work across database mutations; isolate domain logic from transport layer.
- **Connection Pooling**: Explicit database connection pooling, timeouts, and keep-alive configuration.
- **Graceful Shutdown**: Intercept `SIGTERM`/`SIGINT`, stop accepting new requests, finish ongoing in-flight requests with a 15-30s drain timeout.
- **Health Checks**: `/healthz` (liveness) vs `/readyz` (readiness checking DB, cache, message broker connections).

---

## 3. Idiomatic Anti-Patterns to Prohibit in Prompts

- ❌ Returning `200 OK` with `{ "error": "Something went wrong" }`.
- ❌ Leaking SQL or internal stack traces in HTTP error responses.
- ❌ Unbounded collection queries (`SELECT * FROM items` without pagination/limits).
- ❌ In-memory state stored in HTTP handlers across horizontally scaled instances.
- ❌ Mixing HTTP transport structs (`http.Request`, Express `req/res`, FastAPI `Request`) directly into domain service layers.

---

## 4. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Are HTTP status codes strictly semantic (201 for created, 204 for no content, 422 for domain validation, 404 for not found)?
- [ ] Is input validation applied at the boundary before executing business logic?
- [ ] Are collection endpoints protected with cursor-based pagination and max limit enforcement?
- [ ] Are database mutations encapsulated within atomic transactional boundaries?
- [ ] Are internal error traces sanitized and obscured from client-facing responses?
- [ ] Is structured logging implemented with correlation/request ID propagation across async boundaries?
- [ ] Are readiness (`/readyz`) and liveness (`/healthz`) endpoints provided for orchestrators?
```
