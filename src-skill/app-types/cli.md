# Application Domain Catalog: CLI Tools & Utilities

## 1. Domain Overview
Command-Line Interfaces (CLIs) and developer utilities must follow POSIX standards, terminal conventions, strict I/O stream separation, deterministic exit codes, and support both interactive human use and automated script piping.

---

## 2. Core Architectural & Domain Standards

### 2.1 Standard Exit Codes (POSIX & Sysexits)
- **0 (`EX_OK`)**: Successful termination.
- **1 (`EX_GENERAL`)**: General application runtime error or unhandled failure.
- **2 (`EX_USAGE`)**: CLI syntax error, missing required arguments, or invalid flag combination.
- **64 (`EX_USAGE`)**: Sysexits command line usage error.
- **65 (`EX_DATAERR`)**: Input data format incorrect or unparsable.
- **66 (`EX_NOINPUT`)**: Cannot open input file or stream.
- **70 (`EX_SOFTWARE`)**: Internal software error.
- **74 (`EX_IOERR`)**: Input/output error on filesystem or network.
- **130**: Terminated by user via `SIGINT` (Ctrl+C).

### 2.2 Strict Stream Separation (stdout vs. stderr)
- **`stdout` (Standard Output)**:
  - Exclusively for primary command output (e.g., query results, generated files, formatted JSON/CSV/table).
  - Must remain clean and pipeable to other Unix tools (`tool list | jq .`).
- **`stderr` (Standard Error)**:
  - For log messages, warnings, error descriptions, progress bars, debug traces, and prompts.
  - Interactive prompts (`Confirm [y/N]: `) must be written to stderr or directly to `/dev/tty`.

### 2.3 Argument Parsing & Config Precedence
- **Hierarchy of Configuration**:
  1. CLI Flags & Options (highest precedence, e.g., `--output json`)
  2. Environment Variables (e.g., `APP_OUTPUT=json`)
  3. Configuration File (e.g., `~/.config/app/config.yaml` or `.apprc`)
  4. Built-in Application Defaults (lowest precedence)
- **Flag Conventions**:
  - Long flags: `--flag-name` with double dashes and kebab-case.
  - Short flags: `-f` with single dash for common options.
  - Help & Version: Always support `--help` (`-h`) and `--version` (`-v`).

### 2.4 Piped I/O, TTY Detection & Terminal Aesthetics
- **TTY Detection**:
  - Detect if stdout is a TTY (`isatty(1)` or `process.stdout.isTTY`).
  - If output is piped to a file or tool (non-TTY): disable ANSI escape codes, disable spinners/progress bars, output raw data (or default to JSON).
- **NO_COLOR Standard**:
  - Honor the `NO_COLOR` environment variable (https://no-color.org) and `--no-color` flag to disable colors/styling in automated CI environments.
- **Signal Handling**:
  - Gracefully handle `SIGINT` (Ctrl+C) and `SIGTERM`: restore terminal cursor visibility, clean up temp files, exit with code 130 immediately.

---

## 3. Idiomatic Anti-Patterns to Prohibit in Prompts

- ❌ Printing error messages or logs to `stdout` instead of `stderr`.
- ❌ Printing interactive spinners or ANSI colors when piped to a script or non-TTY.
- ❌ Exiting with code 0 upon encountering fatal runtime errors.
- ❌ Hardcoding paths without checking `$XDG_CONFIG_HOME` or `$HOME`.
- ❌ Blocking indefinitely without supporting timeouts or cancellation signals.

---

## 4. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Are output results sent to `stdout` and logs/errors/progress sent to `stderr`?
- [ ] Does the CLI return deterministic non-zero exit codes upon failure (e.g., 2 for usage errors, 1 for runtime errors)?
- [ ] Is TTY detection implemented to suppress animations, prompts, and ANSI formatting when output is redirected/piped?
- [ ] Does the CLI respect the `NO_COLOR` environment variable and `--no-color` flag?
- [ ] Is `SIGINT` (Ctrl+C) captured to clean up resources and restore terminal state?
- [ ] Are `--help` and `--version` flags supported with comprehensive descriptions and usage examples?
```
