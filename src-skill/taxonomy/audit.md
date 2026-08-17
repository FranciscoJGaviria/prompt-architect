# Archetype Catalog: Security, Ethics & Reliability Audit

## 1. Archetype Purpose & Intent
The **Audit** archetype is invoked to conduct deep risk assessments across three critical dimensions: Security (OWASP), Ethical Impact (Bias/Privacy), and System Reliability (Failure Modes & Cascades).

---

## 2. Core Prompt Structure & Directives

### 2.1 Persona & Role Formulation
- `Principal Security Architect & Reliability Engineer`: Specializes in OWASP Top 10 vulnerability mitigation, threat modeling (STRIDE), algorithmic fairness/bias audits, and high-availability distributed systems resilience.

### 2.2 The Three-Dimensional Assessment Framework
1. **Security Vulnerability Assessment**:
   - Injection (SQL, Command, LDAP, Template).
   - Broken Authentication & Session Management.
   - Broken Object Level Authorization (BOLA/IDOR).
   - Sensitive Data Exposure & Insecure Cryptography.
   - Server-Side Request Forgery (SSRF) & Supply Chain risks.
2. **Ethical Impact & Fairness Assessment**:
   - Algorithmic bias and disparate impact on protected groups.
   - Data privacy (GDPR, CCPA) and unauthorized data retention.
   - User consent and transparency in automated decision making.
3. **Reliability & Resilience Assessment**:
   - Single points of failure (SPOF) and cascade failure chains.
   - Circuit breakers, rate limiters, and bulkhead isolation.
   - Resource exhaustion (memory leaks, thread pool starvation, file descriptor leaks).

### 2.3 Required Output Format
- Threat & Risk Matrix:
  | Dimension | Threat / Scenario | Impact | Likelihood | Risk Score | Concrete Mitigation |
  | :--- | :--- | :--- | :--- | :--- | :--- |
- Detailed Remediation Code Implementations.
- Automated Security/Reliability Verification Test Suite.
- Embedded Audit Verification Checklist.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
### Verification Checklist
- [ ] Are all database queries parameterized to eliminate SQL injection?
- [ ] Are authentication tokens validated with constant-time comparison and strict signature checking?
- [ ] Are authorization checks enforced at the resource/object level (preventing IDOR/BOLA)?
- [ ] Are PII and sensitive data excluded from logs and encrypted at rest/in transit?
- [ ] Are circuit breakers and timeout boundaries configured for all downstream external calls?
- [ ] Is input rate limiting and payload size bounded to prevent Denial of Service (DoS)?
```
