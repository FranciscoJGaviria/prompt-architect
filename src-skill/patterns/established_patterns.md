# Established Engineering Patterns Catalog

## 1. SOLID Principles Applied in Practice

- **Single Responsibility Principle (SRP)**: Each class/module has one reason to change. Separate business calculations from I/O or persistence logic.
- **Open/Closed Principle (OCP)**: Software entities should be open for extension, but closed for modification. Implement via interfaces, polymorphism, or Strategy pattern.
- **Liskov Substitution Principle (LSP)**: Subtypes must be substitutable for their base types without altering correctness.
- **Interface Segregation Principle (ISP)**: Clients should not be forced to depend on methods they do not use. Prefer small, role-focused interfaces.
- **Dependency Inversion Principle (DIP)**: High-level modules should not depend on low-level modules. Both should depend on abstractions.

---

## 2. Design Patterns

### 2.1 Strategy Pattern
- **Intent**: Define a family of algorithms, encapsulate each one, and make them interchangeable at runtime.
- **Use Cases**: Report generation formatters (JSON, CSV, Markdown), payment gateway processors, discount calculation algorithms.
- **Structural Blueprint**:
  ```python
  class FormatterStrategy(abc.ABC):
      @abc.abstractmethod
      def format(self, data: ReportData) -> str: ...

  class JsonFormatter(FormatterStrategy):
      def format(self, data: ReportData) -> str:
          return json.dumps(dataclasses.asdict(data), indent=2)

  class CsvFormatter(FormatterStrategy):
      def format(self, data: ReportData) -> str:
          # CSV formatting...
  ```

### 2.2 Repository & Unit of Work Patterns
- **Repository**: Encapsulates data access logic and mediates between the domain layer and data mapping layers.
- **Unit of Work**: Maintains a list of business objects affected by a transaction and coordinates writing out changes and resolving concurrency problems.

### 2.3 Parameterized Queries & Secure Data Access
- **Mandate**: Every database interaction MUST use parameterized queries / prepared statements (`SELECT * FROM users WHERE id = $1` or ORM binding).
- **Zero Raw String Interpolation**: Strictly prohibit `f"SELECT * FROM users WHERE id = '{user_id}'"`.

---

## 3. Methodology Patterns (TDD / BDD / ATDD)

### 3.1 TDD (Test-Driven Development)
- **Red**: Write a minimal failing test defining the interface and expected assertion.
- **Green**: Write the simplest implementation that makes the test pass.
- **Refactor**: Clean up duplication, improve naming, and adhere to SOLID principles while ensuring tests remain green.

### 3.2 BDD (Behavior-Driven Development)
- **Given**: The initial system state or precondition (`Given an active user with $50 in their wallet`).
- **When**: The action or trigger executed (`When the user purchases a $20 item`).
- **Then**: The observable outcome (`Then the wallet balance should be $30 and a purchase receipt should be created`).

### 3.3 ATDD (Acceptance Test-Driven Development)
- **Customer Collaboration**: Product owners, developers, and QA define acceptance criteria before coding begins.
- **End-to-End Verification**: Validates full user stories against customer acceptance criteria.
