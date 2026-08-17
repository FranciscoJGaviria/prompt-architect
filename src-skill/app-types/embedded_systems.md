# Application Domain Catalog: Embedded Systems & Firmware

## 1. Domain Overview
Embedded software and bare-metal/RTOS firmware (C, C++, Rust, Zig, FreeRTOS, Zephyr) operate with strict memory bounds (KB to MB of RAM/ROM), deterministic latency, direct hardware peripheral access, and safety-critical failure recovery.

---

## 2. Core Architectural & Domain Standards

### 2.1 Memory Management & Zero Dynamic Allocation
- **Static Memory Allocation**: Pre-allocate all buffers, queues, and task control blocks at compile time or system startup.
- **Forbid Runtime `malloc()` / `free()` / `new`**: Dynamic heap allocation causes memory fragmentation, non-deterministic latency, and unpredictable Out-Of-Memory crashes in long-running firmware.
- **Stack Bound Monitoring**: Enforce explicit stack size limits per RTOS task; implement stack overflow watermark checks and guard pages.

### 2.2 Interrupt Service Routines (ISRs) & Concurrency
- **Minimal ISR Execution**: Keep ISRs as short as possible (clearing peripheral flag, writing byte to ring buffer, notifying task via semaphore/event flag).
- **Deferred Processing**: Offload heavy computation, protocol parsing, and flash writes to a lower-priority RTOS worker task.
- **Volatile & Atomic Access**:
  - Mark shared peripheral registers and ISR-updated flags as `volatile` in C/C++ or use atomic primitives (`std::sync::atomic` in Rust, `stdatomic.h` in C11).
  - Disable interrupts or lock mutexes only during critical sections with minimum lock duration.

### 2.3 Hardware Interfaces, Peripherals & DMA
- **Memory-Mapped I/O (MMIO)**: Access hardware registers through strongly-typed bitfield structures or register abstraction layers (RAL).
- **Direct Memory Access (DMA)**: Use DMA for high-throughput peripherals (SPI, UART, I2C, ADC, Ethernet) to free CPU core execution.
- **Debouncing & EMI Filtering**: Implement software hysteresis or digital debouncing for mechanical inputs and sensor readings.

### 2.4 Watchdog Timers & Resilient Fault Handlers
- **Hardware Watchdog (WDT)**: Refresh the watchdog timer only when all critical RTOS tasks report healthy liveness in their execution loops.
- **HardFault / Exception Handlers**: Capture program counter (PC), link register (LR), stack pointer (SP), and fault status registers (CFSR/HFSR) to non-volatile flash memory for post-mortem telemetry before executing a clean hardware reboot.
- **Power Management**: Put MCU core into Low Power / Deep Sleep mode between active timer interrupts.

---

## 3. Idiomatic Anti-Patterns to Prohibit in Prompts

- ❌ Calling blocking delays (`delay_ms()`, busy-wait loops) inside an Interrupt Service Routine (ISR).
- ❌ Allocating dynamic memory (`malloc`/`free`) in periodic RTOS tasks or loop bodies.
- ❌ Refreshing the hardware watchdog unconditionally in a timer interrupt even if worker tasks are deadlocked.
- ❌ Accessing hardware registers or shared memory without `volatile` qualifiers or atomic memory barriers.
- ❌ Unbounded recursion or large local array allocations on the stack risking silent stack overflow into heap memory.

---

## 4. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Is dynamic heap allocation (`malloc`/`new`) completely avoided in runtime execution loops?
- [ ] Are Interrupt Service Routines (ISRs) minimal, non-blocking, and delegating work to RTOS worker tasks?
- [ ] Are shared variables between ISRs and main thread marked `volatile` or protected by atomic primitives?
- [ ] Is the hardware watchdog timer (WDT) refreshed only upon verified health of all critical system tasks?
- [ ] Are hardware registers accessed via strongly-typed MMIO structs/drivers with safe bitmask manipulations?
- [ ] Are stack sizes budgeted and protected with overflow detection watermarks?
```
