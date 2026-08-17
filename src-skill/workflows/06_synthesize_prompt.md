# Workflow Step 6: Synthesize & Format Prompt

## Purpose
Assemble the harvested role, context, task requirements, constraints, reasoning frameworks, and embedded self-verification checklist into a cohesive, high-performance prompt formatted for the target AI platform.

---

## Assembly Pipeline

```
[Raw User Request]
        │
        ▼
[1. Context Triad: Ecosystem + App Type + Topology]
        │
        ▼
[2. Intent Archetype (e.g. Design, Code, Audit, Test)]
        │
        ▼
[3. Authoritative Role Formulation]
        │
        ▼
[4. Context & Guardrails Harvester (Preservation / Dependencies / Docstrings)]
        │
        ▼
[5. Inject CoT Reasoning Framework (if complex)]
        │
        ▼
[6. Inject Domain & Methodology Verification Checklist]
        │
        ▼
[7. Target Platform Formatter: Claude XML / Gemini Hybrid / Codex Markdown / Cursor Rules]
        │
        ▼
[Production-Ready AI Directive]
```

---

## Synthesis Directives

1. **Embed Verification Checklist Inside the Prompt**:
   - The checklist MUST be located directly inside the generated prompt body so the consuming AI performs self-validation before finalizing its answer.
2. **Inject Reasoning Frameworks for Complex Tasks**:
   - For multi-module architecture, security threat audits, game ECS loops, or complex refactorings, inject the relevant reasoning framework from `reasoning/`.
3. **Format for Target Provider**:
   - **Claude Code**: Semantic XML tags (`<role>`, `<context>`, `<task>`, `<requirements>`, `<constraints>`, `<verification_checklist>`).
   - **Gemini / Antigravity**: Hybrid XML/Markdown with markdown headers and XML payload containers.
   - **OpenAI Codex / ChatGPT**: Clean Markdown with structured headers and code contracts.
   - **Cursor / Copilot**: Concatenated system instructions and user task specifications.
4. **Output Presentation**:
   - Present the finalized prompt in a dedicated code block for easy copy-pasting or direct execution.
   - Provide a concise 2-3 sentence overview of the design patterns and safeguards embedded in the prompt.
