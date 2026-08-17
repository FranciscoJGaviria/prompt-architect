# Patterns to Avoid (Anti-Pattern Catalog)

## 1. Context Gaps & Regression Traps
- **The Anti-Pattern**: When an AI assistant modifies a 200-line function to add a single feature (e.g. fraud check), but truncates or silently deletes existing database logging, confirmation emails, or custom error handling.
- **Why It Happens**: AI models optimize for brevity unless explicitly bounded.
- **Prompt Architect Defense**:
  ```xml
  <requirements>
  - Add fraud check before payment validation using detect_fraud(user_id, amount, payment_method)
  - PRESERVE ALL EXISTING FUNCTIONALITY:
    * Payment validation
    * Account balance updates
    * Confirmation email sending
    * Analytics logging
    * All error handling
  </requirements>
  <constraints>
  - Maintain same function signature and return type contract.
  </constraints>
  ```

---

## 2. Phantom Dependencies & Hallucinated APIs
- **The Anti-Pattern**: The AI imports non-existent or uninstalled third-party libraries (e.g., `import super_fast_crypto` or `const math = require('hypothetical-matrix-pkg')`).
- **Prompt Architect Defense**:
  ```xml
  <constraints>
  - Use ONLY the standard library and dependencies explicitly declared in package.json / requirements.txt / go.mod.
  - Do NOT introduce uninstalled third-party packages.
  </constraints>
  ```

---

## 3. Unwarranted Complexity & Over-Engineering
- **The Anti-Pattern**: Creating 5 abstract factories, dynamic proxies, and a distributed message bus for a 50-line CLI utility.
- **Why It Happens**: Lack of explicit architecture topology anchoring.
- **Prompt Architect Defense**: Anchor to the Context Triad and enforce simplicity:
  ```xml
  <constraints>
  - Keep the architecture direct and lean. Avoid unnecessary microservices or design patterns for simple scripts.
  - If complex patterns are required, document the trade-off explicitly in <architectural_tradeoffs>.
  </constraints>
  ```

---

## 4. Incomplete Code & Placeholder Shortcuts
- **The Anti-Pattern**: Returning code with `// TODO: implement remaining 5 cases` or `/* rest of code here */`.
- **Prompt Architect Defense**:
  ```xml
  <constraints>
  - Provide 100% complete, runnable source code with zero `// TODO` or placeholder implementations.
  </constraints>
  ```

---

## 5. Security & Data Traps
- **SQL Injection**: Using string formatting or template literals in database queries (`f"SELECT * FROM users WHERE id = '{id}'"`).
- **IDOR / BOLA**: Querying records by ID without checking the calling user's tenant/organization ownership.
- **Silent Failures**: Empty catch blocks (`catch (e) {}`) or ignoring returned error values.
