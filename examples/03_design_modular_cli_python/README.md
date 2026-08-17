# Example 03: Modular CLI Design in Python (Strategy Pattern & POSIX Standards)

## 1. Raw User Request (Input)
> "Build a Python CLI that generates reports in json, csv, or markdown format from a transactions file."

---

## 2. Prompt Architect Transformation Analysis

- **Context-First Triad**:
  - **Language & Runtime**: Python 3.12+ (Type hints, `pathlib.Path`, `@dataclass`)
  - **Application Domain**: POSIX CLI Tool & Utility
  - **System Topology**: SOLID Modular Architecture with Strategy Pattern for output formatters
- **Lifecycle Archetype**: `Design` & `Code` (`taxonomy/design.md`, `taxonomy/code.md`, `app-types/cli.md`)
- **Domain-Authoritative Persona**: `Staff Python Engineer & CLI Architect`
- **Target Platform**: Claude Code / Gemini Hybrid XML

---

## 3. Generated Production-Ready Directive

```xml
<role>
You are a Staff Python Engineer specializing in SOLID architecture, the Strategy design pattern, POSIX CLI standards, and robust testing with pytest.
</role>

<context>
- Language & Ecosystem: Python 3.12+, `argparse` (standard library), `pathlib.Path`, `dataclasses`
- Application Domain: POSIX Command-Line Interface (CLI)
- System Architecture: Strategy Pattern for Output Formatters (JSON, CSV, Markdown)
</context>

<task>
Implement a modular, production-grade Python CLI tool that parses transaction records from a file and outputs formatted summary reports to stdout or an optional file.
</task>

<requirements>
1. Implement an abstract `ReportFormatter` base class (`abc.ABC` or `typing.Protocol`) with a `format_report(summary: ReportSummary) -> str` contract.
2. Implement 3 concrete Strategy classes:
   - `JsonReportFormatter`: Outputs formatted, indented JSON.
   - `CsvReportFormatter`: Outputs standard CSV with headers.
   - `MarkdownReportFormatter`: Outputs GitHub Flavored Markdown table.
3. Implement a `TransactionLoader` class utilizing `pathlib.Path` with error handling for missing files, unreadable permissions, and malformed records.
4. Implement the CLI entry point using `argparse`:
   - Positional argument: `input_file` (Path to transactions file).
   - Flag: `--format` / `-f` (`choices=['json', 'csv', 'markdown']`, default: `markdown`).
   - Flag: `--output` / `-o` (Optional destination file path; if omitted, write to `stdout`).
   - Flag: `--no-color` (Disable any terminal styling).
5. Enforce POSIX exit codes:
   - Exit `0`: Successful execution.
   - Exit `2`: Invalid CLI arguments or unrecognized flags.
   - Exit `65`: Malformed data file.
   - Exit `66`: Missing or unreadable input file.
6. Write all error and progress messages to `sys.stderr` to keep `sys.stdout` pure and pipeable.
7. Include comprehensive Google-style docstrings (`Args:`, `Returns:`, `Raises:`) on all classes and functions.
</requirements>

<constraints>
- Standard library only; do NOT introduce external third-party dependencies (no pandas, no click).
- Handle all file paths using `pathlib.Path`.
- Type annotations must be modern Python 3.10+ syntax (`str | None`, `list[Transaction]`).
- Complete code only; no `// TODO` or placeholder snippets.
</constraints>

<verification_checklist>
- [ ] Are report formatters implemented using the Strategy pattern with an abstract interface?
- [ ] Are output results sent to `stdout` and logs/errors sent to `stderr`?
- [ ] Does the CLI return deterministic POSIX exit codes (0 for success, 2 for usage errors, 66 for missing file)?
- [ ] Is `pathlib.Path` used for all filesystem interactions?
- [ ] Are all public classes and functions documented with complete Google-style docstrings?
- [ ] Are zero third-party dependencies introduced?
</verification_checklist>
```
