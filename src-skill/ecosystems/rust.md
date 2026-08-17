# Language & Ecosystem Catalog: Rust (2021+ Edition)

## 1. Idiom & Syntax Standards

### 1.1 Ownership, Borrowing & Error Handling
- **`Result<T, E>` and `Option<T>`**: Every fallible operation must return `Result`. Use the `?` operator for clean error propagation.
- **Error Libraries**:
  - Use **`thiserror`** for domain libraries and reusable modules (strongly-typed error enums with `#[error("...")]`).
  - Use **`anyhow`** for CLI tools and application binary entry points (`main()`).
- **Idiomatic Conversion**: Implement `From<SubsystemError> for AppError` or `std::convert::TryFrom`.
- **Borrowing & Lifetimes**: Prefer borrowing (`&str`, `&[T]`) over taking ownership (`String`, `Vec<T>`) unless the function needs to store or mutate the data.

### 1.2 Doc Comments: Rustdoc Standard
All public structs, enums, traits, and functions must include Rustdoc comments with `# Arguments`, `# Returns`, `# Errors`, and runnable `# Examples`:

```rust
/// Coordinates ledger transactions and verifies account balances.
///
/// # Arguments
///
/// * `from_id` - The unique identifier of the originating account.
/// * `to_id` - The unique identifier of the destination account.
/// * `amount` - The non-zero transaction amount in micro-units.
///
/// # Errors
///
/// Returns [`LedgerError::InsufficientFunds`] if the originating account
/// balance is less than `amount`.
/// Returns [`LedgerError::AccountNotFound`] if either account does not exist.
///
/// # Examples
///
/// ```rust
/// use my_ledger::{LedgerService, LedgerError};
/// # async fn run() -> Result<(), LedgerError> {
/// let service = LedgerService::new();
/// let receipt = service.transfer("acc_1", "acc_2", 5000).await?;
/// assert_eq!(receipt.status, "COMPLETED");
/// # Ok(())
/// # }
/// ```
pub async fn transfer(
    &self,
    from_id: &str,
    to_id: &str,
    amount: u64,
) -> Result<Receipt, LedgerError> {
    // Implementation...
}
```

### 1.3 Concurrency & Async Safety (Tokio)
- For async runtimes, ensure types implemented across await points satisfy `Send + Sync`.
- Design async futures to be **cancellation safe** (holding lock guards across `.await` is prohibited; use `tokio::sync::Mutex` carefully).
- Use `Arc<RwLock<T>>` or message passing via `tokio::sync::mpsc` for state sharing.

### 1.4 Testing Conventions
- Keep unit tests in the same file inside `#[cfg(test)] mod tests { use super::*; ... }`.
- For async tests, use `#[tokio::test]`.
- Enforce clean Clippy compliance (`cargo clippy -- -D warnings`).

---

## 2. Anti-Patterns to Prohibit in Prompts

- ❌ Using `.unwrap()` or `.expect()` in non-test production code.
- ❌ Cluttering code with unnecessary `.clone()` to bypass borrow checker constraints without profiling.
- ❌ Holding a standard `std::sync::MutexGuard` across an `.await` boundary in async code.
- ❌ Using `unsafe` blocks without explicit safety invariants documented in `# Safety` docstrings.
- ❌ Ignoring compiler or Clippy warnings.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Are all fallible operations returning `Result<T, E>` without using `.unwrap()` in production paths?
- [ ] Are custom errors modeled using `thiserror` (libraries) or `anyhow` (applications)?
- [ ] Do all public symbols have Rustdoc comments with `# Errors` and runnable `# Examples`?
- [ ] Are async types `Send + Sync` and verified to be cancellation safe across `.await` points?
- [ ] Is `cargo clippy -- -D warnings` satisfied with zero warnings?
- [ ] Are unit tests organized in `#[cfg(test)]` modules covering both success and error variants?
```
