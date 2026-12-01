# Database Schema & Backup Notes

- **Engine:** PostgreSQL 16 (`postgres:16-alpine`)
- **Database Name:** `openestimate`
- **Total Tables:** 1,056 tables in `public` schema (Alembic head verified: `alembic_head_matches: true`, `schema_matches_models: true`)
- **Phase 3 Policy:** Zero tables were dropped and no destructive migrations were executed. Out-of-scope modules are disabled via `backend/app/core/scope_flags.py` while preserving all schema and historical data.
- **Pre-Refactoring Backup:** Saved to `openestimate_backup.sql` (57 MB) via `pg_dump -U oe openestimate`.
