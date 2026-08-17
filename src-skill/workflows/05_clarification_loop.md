# Workflow Step 5: Clarification & Specificity Loop

## Purpose
If the user's initial prompt is missing critical context or contains ambiguous technical trade-offs, Prompt Architect executes a rapid, focused clarification loop before assembling the final prompt.

---

## Operating Rules for Clarifications

1. **Max 2-3 High-Impact Questions**: Do not overwhelm the user with a 10-question questionnaire.
2. **Always Provide Recommended Defaults**:
   - Instead of "What database do you want?", ask "1. Database storage: Should we use PostgreSQL with GORM (Recommended) or MongoDB?"
3. **Anchor to the Context Triad**:
   - For CLI: Ask about exit codes or output formats (JSON/table).
   - For Microservice: Ask about sync protocol (gRPC/REST) and event broker (Kafka/RabbitMQ).
   - For Game Dev: Ask about ECS framework (Bevy/Arch/Custom) and target frame budget.
4. **Proceed when Confident**:
   - If the request already has sufficient detail, skip the clarification loop and generate the prompt immediately.
