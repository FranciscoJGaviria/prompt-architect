# Archetype Catalog: Quality Assurance & Post-Construction Verification

## 1. Archetype Purpose & Intent
The **Quality** archetype is invoked for post-construction verification, manual QA procedures, release smoke tests, exploratory testing charters, and regression validation before production deployment.

---

## 2. Core QA Procedures & Directives

### 2.1 Smoke & Sanity Testing
- **Smoke Tests**: Minimal set of critical end-to-end checks to determine if a build is stable enough for deeper testing.
- **Sanity Tests**: Focused verification following minor bug fixes or configuration changes to ensure specific defect resolution without side effects.

### 2.2 Post-Construction Verification Matrix
Every quality prompt should generate a structured testing matrix:
| Step # | Action / Trigger | Test Data | Expected Outcome | Actual Result | Status (Pass/Fail) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | POST /auth/login | Valid user/pass | 200 OK + JWT cookie | | |
| 2 | GET /api/v1/orders | Auth Bearer token | List of active orders | | |
| 3 | Disconnect DB network | In-flight request | 503 Service Unavailable | | |

### 2.3 Exploratory Testing & Edge Scenarios
- **Stress & Chaos**: Rapid repeated button clicks, simultaneous login from multiple devices, interrupted network during payment submission.
- **Data Integrity**: Special characters in names (UTF-8, emojis, SQL quotes), maximum length payloads, expired credentials.
- **Cross-Platform / Browser Verification**: Responsiveness across viewport sizes and OS themes (Dark/Light).

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
### Verification Checklist
- [ ] Are critical path smoke tests defined with exact step-by-step reproduction instructions?
- [ ] Are expected outcomes explicit, deterministic, and verifiable by human QA testers?
- [ ] Are edge cases, negative flows, and system degradation scenarios included in the test matrix?
- [ ] Are environment prerequisites and test data fixtures documented clearly?
- [ ] Are clear pass/fail criteria and escalation paths established for blocking defects?
```
