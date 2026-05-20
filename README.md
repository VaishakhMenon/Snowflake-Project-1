# Snowflake Medallion Project

A 2.5-week hands-on project for learning the modern data stack: Snowflake, dbt, Airflow, Kafka, Spark, Iceberg, Cortex, and the AWS surround.

## What this is

A medallion-architecture data platform built on the Brazilian Olist e-commerce dataset, with three ingestion paths (batch via Snowpipe, CDC via Fivetran, streaming via Kafka), dbt for transformation, governance applied throughout, and CI/CD via GitHub Actions.

Built by Saranya, May 19 – June 4, 2026.

## How to use this repo

If you are Claude Code, read `CLAUDE.md` first. It is the operating manual.

If you are a human, read in this order:
1. `docs/progress.md` — where the project currently is
2. `docs/architecture.md` — the design and why
3. `docs/journal/` — daily build log
4. `docs/glossary.md` — vocabulary

## Stack

- **Cloud:** AWS (S3, IAM)
- **Warehouse:** Snowflake
- **Ingestion:** Snowpipe, Snowpipe Streaming, Fivetran/Airbyte, Kafka
- **Transformation:** dbt, Snowpark (Python)
- **Orchestration:** Apache Airflow
- **Open formats:** Apache Iceberg with AWS Glue catalog
- **Query engines:** Snowflake, Spark, Trino
- **AI/ML:** Snowflake Cortex
- **Apps:** Snowpark Container Services (Streamlit)
- **IaC:** Terraform
- **CI/CD:** GitHub Actions

## Status

In progress.
