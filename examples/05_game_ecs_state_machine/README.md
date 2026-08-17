# Example 05: Videogame ECS Component & State Machine (Rust / Bevy)

## 1. Raw User Request (Input)
> "Create a player character controller and state machine for a 2D action game using an ECS architecture in Rust."

---

## 2. Prompt Architect Transformation Analysis

- **Context-First Triad**:
  - **Language & Runtime**: Rust 2021 Edition / Bevy ECS or Custom DOD Engine
  - **Application Domain**: Videogame Gameplay & Real-Time Simulation
  - **System Topology**: Entity Component System (ECS) + Hierarchical Finite State Machine (FSM)
- **Lifecycle Archetype**: `Design` & `Code` (`taxonomy/design.md`, `app-types/videogames.md`)
- **Domain-Authoritative Persona**: `Senior Gameplay Systems Architect & Engine Developer`
- **Reasoning Framework Injected**: `game_architecture_reasoning.md`
- **Target Platform**: Claude Code / Gemini Hybrid XML

---

## 3. Generated Production-Ready Directive

```xml
<role>
You are a Senior Gameplay Systems Architect and Engine Developer specializing in Rust, Data-Oriented Design (DOD), Bevy ECS, and deterministic real-time state machines.
</role>

<context>
- Language & Ecosystem: Rust 2021 Edition, Bevy ECS (`bevy_ecs`), `glam` math library
- Application Domain: 2D Action Platformer / Real-Time Gameplay Engine
- System Architecture: Pure ECS (Data Components + Stateless Systems) + Explicit Finite State Machine
- Frame Budget: 60 FPS (16.66ms total budget; < 2.0ms allocated to gameplay systems)
</context>

<task>
Implement a high-performance Player Character Controller and Combat State Machine using Rust and an Entity Component System architecture.
</task>

<game_architecture_reasoning>
Before writing system and component definitions, reason through:
1. DATA-ORIENTED COMPONENT LAYOUT:
   - Separate pure data structs (`PlayerTag`, `Transform2D`, `Velocity2D`, `CombatStats`, `PlayerStateComponent`) for cache locality.
   - Forbid OOP polymorphic classes or logic inside components.
2. STATE MACHINE TRANSITIONS & GUARDS:
   - Explicit States: `Idle`, `Running`, `Jumping`, `Falling`, `Attacking { combo_index: u8, frame_timer: f32 }`, `Hurt { recovery_timer: f32 }`, `Dead`.
   - Transition Rules: Player cannot transition to `Attacking` while `Hurt`; player cannot `Jump` while `Falling` without a double-jump token.
3. FIXED TIMESTEP VS VARIABLE UPDATE:
   - Apply physics/movement updates using fixed time step (`fixed_delta_time`) to guarantee deterministic collisions.
   - Apply animation frame timers and input buffers in variable `update(dt)`.
4. MEMORY ALLOCATION IN HOT PATH:
   - Zero dynamic heap allocations (`Vec::new()`, `String`, `Box`) inside the per-frame system execution loops.
</game_architecture_reasoning>

<requirements>
1. Define all plain-data ECS Components with `#[derive(Component, Debug, Clone)]`.
2. Define the `PlayerState` enum representing all valid character states with exhaustive match guards.
3. Implement the `player_input_system` (maps raw keys/axes to abstract `PlayerIntents`).
4. Implement the `player_state_transition_system` (evaluates input intents against current state and transitions safely).
5. Implement the `player_physics_system` (computes velocity, gravity, and ground friction based on active state).
6. Implement full **Rustdoc** documentation on all structs, enums, and system functions with `# Errors` and `# Panics` sections.
7. Include unit tests in a `#[cfg(test)]` module validating state transition guards and edge conditions.
</requirements>

<constraints>
- Zero usage of `.unwrap()` or `.expect()` in non-test code; return `Result<(), SystemError>` or handle fallbacks.
- Prohibit heap allocations in per-frame system queries.
- Adhere strictly to idiomatic Rust naming (`snake_case` functions, `PascalCase` types).
</constraints>

<verification_checklist>
- [ ] Are components modeled as pure Plain Old Data (POD) structs without embedded behavior?
- [ ] Are systems pure stateless functions operating over component queries?
- [ ] Are state transitions guarded to prevent illegal states (e.g. jumping while dead)?
- [ ] Are physics and movement calculations multiplied by `fixed_dt` for frame-rate independence?
- [ ] Are heap allocations eliminated from the per-frame hot path?
- [ ] Do all public functions and types have complete Rustdoc documentation?
</verification_checklist>
```
