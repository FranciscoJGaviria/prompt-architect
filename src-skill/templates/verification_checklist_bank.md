# Verification Checklist Bank

A curated repository of domain-specific, methodology-specific, and language-specific checklist items ready to be embedded into generated AI directives.

---

## 1. Domain-Specific Checklists

### REST APIs & Microservices
```markdown
- [ ] Are HTTP status codes strictly semantic (201 Created, 204 No Content, 400 Bad Request, 401/403 Auth, 404 Not Found, 409 Conflict, 422 Validation, 500 Error)?
- [ ] Is input validation applied at the request boundary before executing domain logic?
- [ ] Are collection endpoints protected with cursor-based pagination and max limit enforcement?
- [ ] Are database mutations encapsulated within atomic transactional boundaries?
- [ ] Are internal error traces sanitized and obscured from client-facing responses?
- [ ] Are readiness (`/readyz`) and liveness (`/healthz`) endpoints provided?
```

### CLI Tools & Utilities
```markdown
- [ ] Are output results sent to `stdout` and logs/errors/progress sent to `stderr`?
- [ ] Does the CLI return deterministic non-zero exit codes upon failure (e.g., 2 for usage errors, 1 for runtime errors)?
- [ ] Is TTY detection implemented to suppress animations, prompts, and ANSI formatting when output is redirected/piped?
- [ ] Does the CLI respect the `NO_COLOR` environment variable and `--no-color` flag?
- [ ] Is `SIGINT` (Ctrl+C) captured to clean up resources and restore terminal state?
```

### Web Frontend (SPA / SSR)
```markdown
- [ ] Are all interactive elements keyboard accessible (Tab navigation, Enter/Space activation, Esc to dismiss)?
- [ ] Are semantic HTML elements used preferentially over generic `<div>` containers?
- [ ] Are loading, error, and empty states explicitly designed for all asynchronous data queries?
- [ ] Are images and media assigned explicit dimensions (`width`, `height`, `aspect-ratio`) to prevent layout shifts (CLS)?
- [ ] Are color contrasts compliant with WCAG 2.1 AA standards (minimum 4.5:1 for standard text)?
```

### Videogame Engines & Gameplay Systems
```markdown
- [ ] Are gameplay updates scaled by `delta_time` and physics updates confined to deterministic `FixedUpdate(fixed_dt)`?
- [ ] Is an Entity Component System (ECS) or flat composition model used instead of deep OOP inheritance?
- [ ] Are high-frequency entities (bullets, particles, audio instances) managed with pre-allocated object pools?
- [ ] Are heap allocations eliminated from the per-frame hot path (`Update`/`FixedUpdate`) to prevent GC spikes?
- [ ] Are collision queries optimized using spatial partitioning (Grid, Quadtree, BVH) rather than naive $O(N^2)$ checks?
```

### Data Pipelines & Streaming
```markdown
- [ ] Is the pipeline strictly idempotent and safe for repeated historical re-runs?
- [ ] Are date/time filters parameterized rather than coupled to `now()` or system clock?
- [ ] Are malformed records routed to a Dead Letter Queue (DLQ) with error metadata instead of being silently dropped?
- [ ] Are transformations vectorized/batched to eliminate $N+1$ single-record queries?
```

### Embedded Systems & Firmware
```markdown
- [ ] Is dynamic heap allocation (`malloc`/`new`) completely avoided in runtime execution loops?
- [ ] Are Interrupt Service Routines (ISRs) minimal, non-blocking, and delegating work to RTOS worker tasks?
- [ ] Are shared variables between ISRs and main thread marked `volatile` or protected by atomic primitives?
- [ ] Is the hardware watchdog timer (WDT) refreshed only upon verified health of all critical system tasks?
```

---

## 2. Methodology & Guardrail Checklists

### Context Gap & Regression Prevention
```markdown
- [ ] Is ALL existing functionality preserved with zero lost features or deleted edge cases?
- [ ] Are existing public function signatures and return types backward compatible?
- [ ] Are existing error handling and logging conventions preserved?
```

### Phantom Dependency Prevention
```markdown
- [ ] Are zero uninstalled, hypothetical, or phantom third-party packages imported?
- [ ] Are all imports resolvable from the project manifest file?
```

### TDD / BDD / ATDD Testing Checklists
```markdown
- [ ] Are tests organized into clear Given/When/Then or Arrange/Act/Assert structures?
- [ ] Does the test suite cover nominal happy paths, boundary edge cases, and explicit failure modes?
- [ ] Are mocks confined strictly to external I/O boundaries?
- [ ] Are tests fully deterministic and isolated without shared state?
```

### Security & OWASP Checklist
```markdown
- [ ] Are all database queries parameterized to prevent SQL injection?
- [ ] Are authorization checks enforced at the resource/object level (preventing IDOR/BOLA)?
- [ ] Are secrets, API keys, and PII excluded from logs and source code?
```
