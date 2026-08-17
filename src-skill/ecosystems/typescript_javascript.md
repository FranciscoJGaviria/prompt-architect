# Language & Ecosystem Catalog: TypeScript & JavaScript

## 1. Idiom & Syntax Standards

### 1.1 Strict Type System & Modern TS 5+ Idioms
- Enforce strict compiler settings (`strict: true`, `noUncheckedIndexedAccess: true`, `exactOptionalPropertyTypes: true`).
- Use **Discriminated Unions** for state modeling and domain results to enforce exhaustive compile-time checking.
- Use `satisfies` operator to validate types without widening inferred literals.
- Use `readonly` arrays/tuples and `as const` for immutable data structures.
- Use **Zod** or **Valibot** for runtime boundary validation and derive static types from schemas (`type User = z.infer<typeof UserSchema>`).

### 1.2 Docstrings: TSDoc Standard
All exported modules, interfaces, types, functions, and classes must adhere to the TSDoc standard:

```typescript
/**
 * Processes payment transactions and computes ledger balances.
 *
 * @remarks
 * Applies fraud scoring and idempotency checks before committing
 * the balance mutation to the persistent storage.
 *
 * @param transaction - The validated transaction payload to execute.
 * @param options - Execution options including timeout and retry policies.
 * @returns A promise resolving to the finalized {@link TransactionReceipt}.
 *
 * @throws {@link InsufficientFundsError}
 * Thrown if the originating account does not possess sufficient balance.
 * @throws {@link DuplicateTransactionError}
 * Thrown if the idempotency key has already been executed.
 *
 * @example
 * ```typescript
 * const receipt = await processPayment(payload, { timeoutMs: 5000 });
 * console.log(`Transaction completed with ID: ${receipt.transactionId}`);
 * ```
 */
export async function processPayment(
  transaction: TransactionPayload,
  options?: ProcessOptions,
): Promise<TransactionReceipt> {
  // Implementation...
}
```

### 1.3 Error Handling & Discriminated Result Pattern
- Prefer explicit Result types or custom Error subclasses with structured context:
  ```typescript
  export type Result<T, E = Error> =
    | { readonly success: true; readonly data: T }
    | { readonly success: false; readonly error: E };

  export class DomainError extends Error {
    public override readonly name: string = this.constructor.name;
    constructor(message: string, public readonly context?: Record<string, unknown>) {
      super(message);
      Object.setPrototypeOf(this, new.target.prototype);
    }
  }
  ```
- Catch errors using unknown: `catch (error: unknown)` and narrow with type guards (`error instanceof DomainError`).

### 1.4 Testing Conventions (Vitest / Jest)
- Use **Vitest** (or modern Jest) with ESM native support.
- Organize tests using `describe('ComponentName') -> describe('methodName') -> it('should behave predictably when...')`.
- Use mock utilities (`vi.fn()`, `vi.spyOn()`, `vi.mock()`) with strict type preservation.

---

## 2. Anti-Patterns to Prohibit in Prompts

- ❌ Using `any` or loose type assertions (`as unknown as TargetType`).
- ❌ Using `@ts-ignore` or `@ts-expect-error` to silence type checker warnings.
- ❌ Catching errors with `catch (e: any)` or ignoring caught error context.
- ❌ Using mutable array methods (`push`, `splice`) in React/immutability contexts.
- ❌ Missing schema validation on incoming external API/JSON boundaries.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Are all types strict with zero usage of `any`?
- [ ] Are exported functions, interfaces, and classes documented with complete TSDoc (`@param`, `@returns`, `@throws`, `@example`)?
- [ ] Are external JSON inputs and API boundaries validated with Zod/Valibot schemas?
- [ ] Are caught exceptions typed as `unknown` and narrowed safely with type guards?
- [ ] Are union types exhaustively handled with `never` assertions in switch/match branches?
- [ ] Are unit tests written with Vitest/Jest covering edge cases and error branches?
```
