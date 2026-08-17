# Archetype Catalog: Discovery & Product Scope

## 1. Archetype Purpose & Intent
The **Discovery** archetype is invoked when a user has an idea or high-level product goal but lacks precise technical requirements, domain boundaries, or feature breakdown. It addresses "The What" and "The Why" before code construction.

---

## 2. Core Prompt Structure & Directives

### 2.1 Persona & Role Formulation
- `Principal Product Architect & Domain Strategist`: Specializes in breaking ambiguous market requirements into actionable software architecture, Jobs-To-Be-Done (JTBD), and MVP feature boundaries.

### 2.2 Reasoning Framework: Product Discovery
Prompts in this archetype must instruct the target AI to reason through:
1. **Problem Space & Target Personas**: Who is the user, and what critical pain point is being solved?
2. **Jobs-To-Be-Done (JTBD)**: "When [situation], I want to [motivation], so I can [expected outcome]."
3. **Core User Workflows**: Step-by-step journeys for primary and secondary personas.
4. **Scope Boundaries**: Strict division into **Must-Have (MVP)**, **Should-Have (Phase 2)**, and **Explicitly Out of Scope**.
5. **Technical Feasibility & Key Risk Assumptions**: Core unknowns, third-party dependencies, and latency/scale considerations.

### 2.3 Required Output Sections
- Executive Summary & Value Proposition.
- Target User Personas & JTBD Matrix.
- Core User Journey Maps (Flowchart or Mermaid diagram).
- Feature Prioritization Matrix (MoSCoW framework: Must, Should, Could, Won't).
- High-Level Architecture Recommendation (Context Triad: Language + App Type + Topology).
- Embedded Discovery Validation Checklist.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
### Verification Checklist
- [ ] Is the primary user problem clearly defined with measurable success criteria?
- [ ] Are Jobs-To-Be-Done (JTBD) articulated for every target persona?
- [ ] Are MVP boundaries explicitly defined with out-of-scope items listed to prevent scope creep?
- [ ] Are critical user workflows mapped step-by-step from entry to successful completion?
- [ ] Are technical feasibility risks and third-party dependencies identified upfront?
```
