# Connected Business Workflows (Phase 5)

All 7 core construction workflows map to persisted PostgreSQL models and backend services:

1. **Workflow 1 — Pre-Sales to Project Setup:**  
   `Lead` (`crm`) → `Quotation` (`quote_capture` / `crm`) → `Client Approval` (`portal` / `approval_routes`) → `Project Creation` (`projects`) → `BOQ` (`boq`) → `Budget` (`finance` / `cost_control`) → `Schedule` (`schedule`).
2. **Workflow 2 — BOQ to Material Issuance:**  
   `BOQ` (`boq`) → `BOM / Assemblies` (`catalog` / `assemblies`) → `Material Requirement` (`procurement/requisition_service.py`) → `Purchase Request & Approval` (`procurement` / `approval_routes`) → `RFQ & Vendor Quotation` (`rfq_bidding` / `tenders`) → `Purchase Order` (`procurement`) → `Delivery & GRN` (`site_inventory` / `procurement/receiving.py`) → `Material Issuance` (`site_inventory`).
3. **Workflow 3 — Procurement to Payment & Project Cost:**  
   `Purchase Order` (`procurement`) → `GRN / Work Measurement` (`site_inventory` / `measurement_book`) → `Vendor Invoice` (`finance/invoice_capture_router.py`) → `Invoice Approval` (`approval_routes`) → `Payment Request & Approval` (`finance/payment_run_router.py` / `payment_release`) → `Project Cost & P&L` (`finance` / `cvr` / `cost_control`).
4. **Workflow 4 — Site Progress to Client Reporting:**  
   `Site Engineer` → `Daily Progress Update` (`daily_diary`) → `Installed Work Measurement` (`measurement_book`) → `Activity Progress & Schedule Variance` (`schedule`) → `Project Dashboard` (`dashboard`) → `Client Progress Report` (`portal/PortalProgressReportsTab.tsx`).
5. **Workflow 5 — Design Revision & Approval:**  
   `Drawing Upload` (`file_manager` / `plan_room`) → `Review` (`file_comments`) → `Revision` (`file_versions` / `drawing_compare`) → `Approval` (`file_approvals`) → `Latest Approved Drawing` available to site team.
6. **Workflow 6 — Quality Inspection & Snag Handover:**  
   `Quality Inspection` (`inspections` / `qms`) → `Snag Creation` (`punchlist`) → `Responsible Vendor Assignment` (`punchlist` / `subcontractors`) → `Resolution Evidence` (`photos` / `portal`) → `Verification` (`inspections`) → `Project Handover` (`closeout`).
7. **Workflow 7 — Change Order Impact:**  
   `Change Order` (`changeorders`) → `Cost & Schedule Impact` (`changeorders/service.py`) → `Approval` (`changeorders/router.py` + `approval_routes`) → `Revised BOQ & Budget` (`boq` / `finance`) → `Procurement & Billing Updates`.
