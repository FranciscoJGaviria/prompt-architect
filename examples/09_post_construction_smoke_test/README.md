# Example 09: Post-Construction Smoke Testing & Manual QA (Payment Webhook)

## 1. Raw User Request (Input)
> "Create a smoke test and post-construction verification checklist for our new payment webhook integration before we deploy to production."

---

## 2. Prompt Architect Transformation Analysis

- **Context-First Triad**:
  - **Language & Runtime**: Node.js / Go / Python (REST & Webhook Receiver)
  - **Application Domain**: Payment Gateway Webhook Receiver (Stripe / Adyen)
  - **System Topology**: Asynchronous Webhook Processor with Idempotency Store
- **Lifecycle Archetype**: `Quality` (`taxonomy/quality.md`, `app-types/rest_api.md`)
- **Domain-Authoritative Persona**: `Lead QA Engineer & Release Quality Architect`
- **Target Platform**: Claude Code / Gemini Hybrid XML

---

## 3. Generated Production-Ready Directive

```xml
<role>
You are a Lead QA Engineer and Release Quality Architect specializing in payment gateway integration, idempotent webhook processing, and production readiness smoke testing.
</role>

<context>
- System Under Test: `PaymentWebhookReceiver` (Stripe `charge.succeeded`, `payment_intent.payment_failed`, `customer.subscription.deleted`)
- Target Environment: Staging & Pre-Production Sandbox
- Key Components: HTTP Webhook Endpoint, HMAC Signature Verifier, Idempotency Redis Store, Database Ledger
</context>

<task>
Develop a comprehensive Post-Construction Smoke Test & QA Verification Plan to validate the Payment Webhook Receiver prior to production deployment.
</task>

<requirements>
1. Define Pre-Flight Environment Prerequisites:
   - Webhook signing secrets, sandbox Stripe CLI listener, seed customer records in staging DB.
2. Provide a Critical Path Smoke Test Matrix:
   | Step # | Action / Event | Test Payload / Headers | Expected Status Code | Expected Side Effects | Actual Result |
   | :--- | :--- | :--- | :--- | :--- | :--- |
   | 1 | Valid `charge.succeeded` | Valid Stripe signature | 200 OK | Order status updated to PAID, invoice receipt emailed | |
   | 2 | Replay of Step 1 event | Duplicate `evt_123` | 200 OK | Idempotency acknowledged; zero duplicate balance credits | |
   | 3 | Invalid HMAC signature | Altered signature header | 400 Bad Request | Event rejected; security log emitted | |
   | 4 | Payment failed event | `payment_intent.failed` | 200 OK | User subscription flagged; retry notification queued | |
3. Define Failure Injection & Resilience Scenarios:
   - Database outage during webhook receipt (Verify 500 error returned so Stripe retries later, without data corruption).
   - Clock drift in signature timestamp ($> 300$ seconds).
4. Establish Production Release Go / No-Go Criteria.
</requirements>

<constraints>
- Include exact `curl` / `stripe trigger` CLI commands for every test step.
- Ensure all test verification steps are deterministic and verifiable by human QA testers.
</constraints>

<verification_checklist>
- [ ] Are all standard webhook event types (`charge.succeeded`, `failed`, `canceled`) covered in the smoke test matrix?
- [ ] Is duplicate event replay explicitly tested to verify idempotency?
- [ ] Are invalid HMAC signature attempts tested to verify cryptographic security?
- [ ] Are simulated database failure retries documented?
- [ ] Are unambiguous Go/No-Go criteria provided for the release manager?
</verification_checklist>
```
