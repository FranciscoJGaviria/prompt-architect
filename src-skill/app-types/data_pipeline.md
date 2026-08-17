# Application Domain Catalog: Data Pipelines, ETL & Stream Processing

## 1. Domain Overview
Data engineering pipelines, ETL workflows, and streaming engines (Kafka, Flink, Spark, Airflow, dbt, DuckDB, Polars) demand strict data lineage, deterministic idempotency, schema evolution resilience, dead-letter recovery, and backfill capabilities.

---

## 2. Core Architectural & Domain Standards

### 2.1 Processing Models & Idempotency
- **Batch vs. Streaming**:
  - Batch: Deterministic slice partitioning (by date/hour `YYYY/MM/DD/HH`), atomic staging-to-production swap or upsert.
  - Streaming: Event-driven ingestion with event-time watermarking, windowing (tumbling, sliding, session), and checkpointing.
- **Idempotency & Deduplication**:
  - Every pipeline stage must be safely replayable without duplicating downstream records or corrupting aggregate totals.
  - Use deterministic record hashing / primary key deduplication and upserts (`INSERT ... ON CONFLICT DO UPDATE` or Delta Lake `MERGE`).

### 2.2 Schema Validation & Evolution
- **Contract Enforcement**: Strictly validate schemas at pipeline boundaries using Parquet, Avro, Protobuf, or Pydantic/Zod.
- **Schema Drift Management**: Support backward and forward compatibility; quarantine non-conforming or corrupted records to a Dead Letter Queue (DLQ) rather than silently dropping them or crashing the entire batch.

### 2.3 Error Handling, Retries & Dead Letter Queues (DLQ)
- **Dead Letter Queue (DLQ)**:
  - Divert failed/poison records to a DLQ containing original payload, error reason, ingestion timestamp, and processing metadata.
- **Exponential Backoff**: For external API lookups or database sinks, apply exponential backoff with jitter on transient network/rate-limit errors.
- **Circuit Breaking**: Pause consumption if downstream error rates exceed a safe threshold (e.g., > 5% of batch failing).

### 2.4 Backfills, Data Lineage & Observability
- **Historical Backfilling**: Design pipelines to parameterize execution dates (`--start-date`, `--end-date`) rather than hardcoding `datetime.now()`.
- **Data Lineage & Metadata**: Tag processed outputs with source run ID, pipeline version, input record count, dropped count, and execution duration.
- **Data Quality Assertions**: Integrate automated data assertions (Great Expectations, dbt tests, Soda) testing for nullability, uniqueness, foreign key integrity, and numeric bounds.

---

## 3. Idiomatic Anti-Patterns to Prohibit in Prompts

- ❌ Using `datetime.now()` directly inside data transformation functions, breaking backfilling and idempotency.
- ❌ Crashing an entire streaming or million-row batch pipeline due to a single malformed row instead of DLQ routing.
- ❌ Performing sequential row-by-row database queries inside a loop ($N+1$) instead of vectorized batch inserts/lookups.
- ❌ Overwriting production tables directly without atomic staging swap or transaction isolation.
- ❌ Missing checkpointing or offset commits in stream consumers, causing endless reprocessing loops upon crash restart.

---

## 4. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Is the pipeline strictly idempotent and safe for repeated historical re-runs?
- [ ] Are date/time filters parameterized rather than coupled to `now()` or system clock?
- [ ] Are malformed records routed to a Dead Letter Queue (DLQ) with error metadata instead of being silently dropped?
- [ ] Are transformations vectorized/batched to eliminate $N+1$ single-record queries?
- [ ] Is schema validation enforced at input boundaries with explicit schema drift handling?
- [ ] Are automated data quality assertions (null checks, uniqueness, value ranges) executed before marking the batch complete?
```
