# Application Domain Catalog: Videogame Engines & Gameplay Systems

## 1. Domain Overview
Videogame development (C++, C#, Rust, Zig, Godot/GDScript, Unity, Unreal, Bevy, Custom Engines) operates under hard real-time constraints, deterministic state execution, strict frame-rate time budgets (16.66ms for 60 FPS, 8.33ms for 120 FPS), and cache-coherent memory layouts.

---

## 2. Core Architectural & Domain Standards

### 2.1 Game Loop & Delta Time Synchronization
- **Standard Loop Structure**:
  - `ProcessInput()`: Collect raw inputs, map to abstract actions.
  - `FixedUpdate(fixed_delta_time)`: Deterministic physics calculations and network state replication at fixed time-steps (e.g., 50Hz / 60Hz).
  - `Update(variable_delta_time)`: Frame-rate dependent gameplay logic, animations, AI state transitions, and audio updates.
  - `Render()`: Draw frame interpolation, post-processing, and UI presentation.
- **Time Accumulator Pattern**: Use a fixed time accumulator to prevent the "spiral of death" when physics updates lag behind rendering.

### 2.2 Entity Component System (ECS) & Data-Oriented Design (DOD)
- **Entities**: Pure integer IDs (`EntityId(u64)`) representing unique game objects.
- **Components**: Plain Old Data (POD) structs containing zero logic or behavior (e.g., `Transform`, `Velocity`, `Health`, `Collider`). Stored in contiguous arrays (archetypes or sparse sets) for CPU L1/L2/L3 cache locality.
- **Systems**: Pure stateless functions operating over component queries (e.g., `MovementSystem`, `DamageSystem`, `RenderSystem`).
- **Composition over Inheritance**: Forbid deep polymorphic inheritance trees (`GameObject -> LivingEntity -> Monster -> Dragon`); use component composition instead.

### 2.3 Finite State Machines (FSM) & Hierarchical State Machines (HSM)
- **Player & AI States**: Explicit state transitions (e.g., `Idle`, `Walking`, `Jumping`, `Attacking`, `Stunned`, `Dead`).
- **State Contracts**: Every state implements explicit hooks (`OnEnter()`, `OnUpdate(dt)`, `OnExit()`, `CanTransitionTo(next_state)`).
- **Behavior Trees & Utility AI**: For complex NPC behavior, use behavior trees (Selector, Sequence, Decorator) with blackboard data contexts.

### 2.4 Frame Budgets, Memory Management & Object Pooling
- **Frame Budget Constraints**:
  - 60 FPS: 16.66ms total per frame (~4ms Input & Gameplay, ~4ms Physics & Animation, ~8ms GPU Draw/Post-Process).
  - 120 FPS: 8.33ms total per frame.
- **Zero Runtime Allocations**: Pre-allocate memory pools at level startup for high-frequency dynamic entities (bullets, particles, damage numbers, enemy spawns).
- **Garbage Collection (GC) Mitigation**: In managed runtimes (C#, Java), avoid heap allocations inside `Update()` / `FixedUpdate()` (avoid boxing, lambdas, temporary `new` objects, or LINQ queries in hot loops).

### 2.5 Spatial Partitioning & Collision Optimization
- **Spatial Data Structures**: Use Quadtrees (2D), Octrees (3D), or Spatial Hashing Grids to reduce collision detection complexity from $O(N^2)$ to $O(N \log N)$ or $O(1)$ local lookups.
- **Broadphase vs Narrowphase**: Filter candidate collisions with bounding boxes (AABB / Bounding Sphere) before executing expensive exact polygon mesh or SAT (Separating Axis Theorem) collision tests.

---

## 3. Idiomatic Anti-Patterns to Prohibit in Prompts

- ❌ Instantiating or destroying objects (`new` / `malloc` / `Instantiate` / `Destroy`) inside the per-frame `Update()` or `FixedUpdate()` loop.
- ❌ Deep class inheritance hierarchies for gameplay entities instead of data-driven component composition.
- ❌ Coupling rendering or audio code directly into physics/logic calculations.
- ❌ Using non-deterministic floating point or unscaled frames without `delta_time` multiplication.
- ❌ Performing $O(N^2)$ naive pairwise distance loops across all world entities without spatial partitioning.

---

## 4. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Are gameplay updates scaled by `delta_time` and physics updates confined to deterministic `FixedUpdate(fixed_dt)`?
- [ ] Is an Entity Component System (ECS) or flat composition model used instead of deep OOP inheritance?
- [ ] Are high-frequency entities (bullets, particles, audio instances) managed with pre-allocated object pools?
- [ ] Are heap allocations eliminated from the per-frame hot path (`Update`/`FixedUpdate`) to prevent GC spikes?
- [ ] Are collision queries optimized using spatial partitioning (Grid, Quadtree, BVH) rather than naive $O(N^2)$ checks?
- [ ] Are gameplay states modeled using formal Finite State Machines (FSM) or Behavior Trees with explicit transition guards?
```
