# Security Architecture & License Compliance (Phase 6)

1. **Authentication & Session Security:** JWT-based auth with environment-supplied `JWT_SECRET` (never hardcoded).
2. **Multi-Tenant & Role Isolation:** Organization/tenant boundaries enforced server-side across routers; RBAC roles (`admin`, `manager`, `editor`, `viewer`) + portal-specific roles (`client`, `subcontractor`, `supplier`, `investor`, `consultant`).
3. **Portal Data Isolation:** External portal users have zero access until explicit per-resource `AccessRule` grants are created in `portal/router.py`; every view, download, and signature is audit-logged with IP and timestamp.
4. **AI Copilot Guardrails:** AI endpoints respect user RBAC and tenant boundaries and must not auto-approve payments, purchase orders, or financial transactions without explicit human confirmation.
5. **Upstream License Compliance (AGPL-3.0):** `LICENSE`, `NOTICE`, `COPYRIGHT`, and upstream copyright headers are preserved intact. Commercial SaaS operators must comply with AGPL-3.0 network-source disclosure obligations or obtain a commercial license from DataDrivenConstruction.
