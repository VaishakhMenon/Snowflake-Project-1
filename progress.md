# Progress

Day-by-day checklist. Claude Code updates this at the end of every session.

## Phase 0: Vocabulary foundation (Days 0a–0b)

Before touching any code. Build the mental map.

- [ ] Draw the canonical data flow diagram by hand (sources → ingestion → storage → transformation → serving → governance/orchestration)
- [ ] For each box, list the tools that live there and which are alternatives to which
- [ ] Work through `docs/glossary.md` term by term using the "what it replaces / magic follow-up question" framing
- [ ] Be able to explain in one sentence each: warehouse, stream, task, dynamic table, Snowpipe, Iceberg, dbt, Snowpark, Cortex

## Phase 1: Core pipeline (Days 1–8)

- [ ] **Day 1** — AWS + Snowflake accounts, Terraform skeleton, RBAC theory, role hierarchy provisioned
- [ ] **Day 2** — Three ingestion paths: Snowpipe (batch), Fivetran/Airbyte (CDC), Kafka + Snowpipe Streaming (events)
- [ ] **Day 3** — dbt project: sources, staging, tests, macros, snapshots, docs
- [ ] **Day 4** — Snowpark + advanced SQL (MATCH_RECOGNIZE, recursive CTEs, window functions, QUALIFY)
- [ ] **Day 5** — Iceberg + Glue catalog + Spark + Trino, three-engine read comparison
- [ ] **Day 6** — Cortex AI/ML: sentiment, translate, summarize, forecast, search service
- [ ] **Day 7** — Snowpark Container Services: deploy Streamlit dashboard
- [ ] **Day 8** — Governance: masking, row policies, tags, secure sharing, access matrix documented

## Phase 2: Orchestration and hardening (Days 9–12)

- [ ] **Day 9** — Airflow: custom operators, XComs, dynamic task mapping, sensors, callbacks
- [ ] **Day 10** — GitHub Actions: PR dbt runs on zero-copy clones, OIDC to AWS, Terraform gates
- [ ] **Day 11** — Observability + cost: query history, warehouse sizing benchmarks, resource monitors, query tagging
- [ ] **Day 12** — Performance + operations: clustering keys, search optimization, MV vs dynamic tables, query profile reading, replication and failover groups, fail-safe vs time travel, production runbook

## Phase 3: Second project + portfolio (Days 13–17)

- [ ] **Day 13** — Pick second dataset (NYC TLC / GDELT / MIMIC-III), set up
- [ ] **Day 14** — Build slimmer medallion on new dataset with deliberate constraints
- [ ] **Day 15** — Finish second project, run end-to-end
- [ ] **Day 16** — Write it up: two READMEs, architecture diagrams, post-mortem
- [ ] **Day 17** — Mock interviews: system design, SQL whiteboarding, architecture walkthroughs

## Current status

**Last session:** (none yet)
**Next up:** Day 0a — vocabulary foundation
**Blockers:** none
