# Reasoning Framework: Product Discovery & Problem Definition

## Purpose
Enforces structured Chain-of-Thought (CoT) reasoning for exploring new products, defining problem spaces, and establishing MVP scope boundaries before technical design.

---

## Embedded Reasoning Framework Blueprint

```xml
<reasoning_framework>
Before proposing features or technical architectures, reason step-by-step through the following discovery dimensions:

1. PROBLEM DEFINITION & PAIN POINTS:
   - What specific, measurable friction or operational failure does the target user face?
   - What is the current manual or broken workaround?
   - What is the cost of doing nothing?

2. USER PERSONAS & JOBS-TO-BE-DONE (JTBD):
   - Primary Persona: Goal, technical proficiency, and daily workflow.
   - Secondary Stakeholders: Admins, auditors, or downstream consumers.
   - Core JTBD Statement: "When [triggering event], I want to [action], so I can [valuable outcome]."

3. SCOPE BOUNDARIES (MoSCoW):
   - Must Have (MVP): Minimum viable functionality required for end-to-end user success.
   - Should Have (Phase 2): Important features that can wait for post-launch validation.
   - Won't Have (Out of Scope): Features explicitly deferred to prevent scope creep.

4. KEY RISKS & FEASIBILITY CONSTRAINTS:
   - Technical unknowns and third-party API dependencies.
   - Latency, scalability, or compliance constraints (e.g., GDPR, HIPAA, PCI-DSS).
</reasoning_framework>
```
