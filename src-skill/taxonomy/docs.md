# Archetype Catalog: Documentation & Architectural Specs

## 1. Archetype Purpose & Intent
The **Docs** archetype is invoked to produce high-clarity technical documentation: User-facing `README.md`, Developer `ARCHITECTURE.md`, Architecture Decision Records (ADRs), API Specifications, and code docstring enhancements.

---

## 2. Core Documentation Formats & Standards

### 2.1 User-Facing `README.md`
- **Hero Section**: Project name, one-sentence value proposition, badge status.
- **Key Features**: Bulleted overview of core capabilities.
- **Prerequisites & Installation**: Exact CLI commands for target ecosystems.
- **Quick Start Guide**: Minimal working example from zero to working execution in < 2 minutes.
- **Configuration**: Table of environment variables, flags, and default values.
- **Troubleshooting & FAQ**: Common error messages and their solutions.

### 2.2 Developer `ARCHITECTURE.md`
- **System Overview & Context Diagram**: High-level C4 diagram or Mermaid topology.
- **Domain Model & Bounded Contexts**: Core entities, value objects, and domain services.
- **Directory Structure & Component Responsibilities**: Annotated filesystem tree explaining what belongs where.
- **Data Flow & Sequence Diagrams**: Primary user journey through the system.
- **Architecture Decision Records (ADRs)**: Context, Decision, and Consequences for critical architectural choices.

### 2.3 API Documentation
- Resource endpoints, HTTP verbs, URL path parameters, query parameters, request body schemas, response schemas, and curl examples.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
### Verification Checklist
- [ ] Are all installation and execution commands copy-pasteable and validated?
- [ ] Is the architecture documented with clear diagrams (Mermaid / C4 model)?
- [ ] Are all configuration options and environment variables documented with defaults and descriptions?
- [ ] Are Architecture Decision Records (ADRs) provided for major design choices?
- [ ] Are troubleshooting steps included for common setup and runtime errors?
```
