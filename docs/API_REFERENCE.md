# API Reference Overview

- **Base URL:** `/api/v1` (OpenAPI schema served at `/api/openapi.json` when enabled)
- **Health Endpoint:** `GET /api/health` — reports `status`, `version`, `modules_discovered`, `modules_enabled`, `modules_loaded`, `database`, `alembic_head_matches`, and `frontend_dist_present`.
- **Retained Core Route Groups (205 active modules):**
  - `/api/v1/auth`, `/api/v1/users`, `/api/v1/admin`
  - `/api/v1/projects`, `/api/v1/crm`, `/api/v1/contacts`
  - `/api/v1/boq`, `/api/v1/catalog`, `/api/v1/assemblies`, `/api/v1/changeorders`, `/api/v1/variations`
  - `/api/v1/schedule`, `/api/v1/deadlines`, `/api/v1/tasks`, `/api/v1/approval-routes`
  - `/api/v1/daily-diary`, `/api/v1/fieldreports`, `/api/v1/photos`, `/api/v1/inspections`, `/api/v1/punchlist`, `/api/v1/safety`, `/api/v1/ncr`, `/api/v1/closeout`, `/api/v1/measurement-book`
  - `/api/v1/files`, `/api/v1/plan-room`, `/api/v1/drawing-compare`, `/api/v1/rfi`, `/api/v1/submittals`, `/api/v1/transmittals`
  - `/api/v1/procurement`, `/api/v1/tenders`, `/api/v1/site-inventory`, `/api/v1/reconciliation`, `/api/v1/subcontractors`
  - `/api/v1/finance`, `/api/v1/cost-control`, `/api/v1/cvr`, `/api/v1/payment-release`
  - `/api/v1/portal` (Client & Vendor portal endpoints)
  - `/api/v1/reports`, `/api/v1/bi-dashboards`, `/api/v1/chat` (AI Copilot)
- **Disabled Endpoints (56 modules):** Unmounted at startup when `OE_PRODUCT_SCOPE=rdash` (default).
