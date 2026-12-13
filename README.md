# Financial Statement with MySQL

[![CI](https://github.com/matheusmartinez776/financial-statement-mysql/actions/workflows/ci.yml/badge.svg)](https://github.com/matheusmartinez776/financial-statement-mysql/actions/workflows/ci.yml)

An academic database project based on the 2025 Interdisciplinary Integrated Project in Systems Analysis and Development at Anhanguera University.

## Overview

The project models accounts and financial transactions and uses a stored procedure to retrieve the current balance and up to ten recent transactions from a specified start date.

## Technologies and concepts

- MySQL 8.0+
- Relational modeling, primary and foreign keys
- Composite index on account and transaction date
- Stored procedures and conditional aggregation

## Getting started

Run the scripts in order in MySQL Workbench or the MySQL command-line client, using a dedicated demo database.

1. `sql/01_schema.sql`
2. `sql/02_seed.sql` (run once on a fresh schema)
3. `sql/03_procedure.sql`
4. `sql/04_examples.sql`

The scripts use a dedicated database named `financial_statement_demo`. Do not run the seed script against production data.

## Example

```sql
CALL EP_ExtratoConta(1, '2025-10-01');
```

The procedure returns two result sets: the account's all-time balance and the ten most recent transactions on or after the start date. The expected balances for demo accounts 1 and 2 are 1200.00 and 700.00, respectively.

## Validation

See [manual test cases](tests/manual-tests.md). Expected results are documented; execution against a live MySQL server has not yet been verified.

## Academic provenance

Adapted from section 2.4 of the original 2025 academic report. The original Portuguese identifiers and core procedure logic are retained. The scripts were reorganized with AI assistance, demo account names anonymized, destructive database reset removed, and deterministic ordering added for tied timestamps. This is an educational demonstration, not production banking software.

## Continuous integration

GitHub Actions runs the project checks on pushes and pull requests. See the linked workflow for actual results. A configured workflow does not imply passing tests.
Positive transaction amounts are enforced on newly created schemas (MySQL 8.0.16+); existing schemas require a separate migration. CI checks balances and row counts for two demo accounts.
