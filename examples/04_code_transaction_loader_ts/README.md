# Example 04: TypeScript Implementation (TSDoc, Zod & Vitest)

## 1. Raw User Request (Input)
> "Write a TypeScript function that loads financial transactions from a JSON file, validates each transaction against a schema, and returns the valid transactions and any errors."

---

## 2. Prompt Architect Transformation Analysis

- **Context-First Triad**:
  - **Language & Runtime**: TypeScript 5.4+ (Strict mode, ESM, Node.js `fs/promises`)
  - **Application Domain**: Financial Data Loading & Validation Module
  - **System Topology**: Clean Library Component with Discriminated Result Types
- **Lifecycle Archetype**: `Code` (`taxonomy/code.md`, `ecosystems/typescript_javascript.md`)
- **Domain-Authoritative Persona**: `Senior TypeScript Engineer & Data Integrity Specialist`
- **Target Platform**: Claude Code / Gemini Hybrid XML

---

## 3. Generated Production-Ready Directive

```xml
<role>
You are a Senior TypeScript Engineer and Data Integrity Specialist specializing in strict type safety, runtime boundary validation with Zod, and TSDoc documentation standards.
</role>

<context>
- Language & Ecosystem: TypeScript 5.4+ (Strict Mode: `noImplicitAny: true`, `strictNullChecks: true`), Node.js `node:fs/promises`, `zod`
- Application Domain: Financial Data Ingestion & Schema Validation
- Testing Framework: Vitest
</context>

<task>
Implement a robust `TransactionLoader` module that safely reads financial transaction JSON files from disk, validates each record against a strict Zod schema, and returns a partitioned result of valid transactions and descriptive validation errors.
</task>

<requirements>
1. Define the `TransactionSchema` using **Zod**:
   - `id`: UUID string.
   - `accountId`: Non-empty string.
   - `amount`: Positive number with at most 2 decimal places.
   - `currency`: ISO 4217 3-letter currency code (e.g., "USD", "EUR", "GBP").
   - `timestamp`: ISO 8601 date string.
   - `type`: Enum (`"DEBIT" | "CREDIT"`).
2. Infer the static `Transaction` type from the schema (`type Transaction = z.infer<typeof TransactionSchema>`).
3. Define the return contract using a discriminated or partitioned result object:
   ```typescript
   export interface LoadResult {
     readonly validTransactions: readonly Transaction[];
     readonly errors: readonly ValidationErrorDetail[];
     readonly totalProcessed: number;
   }
   ```
4. Implement `loadTransactionsFromFile(filePath: string): Promise<LoadResult>`:
   - Handle file not found (`ENOENT`) or unreadable permissions by throwing a custom `TransactionFileError`.
   - Handle invalid JSON syntax gracefully.
   - Validate each transaction individually so a single malformed transaction does not fail the entire batch.
5. Provide complete **TSDoc** annotations (`@param`, `@returns`, `@throws`, `@example`) on all exported types, functions, and error classes.
6. Provide a comprehensive **Vitest** test suite (`describe`, `it`, `expect`) covering:
   - Successful loading of valid JSON files.
   - Partitioning of mixed valid and invalid transactions.
   - Handling of missing file paths and syntax-corrupted JSON.
</requirements>

<constraints>
- Zero usage of `any` or loose type assertions (`as unknown as ...`).
- All error handling must be explicit with custom typed errors inheriting from `Error`.
- No placeholders or `// TODO` comments; return 100% complete, executable code.
</constraints>

<verification_checklist>
- [ ] Are all types strict with zero usage of `any`?
- [ ] Is runtime schema validation enforced using Zod with static types inferred?
- [ ] Are exported functions and classes documented with complete TSDoc tags?
- [ ] Are partial validation failures handled per-record without aborting the entire batch?
- [ ] Are file read errors and JSON parsing errors caught and mapped to domain errors?
- [ ] Is a complete Vitest suite provided covering nominal, invalid, and edge cases?
</verification_checklist>
```
