# Manual validation

After running the setup scripts on a fresh demo schema, execute these calls.

| Call | Expected balance | Expected transaction rows |
| --- | ---: | ---: |
| CALL EP_ExtratoConta(1, '2025-10-01'); | 1200.00 | 5 |
| CALL EP_ExtratoConta(2, '2025-10-01'); | 700.00 | 3 |
| CALL EP_ExtratoConta(1, '2025-10-15'); | 1200.00 | 2 |
| CALL EP_ExtratoConta(1, '2025-11-01'); | 1200.00 | 0 |
| CALL EP_ExtratoConta(999, '2025-10-01'); | 0.00 | 0 |

Verify descending timestamp order. The balance is independent of the date filter. The unknown-account behavior matches the academic procedure; a production system should explicitly distinguish unknown accounts from empty accounts.

To verify the limit, insert eleven additional transactions for account 1 inside a transaction, call the procedure, confirm ten rows, and roll back. Use EXPLAIN to inspect index selection; small demo tables may favor a scan.

These are expected results, not a record of executed tests.
