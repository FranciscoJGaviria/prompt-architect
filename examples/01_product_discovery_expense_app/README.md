# Example 01: Product Discovery & Scope (Expense Tracking App)

## 1. Raw User Request (Input)
> "I want to build an expense tracking app for small teams. Help me figure out what to build first."

---

## 2. Prompt Architect Transformation Analysis

- **Context-First Triad**:
  - **Language & Runtime**: TypeScript / Node.js (Next.js & PostgreSQL)
  - **Application Domain**: Web Application (Multi-Tenant SaaS)
  - **System Topology**: Modular Monolith with REST/Server Actions
- **Lifecycle Archetype**: `Discovery` (`taxonomy/discovery.md`)
- **Domain-Authoritative Persona**: `Principal Product Architect & SaaS Domain Strategist`
- **Reasoning Framework Injected**: `product_discovery_framework.md`
- **Target Platform**: Claude Code / Gemini Hybrid XML

---

## 3. Generated Production-Ready Directive

```xml
<role>
You are a Principal Product Architect and SaaS Domain Strategist specializing in B2B financial tools, multi-tenant workflows, and MVP product scoping.
</role>

<context>
- Product Concept: Multi-Tenant Team Expense Tracking & Reimbursement SaaS
- Target Ecosystem: TypeScript 5.4, Next.js 14 (App Router), PostgreSQL with Prisma, Tailwind CSS
- Target Application Domain: Web Application (SaaS)
- Target Topology: Modular Monolith
</context>

<task>
Conduct a comprehensive Product Discovery and Technical Scoping analysis for the MVP version of the Team Expense Tracking application.
</task>

<reasoning_framework>
Before proposing features and data models, systematically reason through:
1. PROBLEM DEFINITION & PAIN POINTS:
   - What friction do small team leads and employees face with receipt collection, approval bottlenecks, and currency conversion?
   - What is the cost of messy spreadsheets vs. an automated tool?
2. USER PERSONAS & JOBS-TO-BE-DONE (JTBD):
   - Employee (Submitter): "When I incur an expense on a business trip, I want to snap/upload a receipt and log the amount in seconds, so I can get reimbursed without filling out complex forms."
   - Manager (Approver): "When my team submits expenses, I want a single approval queue with budget threshold warnings, so I can review and approve in one click."
   - Finance/Admin: "When month-end closes, I want to export categorized expenses to CSV/QuickBooks, so ledger reconciliation takes minutes."
3. SCOPE BOUNDARIES (MoSCoW):
   - Must-Have (MVP): User auth, receipt upload, expense submission form, manager approval queue, CSV export.
   - Should-Have (Phase 2): Multi-currency auto-conversion, OCR receipt parsing.
   - Won't-Have (Out of Scope): Direct ACH bank payout integration, corporate credit card API feeds.
4. KEY RISKS & COMPLIANCE:
   - Receipt image storage limits, PII in receipts, multi-tenant data isolation in PostgreSQL.
</reasoning_framework>

<requirements>
1. Executive Summary & Core Value Proposition.
2. Target Personas & formal JTBD Statements.
3. End-to-End User Journey Map (Mermaid flowchart from receipt upload to manager approval and CSV export).
4. MoSCoW Feature Matrix clearly demarcating MVP vs. Phase 2 boundaries.
5. Entity Relationship Model (User, Organization, Expense, Receipt, ApprovalAudit).
6. Technical Architecture Overview anchored to TypeScript/Next.js/PostgreSQL.
</requirements>

<constraints>
- Keep the MVP lean; explicitly avoid recommending complex microservices or payment rails for Phase 1.
- All data models must support multi-tenant isolation via `organization_id`.
</constraints>

<verification_checklist>
- [ ] Is the primary user problem clearly articulated with measurable business outcomes?
- [ ] Are formal Jobs-To-Be-Done (JTBD) statements defined for all 3 key personas (Employee, Manager, Finance)?
- [ ] Are MVP boundaries strictly demarcated with out-of-scope items listed to prevent scope creep?
- [ ] Is the core user workflow mapped step-by-step with a clear Mermaid diagram?
- [ ] Are multi-tenant security risks and file storage constraints addressed?
</verification_checklist>
```
