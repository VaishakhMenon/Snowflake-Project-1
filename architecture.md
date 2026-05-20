# Architecture

The decisions made and why. Saranya updates this as she goes. Claude prompts but does not fill it in for her — articulating the decision is the learning.

## Project shape

Medallion architecture (bronze/silver/gold) on Snowflake, with three ingestion paths feeding the bronze layer.

```
                              SOURCES
                                 │
        ┌────────────────────────┼────────────────────────┐
        │                        │                        │
   Olist CSVs               Postgres                  Clickstream
   (S3 batch)               (CDC source)              (Kafka events)
        │                        │                        │
        ▼                        ▼                        ▼
    Snowpipe              Fivetran / Airbyte      Snowpipe Streaming
        │                        │                        │
        └────────────────────────┼────────────────────────┘
                                 ▼
                          RAW (bronze)
                                 │
                          dbt staging
                                 │
                                 ▼
                       STAGING (silver)
                                 │
                          dbt marts
                                 │
                                 ▼
                       ANALYTICS (gold)
                                 │
        ┌────────────────────────┼────────────────────────┐
        │                        │                        │
   Streamlit               Cortex AI/ML               External BI
   (SPCS)                  (sentiment,                (shared via
                            forecast)                  secure share)
```

## Decisions

### Why medallion?
- (Saranya: write your reasoning here after Day 1)

### Why Olist as the primary dataset?
- (Saranya: write your reasoning here)

### Why three ingestion paths instead of one?
- (Saranya: write your reasoning here)

### Why dbt for transformation instead of Snowpark or stored procedures?
- (To be answered on Day 3)

### Why Iceberg if Snowflake-native tables work?
- (To be answered on Day 5)

### Why Airflow if Snowflake Tasks exist?
- (To be answered on Day 9)
