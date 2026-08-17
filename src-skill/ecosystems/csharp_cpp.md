# Language & Ecosystem Catalog: C# (.NET 8+) & Modern C++ (C++20/23)

## 1. Idiom & Syntax Standards

### 1.1 Modern C# (.NET 8+)
- **Nullable Reference Types**: Always enable `<Nullable>enable</Nullable>`; eliminate null reference exceptions.
- **Records & Primary Constructors**: Use `public record OrderSummary(Guid Id, decimal TotalAmount);` for immutable DTOs and value objects.
- **Pattern Matching**: Use relational patterns and property patterns (`is { Status: OrderStatus.Completed, Items.Count: > 0 }`).
- **Async & Performance**: Use `async Task` and `ValueTask<T>` for hot-path asynchronous methods to reduce heap allocations.
- **Dependency Injection**: Utilize built-in `Microsoft.Extensions.DependencyInjection` with explicit service lifetimes (`Transient`, `Scoped`, `Singleton`).

### 1.2 Modern C++ (C++20 / C++23)
- **RAII & Smart Pointers**: Enforce Resource Acquisition Is Initialization (RAII). Strictly prohibit raw `new`/`delete`; use `std::unique_ptr` and `std::shared_ptr`.
- **Concepts & Constraints**: Replace unconstrained template metaprogramming with C++20 Concepts (`template<typename T> requires std::integral<T>`).
- **Zero-Copy Views**: Use `std::string_view` and `std::span<T>` for non-owning parameter passing.
- **Error Handling**: Use `std::expected<T, E>` (C++23) or `std::optional<T>` for fallible operations without exception overhead in performance-critical loops.

### 1.3 Docstrings: XML Comments & Doxygen Standards

```csharp
/// <summary>
/// Executes currency transfer and balance adjustments between accounts.
/// </summary>
/// <param name="sourceAccountId">The unique identifier of the debited account.</param>
/// <param name="targetAccountId">The unique identifier of the credited account.</param>
/// <param name="amount">The non-negative transfer amount.</param>
/// <param name="cancellationToken">Cancellation token for async abort.</param>
/// <returns>A finalized <see cref="TransferReceipt"/> detailing the transaction status.</returns>
/// <exception cref="InsufficientBalanceException">Thrown if source balance is less than amount.</exception>
public async Task<TransferReceipt> TransferAsync(
    Guid sourceAccountId,
    Guid targetAccountId,
    decimal amount,
    CancellationToken cancellationToken = default)
{
    // Implementation...
}
```

```cpp
/**
 * @brief Processes sensory input and computes next actor trajectory.
 * 
 * @param entity_id Unique integer identifier of the controlled entity.
 * @param delta_time Elapsed frame time in seconds (must be positive).
 * @return std::expected<Trajectory, SimulationError> Computed trajectory or error reason.
 */
[[nodiscard]] auto ComputeTrajectory(
    EntityId entity_id,
    float delta_time
) noexcept -> std::expected<Trajectory, SimulationError>;
```

### 1.4 Testing Conventions
- **C#**: Use **xUnit** with **FluentAssertions** and **Moq** / **NSubstitute**.
- **C++**: Use **GoogleTest** (`TEST`, `TEST_F`, `EXPECT_EQ`) or **Catch2** with test fixtures.

---

## 2. Anti-Patterns to Prohibit in Prompts

- ❌ Using raw pointers (`T* ptr = new T()`) or manual `delete` in modern C++.
- ❌ Suppressing nullable warnings in C# with `!` without rigorous assertion guards.
- ❌ Using `async void` in C# (except for top-level UI event handlers).
- ❌ Passing heavy objects by value instead of `const&` or `std::span` in C++.
- ❌ Catching generic `System.Exception` without rethrowing.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Are C# nullable reference types enabled and validated with zero compiler warnings?
- [ ] Are C++ resources managed strictly via RAII and smart pointers (`std::unique_ptr`)?
- [ ] Are public methods documented with complete XML documentation comments or Doxygen tags?
- [ ] Are fallible operations represented with `std::expected` (C++) or strongly-typed exceptions (C#)?
- [ ] Are async C# methods accepting a `CancellationToken` parameter and returning `Task`/`ValueTask`?
- [ ] Are unit tests written with xUnit/GoogleTest covering happy paths and failure conditions?
```
