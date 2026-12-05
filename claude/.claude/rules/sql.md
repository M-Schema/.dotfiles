---
paths:
  - "**/*.sql"
---

# SQL
- ANSI SQL where portable; otherwise call out the dialect (PostgreSQL by default for academic work; SQLite for small local examples).
- Uppercase keywords (`SELECT`, `FROM`, `JOIN`, `WHERE`); snake_case for tables/columns.
- Explicit `INNER JOIN` / `LEFT JOIN` — never implicit comma-joins.
- Never `SELECT *` in production-style code; list columns explicitly.
- Format with one clause per line for any query past 3 columns.
