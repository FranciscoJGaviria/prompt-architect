# Reasoning Framework: Videogame & Real-Time Engine Architecture

## Purpose
Enforces structured Chain-of-Thought (CoT) reasoning for videogame engines, physics simulations, and high-performance real-time systems.

---

## Embedded Reasoning Framework Blueprint

```xml
<game_architecture_reasoning>
Before writing gameplay or engine code, reason step-by-step through the following real-time performance constraints:

1. FRAME BUDGET & TICK ALLOCATION:
   - Target frame rate (60 FPS = 16.66ms per frame / 120 FPS = 8.33ms per frame).
   - Time allocation: Input & Gameplay (~4ms), Physics & Fixed Update (~4ms), Render & Post-Process (~8ms).
   - Time Accumulator: How physics steps are decoupled from variable display refresh rates.

2. DATA-ORIENTED DESIGN & MEMORY LAYOUT:
   - Entity Component System (ECS): Pure data structs stored in contiguous memory for L1/L2 CPU cache efficiency.
   - Component queries: How systems iterate over components without pointer chasing or polymorphic dynamic dispatch.

3. MEMORY ALLOCATION & GC ELIMINATION:
   - Zero dynamic allocations (`new`, `malloc`, boxing) inside the per-frame `Update()` or `FixedUpdate()` loops.
   - Pre-allocated object pools for high-frequency entities (bullets, particles, audio voices).

4. STATE MACHINES & DETERMINISM:
   - Formal Finite State Machines (FSM) or Behavior Trees for player controllers and AI.
   - Explicit transition guard conditions and state lifecycle hooks (`OnEnter`, `OnUpdate`, `OnExit`).
</game_architecture_reasoning>
```
