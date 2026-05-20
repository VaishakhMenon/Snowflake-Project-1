# Day 1 — Foundation

**Goal:** End the day with a working Snowflake account, AWS S3 bucket, a Terraform skeleton that provisions databases and roles, and a clear understanding of the role hierarchy.

**Time:** Roughly one full day. Do not rush. The RBAC theory is the most important thing on this list — getting it right today saves a week of pain later.

---

## Morning: Accounts and theory (2–3 hours)

### Task 1: Snowflake trial account
- Sign up at https://signup.snowflake.com
- Choose **Enterprise edition**, **AWS** cloud, region nearest to you
- Note the account identifier — write it in `docs/journal/2026-05-19.md`
- Log in and find: the worksheet UI, the role switcher (top right), the warehouse selector

### Task 2: AWS account
- If you don't have one, sign up for AWS free tier
- Create an IAM user with programmatic access (do **not** use root credentials)
- Install AWS CLI locally and run `aws configure`
- Create an S3 bucket: `olist-raw-<your-initials>-2026`

### Task 3: RBAC theory (this is the important one)

Before writing any Terraform, read these and discuss with Claude:

- Snowflake docs: [Access control overview](https://docs.snowflake.com/en/user-guide/security-access-control-overview)
- Snowflake docs: [Role hierarchy](https://docs.snowflake.com/en/user-guide/security-access-control-overview#role-hierarchy)

Then explain back to Claude, in your own words:

1. What is the difference between a **functional role** and an **access role**?
2. Why do most teams build a two-layer hierarchy instead of granting privileges directly to users?
3. What does `USE ROLE` actually do?
4. What's the difference between `OWNERSHIP` and `USAGE` privileges?

Do not move on until you can answer these without looking. Claude will not let you.

---

## Afternoon: Terraform skeleton (3–4 hours)

### Task 4: Repo and tooling
- Create a new GitHub repo: `snowflake-medallion-project`
- Clone locally
- Drop this `CLAUDE.md` and `docs/` folder into the root
- Install Terraform locally (`brew install terraform` or equivalent)
- Install the Snowflake provider authentication: create a service user in Snowflake (`TERRAFORM_SVC`) with `ACCOUNTADMIN` role, RSA key-pair auth (not password)

### Task 5: Provision databases and warehouses

Write `terraform/main.tf` with:

- Three databases: `RAW`, `STAGING`, `ANALYTICS`
- Two warehouses:
  - `WH_DEV_XS` — single cluster, XS, auto-suspend 60s
  - `WH_PROD_XS` — multi-cluster (min 1, max 3), XS, auto-suspend 60s

Run `terraform plan`, read every line of the plan output before running `terraform apply`. If you don't understand a line, stop and ask.

### Task 6: Provision roles

Write `terraform/roles.tf` with this hierarchy:

```
ACCOUNTADMIN
   └── SYSADMIN
         └── DATA_ENGINEER (functional)
               ├── RAW_RW (access role: read+write on RAW)
               ├── STAGING_RW (access role)
               └── ANALYTICS_RW (access role)
         └── ANALYST (functional)
               ├── STAGING_R (access role: read on STAGING)
               └── ANALYTICS_R (access role)
         └── MARKETING_VIEWER (functional)
               └── ANALYTICS_MARKETING_R (access role)
```

Grant access roles to functional roles, grant functional roles to users. **Never grant access roles to users directly.** That's the discipline.

### Task 7: Upload Olist data to S3
- Download Olist dataset from Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
- Upload the 9 CSVs to `s3://olist-raw-<initials>-2026/olist/`
- Verify with `aws s3 ls`

---

## End of day

### Validation checklist
- [ ] Can log into Snowflake and switch between `ACCOUNTADMIN`, `DATA_ENGINEER`, `ANALYST` roles
- [ ] Can run `SHOW WAREHOUSES;` and see both warehouses
- [ ] Can run `SHOW DATABASES;` and see RAW, STAGING, ANALYTICS
- [ ] Can run `SHOW GRANTS TO ROLE DATA_ENGINEER;` and read the output
- [ ] Olist CSVs are in S3
- [ ] `terraform plan` shows no drift
- [ ] All Terraform code is committed and pushed

### Journal entry
Write `docs/journal/2026-05-19.md` (today's date) with:
- **What I built:** (in your own words)
- **What broke:** (every error you hit and what fixed it)
- **What I'd do differently:** (if you started over)
- **Terms I didn't fully follow:** (and what they mean now)

### What's next
Day 2 is the three ingestion paths. Tomorrow Claude will help you set up Snowpipe, Fivetran, and Kafka. Get a good night's sleep — Day 2 is a heavy one.
