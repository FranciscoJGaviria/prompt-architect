# Language & Ecosystem Catalog: Go (Golang 1.22+)

## 1. Idiom & Syntax Standards

### 1.1 Idiomatic Go Structure & Interfaces
- **Context First**: Pass `ctx context.Context` as the very first argument to all functions performing I/O, network calls, or cancellation-sensitive tasks.
- **Small Consumer-Owned Interfaces**: Interfaces belong in the package that *consumes* them, not the package that implements them. Prefer single-method or two-method interfaces (`io.Reader`, `io.Closer`).
- **Composition over Inheritance**: Use struct composition and field embedding deliberately; avoid deep struct embedding that obscures method origin.
- **Generics**: Use Go generics (`[T any]`, `[K comparable, V any]`) for utility data structures and collections, avoiding unnecessary reflection (`reflect`).

### 1.2 Doc Comments (Go Doc Standard)
Every exported package, type, constant, variable, and function must have a Go doc comment starting with the exact identifier name:

```go
// Package ledger provides immutable transactional accounting and balance reconciliation.
package ledger

// AccountService coordinates financial ledger transactions across storage backends.
type AccountService struct {
	repo Repository
	log  *slog.Logger
}

// TransferFunds executes an atomic double-entry balance transfer between two accounts.
// It verifies sufficient balance, applies currency conversion if required, and records
// an audit log entry.
//
// If the source account has insufficient funds, it returns ErrInsufficientBalance.
// If the context is canceled during execution, the operation is rolled back and returns ctx.Err().
func (s *AccountService) TransferFunds(ctx context.Context, req TransferRequest) (*Receipt, error) {
	if err := req.Validate(); err != nil {
		return nil, fmt.Errorf("validating transfer request: %w", err)
	}

	// Implementation...
	return receipt, nil
}
```

### 1.3 Error Handling & Wrapping
- Always wrap underlying errors with context using `%w`: `fmt.Errorf("fetching user %s from db: %w", userID, err)`.
- Use `errors.Is(err, target)` for sentinel error comparison (`errors.Is(err, sql.ErrNoRows)`).
- Use `errors.As(err, &targetStruct)` for inspecting custom error types.
- Never ignore returned errors (`_ = file.Close()`); handle or log them properly.

### 1.4 Concurrency & Goroutine Safety
- Protect shared memory with `sync.Mutex` or channels.
- Prevent goroutine leaks by binding every spawned goroutine to a `context.Context` or `sync.WaitGroup`.
- Use structured logging (`log/slog`) with key-value pairs.

### 1.5 Table-Driven Testing
Every unit test should follow standard Go table-driven testing with `t.Run`:

```go
func TestAccountService_TransferFunds(t *testing.T) {
	t.Parallel()

	tests := []struct {
		name        string
		req         TransferRequest
		mockSetup   func(m *MockRepository)
		wantReceipt *Receipt
		wantErr     error
	}{
		{
			name: "successful transfer between valid accounts",
			req: TransferRequest{
				FromID: "acc-1",
				ToID:   "acc-2",
				Amount: 1000,
			},
			mockSetup: func(m *MockRepository) {
				m.EXPECT().GetBalance(mock.Anything, "acc-1").Return(5000, nil)
				m.EXPECT().ExecuteTransfer(mock.Anything, mock.Anything).Return(nil)
			},
			wantReceipt: &Receipt{Status: StatusCompleted},
			wantErr:     nil,
		},
	}

	for _, tt := range tests {
		tt := tt
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			// Execute test case...
		})
	}
}
```

---

## 2. Anti-Patterns to Prohibit in Prompts

- ❌ Returning concrete structs from constructor functions when an interface was requested, or defining bloated 15-method interfaces.
- ❌ Using `panic()` for standard error flows instead of returning `(Result, error)`.
- ❌ Ignoring errors with `_ = fn()` or dropping wrapped errors with `fmt.Sprintf("%v", err)`.
- ❌ Launching unmanaged goroutines (`go doWork()`) without WaitGroups or Context cancellation.
- ❌ Exporting unexported identifiers or missing package-level doc comments.

---

## 3. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Is `ctx context.Context` the first parameter on all I/O and async functions?
- [ ] Are all exported types, functions, and packages documented with Go doc comments starting with the symbol name?
- [ ] Are errors wrapped using `fmt.Errorf("context: %w", err)` and checked with `errors.Is`/`errors.As`?
- [ ] Are tests organized as table-driven test cases with `t.Run` and `t.Parallel()`?
- [ ] Are all goroutines bounded by contexts or WaitGroups to prevent leaks?
- [ ] Are interfaces defined on the consumer side with minimal required method signatures?
```
