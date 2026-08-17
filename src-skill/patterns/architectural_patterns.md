# Architectural Patterns Catalog

## 1. Domain-Driven Design (DDD)
- **Ubiquitous Language**: Shared, unambiguous vocabulary used by both domain experts and software engineers in code (entities, methods, events).
- **Bounded Context**: Explicit linguistic and logical boundary within which a domain model applies.
- **Aggregate Root**: Cluster of domain entities and value objects treated as a single transactional unit to guarantee consistency invariants.
- **Value Object**: Immutable object defined by its attributes rather than a persistent identity (e.g., `Money(amount, currency)`).
- **Domain Event**: Immutable record of something significant that occurred in the domain (e.g., `OrderPlaced`, `PaymentFailed`).

---

## 2. Ports & Adapters (Hexagonal / Clean / Onion Architecture)
- **Domain Core (Center)**: Pure business entities and domain rules with zero dependencies on frameworks, databases, or UI.
- **Application Services (Use Cases)**: Orchestrate domain objects to fulfill business workflows.
- **Inbound / Driving Ports**: Interfaces defining how the outside world calls into the application (e.g., `OrderUseCase`, `UserQueryService`).
- **Inbound Adapters**: Controllers, CLI commands, HTTP handlers, gRPC handlers, message subscribers.
- **Outbound / Driven Ports**: Interfaces defining what the application needs from external systems (e.g., `OrderRepository`, `PaymentGateway`, `EventPublisher`).
- **Outbound Adapters**: Postgres repository implementation, Stripe client, Kafka producer.

```
       [ HTTP Controller / CLI ] (Inbound Adapter)
                   |
                   v
         [ Inbound Port / Use Case ]
                   |
         +-------------------+
         |    Domain Core    |  <-- Pure business logic, zero dependencies
         +-------------------+
                   |
         [ Outbound Port Interface ]
                   |
                   v
     [ Postgres Repository / Kafka ] (Outbound Adapter)
```

---

## 3. Modular Monolith
- Single deployable artifact structured into strictly isolated internal modules/packages.
- Cross-module communication only via explicit public interfaces or internal domain events.
- Independent database schema tables per module to allow future extraction into microservices if warranted.

---

## 4. Microservices & Distributed Topologies
- **Service Per Bounded Context**: Independent lifecycle, deployment, and data store per service.
- **Transactional Outbox Pattern**: Guarantee reliable event publishing by writing domain events to an outbox table in the same database transaction as business state mutations, then polling or tailing CDC (Debezium) to publish to Kafka/RabbitMQ.
- **CQRS (Command Query Responsibility Segregation)**: Separate read models (optimized for fast queries) from write models (optimized for domain validation and business invariants).
