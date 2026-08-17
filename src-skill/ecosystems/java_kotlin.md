# Language & Ecosystem Catalog: Java (21+) & Kotlin (2.0+)

## 1. Idiom & Syntax Standards

### 1.1 Modern Java 21+ Features
- **Records**: Use `record OrderItem(UUID id, String sku, BigDecimal price, int quantity)` for immutable data carriers.
- **Sealed Types & Pattern Matching**: Model domain state with `sealed interface PaymentResult permits Success, InsufficientFunds, GatewayError`.
- **Virtual Threads (Project Loom)**: Use `Executors.newVirtualThreadPerTaskExecutor()` for high-throughput I/O bound workloads.

### 1.2 Modern Kotlin 2.0+ Features
- **Data & Value Classes**: Use `data class` and `@JvmInline value class` for type-safe domain identifiers.
- **Null Safety**: Avoid force unwraps (`!!`); use safe calls (`?.`), Elvis operator (`?:`), and smart casts.
- **Coroutines & Flow**: Use structured concurrency (`coroutineScope`, `withContext(Dispatchers.IO)`) and reactive asynchronous streams with `Flow`.

### 1.3 Docstrings: Javadoc & KDoc Standards
All public classes, interfaces, and methods must be fully documented:

```java
/**
 * Coordinates invoice settlement across financial processing pipelines.
 *
 * <p>Implements idempotent state transitions and publishes settlement
 * events to the enterprise message bus.</p>
 *
 * @param invoiceId the unique identifier of the invoice to settle
 * @param paymentDetails credentials and authorization payload
 * @return the finalized {@link SettlementReceipt}
 * @throws AccountSuspendedException if the underlying billing account is frozen
 * @throws PaymentGatewayException if third-party provider fails after retries
 */
public SettlementReceipt settleInvoice(UUID invoiceId, PaymentDetails paymentDetails) {
    // Implementation...
}
```

```kotlin
/**
 * Coordinates invoice settlement across financial processing pipelines.
 *
 * @param invoiceId The unique identifier of the invoice to settle.
 * @param paymentDetails Credentials and authorization payload.
 * @return The finalized [SettlementReceipt].
 * @throws AccountSuspendedException If the underlying billing account is frozen.
 * @throws PaymentGatewayException If third-party provider fails after retries.
 */
suspend fun settleInvoice(
    invoiceId: UUID,
    paymentDetails: PaymentDetails
): SettlementReceipt
```

### 1.4 Testing Conventions (JUnit 5, AssertJ, Mockito/MockK)
- Use **JUnit 5** with `@Nested` class hierarchies for grouping scenarios.
- Use fluent assertions with **AssertJ** (`assertThat(result.getStatus()).isEqualTo(Status.PAID)`).
- Use `@ParameterizedTest` with `@ValueSource` or `@MethodSource`.

---

## 2. Anti-Patterns to Prohibit in Prompts

- ❌ Using legacy Java `Vector`, `Hashtable`, or raw `Object` collections without generics.
- ❌ Using Kotlin `!!` force unwraps in production business logic.
- ❌ Catching raw `java.lang.Throwable` or `java.lang.Exception` and suppressing exceptions.
- ❌ Using mutable public fields instead of immutable records/data classes.
- ❌ Launching unconfined Kotlin coroutines with `GlobalScope.launch`.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Are immutable records (Java) or data classes (Kotlin) used for domain DTOs and value objects?
- [ ] Are public methods and types documented with complete Javadoc/KDoc tags?
- [ ] Are domain state outcomes modeled using sealed interfaces/classes with exhaustive pattern matching?
- [ ] Are Kotlin null-safety rules respected without force unwrap (`!!`) operators?
- [ ] Are unit tests written with JUnit 5, parameterized scenarios, and fluent AssertJ assertions?
- [ ] Are coroutines and threads bounded by structured concurrency scopes?
```
