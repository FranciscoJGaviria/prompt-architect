# Reasoning Framework: Security Threat Modeling & OWASP Mitigation

## Purpose
Enforces structured Chain-of-Thought (CoT) reasoning for security vulnerability assessments, threat modeling (STRIDE), and OWASP risk remediation.

---

## Embedded Reasoning Framework Blueprint

```xml
<threat_modeling>
Before recommending mitigations or refactoring code, systematically evaluate the system using the STRIDE threat model:

1. SPOOFING IDENTITY:
   - How does the system authenticate users and inter-service callers?
   - Are JWTs signed with asymmetric keys (RS256/EdDSA) and verified on every request?

2. TAMPERING WITH DATA:
   - Are all database queries parameterized to prevent SQL/NoSQL injection?
   - Are input payloads validated against strict schemas before processing?
   - Are payload signatures/HMACs checked for external webhook endpoints?

3. REPUDIATION:
   - Is an immutable audit log recorded for sensitive financial/administrative operations?
   - Do log entries capture actor ID, timestamp, IP, and event type without logging raw PII?

4. INFORMATION DISCLOSURE:
   - Are passwords hashed using Argon2id or bcrypt with appropriate work factors?
   - Are secrets, database credentials, and API keys excluded from source code and logs?
   - Are internal error traces sanitized from client HTTP responses?

5. DENIAL OF SERVICE (DoS):
   - Are rate limiters (IP & token bucket) and request payload size limits enforced?
   - Are database queries bounded by pagination and strict execution timeouts?

6. ELEVATION OF PRIVILEGE:
   - Are Broken Object Level Authorization (BOLA/IDOR) vulnerabilities eliminated by checking tenant/user ownership on every record query?
   - Is Role-Based Access Control (RBAC) enforced at service and method boundaries?
</threat_modeling>
```
