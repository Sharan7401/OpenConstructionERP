# Deployment & Rollback Guide (Phase 9)

## Current Staging / Local Deployment
- **Containers:** `openconstructionerp-app-1` (`ghcr.io/datadrivenconstruction/openconstructionerp:latest`, `linux/amd64`) + `openconstructionerp-postgres-1` (`postgres:16-alpine`)
- **Frontend Bundle:** Built natively via `vite build` (`frontend/dist`) and mounted read-only at `/app/backend/app/_frontend_dist`.
- **Environment:** `.env` supplies `POSTGRES_PASSWORD`, `JWT_SECRET`, `OE_ALLOWED_ORIGINS`.
- **Scope Flag:** `OE_PRODUCT_SCOPE=rdash` (default in `scope_flags.py`).

## Rollback Plan
1. **Restore Full Module Scope:** Set `OE_PRODUCT_SCOPE=full` in `.env` and restart `openconstructionerp-app-1`.
2. **Restore Database Backup:**  
   `docker exec -i openconstructionerp-postgres-1 psql -U oe -d openestimate < openestimate_backup.sql`
3. **Revert Git Branch:** `git checkout main` and restart containers without the refactored mount.
