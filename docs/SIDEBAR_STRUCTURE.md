# Sidebar Structure (Phase 4)

The primary navigation in [`frontend/src/app/layout/navCatalog.ts`](../frontend/src/app/layout/navCatalog.ts) was consolidated from 31 groups (190 routes) into **15 primary SaaS groups** matching RDash's operational hierarchy:

1. **Dashboard** (`/` — Executive & Portfolio Overview)
2. **Projects** (`/projects`, `/timeline`)
3. **CRM** (`/crm`, `/contacts`, `/quotes`)
4. **Planning & Schedule** (`/schedule`, `/deadlines`)
5. **Site Management** (`/daily-diary`, `/field-reports`, `/photos`, `/measurement-book`, `/inspections`, `/punchlist`, `/safety`, `/ncr`, `/closeout`)
6. **Designs & Documents** (`/files`, `/plan-room`, `/drawing-compare`, `/rfi`, `/submittals`, `/transmittals`, `/bim`, `/dwg-takeoff`)
7. **BOQ & Estimation** (`/boq`, `/templates`, `/catalog`, `/assemblies`, `/costs`, `/changeorders`, `/variations`)
8. **Procurement** (`/procurement`, `/tenders`)
9. **Materials** (`/site-inventory`, `/reconciliation`)
10. **Vendors** (`/subcontractors`, `/portal`)
11. **Finance** (`/finance`, `/cost-control`, `/cvr`, `/portfolio/wip`, `/payment-clock`, `/tax-rates`)
12. **Tasks & Approvals** (`/tasks`, `/approval-routes`, `/inbox`)
13. **Reports & Analytics** (`/reports`, `/bi-dashboards`, `/dashboards`)
14. **AI Copilot** (`/chat`, `/advisor`, `/document-assistant`)
15. **Settings** (`/settings`, `/users`, `/integrations`, `/notifications`, `/admin/audit-log`, `/admin/legal-entities`)

## Portal Navigation Isolation
- **Client / Investor / Consultant roles:** Routed by `portalLanding.ts` to `/portal/home` with access restricted to explicitly granted projects, progress reports, BOQ/design/CO approvals, documents, and invoices.
- **Subcontractor / Supplier roles:** Routed by `portalLanding.ts` to `/portal/payments` with access restricted to assigned RFQs, POs/WOs, delivery/progress updates, payment claims, and snag resolution evidence.
