# ARKiS Construction SaaS — Platform Overview & Client Onboarding Guide

## 1. What ARKiS Construction Is
**ARKiS Construction** is a focused, multi-tenant Construction Management SaaS aligned with the **21 RDash operational modules** across three divisions, localized for **India (`INR ₹`, GST, CPWD/IS standards)** with a clean light-mode UI and mobile apps for both **Site/Operations teams** (`mobile/`) and **Clients** (`mobile_client/`).

---

## 2. What the Platform Does (3 Divisions / 21 Modules)

### Division 1 — Project & Design Management
1. **Pre-Sales / CRM:** Lead capture, customer directory, quotation builder, client sharing & approval, and 1-click lead-to-project conversion.
2. **Activity Schedule:** WBS, Gantt charts, dependencies, baselines, planned vs actual progress, and delay alerts.
3. **Design Management:** Drawing uploads (PDF/DWG/BIM viewer), version control, annotations, RFIs, approvals, and latest-approved-drawing access.
4. **BOQ & Change Orders:** BOQ editor, Excel import/export, client sharing & approval, revision history, change orders, and cost variation tracking.
5. **DPR / Progress Report:** Daily Progress Reports, site photos, manpower & material consumption logs, issues, and real-time progress dashboards.
6. **Site Survey:** Mobile-responsive site surveys, templates, measurements, photos, checklists, and observations.
7. **Snag Management:** Quality snags with photo evidence, location pins, vendor order tagging, deadlines, resolution uploads, and closure.

### Division 2 — Procurement & Finance Management
8. **Rate Contracts:** Supplier rate agreements linked to Element Master, validity terms, and rate history.
9. **Vendor Orders & Invoice:** Purchase orders, work orders, vendor invoices, GST/tax rules, payment requests, approvals, and tracking.
10. **Material Management:** Project site stores, GRN, material issue, consumption, transfers, returns, and BOQ vs consumption reconciliation.
11. **Bill of Materials (BOM):** Scope-to-material breakdown, Element Master coefficients, and procurement requirement generation.
12. **Installed Progress Tracking:** BOQ item-wise installed quantities, work measurements, certified value, billed vs installed, and cash flow.
13. **Site Expense Tracking:** Mobile expense claims, categories, receipts, approvals, and reimbursements.
14. **Purchase Requests:** Site-originated PRs, approval hierarchy, rate contract matching, and PO conversion.

### Division 3 — AI & Power Features
15. **AI Assistant:** Natural-language project queries, cost/schedule variance insights, and report summaries (human approval required for financial actions).
16. **Task Manager:** Contextual tasks linked to BOQs, drawings, POs, and snags with priorities, due dates, comments, and attachments.
17. **Approval Hierarchy:** Centralized role-based, amount-based, and multi-level approvals across PRs, POs, invoices, payments, expenses, BOQs, COs, and designs.
18. **Element Libraries:** Interactive Element Master connecting estimation, BOM, rate contracts, and procurement.
19. **Third-Party Collaborators:** Isolated Client & Vendor portals with per-resource permissions and full audit logs.
20. **Analytics:** Executive dashboards, P&L, budget vs actual, cash flow, procurement, material, and schedule variance reports with Excel/PDF export.
21. **Administration & Settings:** Multi-company/project isolation, RBAC, branding, tax/approval config, and audit trails.

---

## 3. End-to-End Client Flow (Onboarding → Execution → Closure)

```
Lead (CRM) → Quotation → Client Approval (Client Portal) → Project Created
   → BOQ & Budget + Activity Schedule
   → Drawings Approved (Design Management)
   → Procurement (BOM → PR → RFQ → PO → GRN → Material Issue)
   → Daily Site Execution (DPR, Site Survey, Installed Measurements, Snags)
   → Client Progress Reports & Change Order Approvals (Client Mobile App / Portal)
   → Running / Final Bills & Payment Tracking → Project Handover & Closure
```

---

## 4. Most-Used Modules When Onboarding & Closing a Client

| Stage | Most-Used Modules | Key Actions |
|---|---|---|
| **1. Client Onboarding** | **CRM**, **Contacts**, **BOQ & Quotations**, **Client Portal** | Create lead & client record → build & share BOQ/quote → client approves → convert lead into active project → invite client to **ARKiS Client** app/portal. |
| **2. Project Kickoff** | **Projects**, **Planning & Schedule**, **Designs & Documents**, **Tasks & Approvals** | Set budget (`INR ₹`) & milestones → upload WBS/Gantt schedule → upload & approve initial drawings → assign team & approval rules. |
| **3. Active Execution** | **DPR / Progress**, **Site Survey**, **Procurement**, **Materials**, **Finance** | Daily site logs & photos → PR/PO/GRN material flow → installed work measurements → RA bills & client-wise progress tracking. |
| **4. Client Closure & Handover** | **Snag Management**, **Change Orders**, **Finance (Final Bill)**, **Closeout** | Resolve & verify all snags with photo evidence → approve final change orders → settle final bill & retention → deliver handover dossier in Client Portal. |


## Construction Company End-to-End Workflow Mapping (India)

Every stage of an Indian residential/commercial turnkey construction company's lifecycle maps directly to ARKiS Construction modules and the **ARKiS Client** mobile app:

| Business Stage | What Happens in Practice | ARKiS Module(s) | Client App Visibility |
| :--- | :--- | :--- | :--- |
| **1. Lead & Sq-Ft Rate Estimation** | Capture client inquiry, plot size / built-up area (sq ft), package tier, and initial sq-ft rate calculation. | `CRM / Leads`, `BOQ & Rate Analysis`, `Estimation` | — (Internal until proposal) |
| **2. 2D Design, Ideation & Iterations** | Record client requirements, upload 2D floor plans/elevations, track revision rounds & client feedback. | `Documents & Drawings`, `Design Review / Submittals` | **Planning & Approvals** tabs |
| **3. BOQ, Quotation & Agreement** | Generate detailed item-wise BOQ (CPWD/IS 1200 or custom), commercial quotation PDF, and signed construction agreement. | `BOQ`, `Offers / Quotations`, `Contracts & Agreements`, `Doc Templates` | **Approvals** & **Overview** |
| **4. Milestone-Based Payment Schedule** | Define stage-wise payment milestones (e.g., Advance, Plinth, Slab, Brickwork, Plastering, Handover) and GST-compliant tax invoices (`INR ₹`). | `Contracts (Payment Schedule)`, `Finance & GST Billing`, `India Pack (GST 5%/12%/18%/28%)` | **Invoices** tab |
| **5. Daily Site Activity & Labour Tracking** | Site engineers/admin log daily DPR: who is working on site, contractor headcount, tasks completed, site photos, and blockers. | `Daily Diary (DPR)`, `Field Time`, `Site Ops` | **Daily Activity** tab (live read-only feed) |
| **6. Internal Company Tasks** | Assign internal engineering, procurement, accounts, and site supervision tasks with due dates. | `Tasks & Action Items`, `Schedules / Gantt` | — (Internal team only) |
| **7. Purchases, GST & Sub-Tenders** | Raise material POs, track vendor GST invoices, float sub-tenders to subcontractors, and compare bids/RA bills. | `Procurement & POs`, `Tendering & Subcontractors`, `Finance & GST` | — (Internal cost control) |
| **8. PDF Exports & Handover** | Export branded ARKiS PDFs for quotations, agreements, BOQs, DPRs, and GST invoices. | `Reporting & PDF Export`, `Closeout` | Downloadable from **Portal** |
