# Workflow Step 2: Classify Intent into Lifecycle Archetypes

## Purpose
Maps the user's objective to one of the 10 product lifecycle archetypes:

| Archetype | Primary Trigger Words & Intents | Target Catalog File |
| :--- | :--- | :--- |
| **Discovery** | "explore idea", "scope project", "define MVP", "user stories", "JTBD" | `taxonomy/discovery.md` |
| **Design** | "architect", "plan system", "design microservice", "data model", "hexagonal" | `taxonomy/design.md` |
| **Code** | "implement", "write function", "create class", "build endpoint", "add logic" | `taxonomy/code.md` |
| **Review** | "code review", "check quality", "audit anti-patterns", "simplify complexity" | `taxonomy/review.md` |
| **Audit** | "security audit", "OWASP check", "bias assessment", "reliability risk", "SPOF" | `taxonomy/audit.md` |
| **Refactor** | "refactor safely", "modernize code", "eliminate tech debt", "zero regression" | `taxonomy/refactor.md` |
| **Test** | "write tests", "TDD suite", "BDD specs", "ATDD acceptance criteria", "mocks" | `taxonomy/test.md` |
| **Quality** | "manual QA", "smoke test", "post-construction checklist", "sanity check" | `taxonomy/quality.md` |
| **Docs** | "write README", "generate ARCHITECTURE.md", "document API", "docstrings" | `taxonomy/docs.md` |
| **General** | "help me debug", "script this utility", "cross-cutting support" | `taxonomy/general.md` |

---

## Action Directive
Select the archetype catalog file to load specific role descriptions, prompt structures, and pre-packaged checklist items.
