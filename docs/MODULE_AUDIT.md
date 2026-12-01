# Module Audit — OpenConstructionERP to RDash Parity

- **Total Backend Modules Discovered:** 261
- **Frontend Feature Directories:** 254 (`frontend/src/features/`)
- **Frontend Modules:** 28 (`frontend/src/modules/`)
- **Navigation Routes (`navCatalog.ts`):** 191
- **PostgreSQL Tables (`openestimate`):** 1,056

## Summary Counts

| Classification | Count | Action |
|---|---:|---|
| **KEEP** | 102 | Retain as core RDash-parity capability |
| **MODIFY** | 75 | Simplify, connect workflows, enforce RBAC/tenant isolation |
| **MERGE** | 28 | Consolidate into primary domain modules & project tabs |
| **DISABLE** | 56 | Disable in nav, routes & module flags (no destructive DB drop) |
| **REMOVE** | 0 | Physical removal deferred until dependency audit & approval |

## Complete Backend Module Inventory (261 Modules)

| Module Dir | Module ID | Display Name | Category | Classification | Dependencies | Notes |
|---|---|---|---|---|---|---|
| `accommodation` | `oe_accommodation` | Accommodation | `business` | **DISABLE** | oe_projects, oe_contacts | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `accounting_sync` | `oe_accounting_sync` | Accounting Sync | `business` | **KEEP** | oe_projects, oe_finance | Core RDash-parity operational module |
| `admin` | `oe_admin` | Admin | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `ai` | `oe_ai` | AI Estimation | `core` | **MODIFY** | oe_boq, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `ai_agents` | `oe_ai_agents` | AI Agents | `core` | **MODIFY** | oe_ai, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `ai_estimator` | `oe_ai_estimator` | AI Estimate Builder | `core` | **MODIFY** | oe_users, oe_projects, oe_costs, oe_boq, oe_match_elements, oe_ai, oe_ai_agents | Retain and align with RDash scope / workflow integration / tenant isolation |
| `allowances` | `oe_allowances` | Allowances & Contingency | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `approval_routes` | `oe_approval_routes` | Approval Routes | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `architecture_map` | `oe_architecture_map` | Architecture Map | `developer_tools` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `asia_pac_pack` | `oe_asia_pac_pack` | Regional Pack - Asia-Pacific | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `assemblies` | `oe_assemblies` | Assemblies & Calculations | `core` | **KEEP** | oe_costs, oe_fx | Core RDash-parity operational module |
| `assets` | `oe_assets` | Asset Operations | `core` | **DISABLE** | oe_users, oe_projects, oe_bim_hub | Unclassified / review before enabling |
| `authority_submission` | `oe_authority_submission` | Authority Submission Factory | `core` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `backup` | `oe_backup` | Backup & Restore | `core` | **KEEP** | — | Core RDash-parity operational module |
| `bcf` | `oe_bcf` | BCF Issues & Viewpoints | `core` | **DISABLE** | oe_projects, oe_users | Unclassified / review before enabling |
| `bi_dashboards` | `oe_bi_dashboards` | BI Dashboards & Reporting | `extension` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `bi_feed` | `oe_bi_feed` | Data feeds | `integration` | **MERGE** | oe_users, oe_projects | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `bid_day` | `oe_bid_day` | Bid Day | `business` | **MODIFY** | oe_projects, oe_tendering, oe_bid_management | Retain and align with RDash scope / workflow integration / tenant isolation |
| `bid_management` | `oe_bid_management` | Subcontract Packages | `business` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `bid_no_bid` | `oe_bid_no_bid` | Bid / No-Bid | `business` | **MODIFY** | oe_projects, oe_tendering, oe_win_loss | Retain and align with RDash scope / workflow integration / tenant isolation |
| `bim_hub` | `oe_bim_hub` | BIM Hub | `core` | **KEEP** | oe_users, oe_projects, oe_boq | Core RDash-parity operational module |
| `bim_requirements` | `oe_bim_requirements` | BIM Requirements | `core` | **MERGE** | oe_users, oe_projects | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `bimlv` | `oe_bimlv` | BIM-LV Container | `core` | **MERGE** | oe_boq, oe_bim_hub | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `boq` | `oe_boq` | Bill of Quantities | `core` | **KEEP** | oe_projects, oe_measurement, oe_price_breakdown | Core RDash-parity operational module |
| `cad` | `oe_cad` | CAD Import | `extension` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `capital_plan` | `oe_capital_plan` | Capital Plan | `business` | **MODIFY** | oe_users, oe_projects, oe_portfolio | Retain and align with RDash scope / workflow integration / tenant isolation |
| `carbon` | `oe_carbon` | Carbon & Sustainability | `business` | **DISABLE** | oe_users, oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `cases` | `oe_cases` | Cases | `core` | **DISABLE** | oe_projects, oe_users | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `catalog` | `oe_catalog` | Product & Resource Catalog | `core` | **KEEP** | oe_costs | Core RDash-parity operational module |
| `cde` | `oe_cde` | Common Data Environment (ISO 19650) | `core` | **MERGE** | oe_users, oe_projects, oe_documents | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `central_purchasing` | `oe_central_purchasing` | Central Purchasing | `business` | **MODIFY** | oe_users, oe_projects, oe_contracts, oe_procurement, oe_costmodel, oe_legal_entities | Retain and align with RDash scope / workflow integration / tenant isolation |
| `certified_payroll` | `oe_certified_payroll` | Certified Payroll | `compliance` | **DISABLE** | oe_payroll, oe_projects, oe_resources | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `change_intelligence` | `oe_change_intelligence` | Change Intelligence | `controls` | **MERGE** | oe_users, oe_projects, oe_changeorders, oe_variations, oe_moc, oe_contracts, oe_correspondence, oe_notifications, oe_meetings, oe_risk, oe_rfi, oe_submittals | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `changeorders` | `oe_changeorders` | Change Orders | `core` | **KEEP** | oe_projects, oe_boq | Core RDash-parity operational module |
| `china_pack` | `oe_china_pack` | Regional Pack - China | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `claims_evidence` | `oe_claims_evidence` | Claims Evidence | `controls` | **MERGE** | oe_users, oe_projects, oe_timeline, oe_changeorders, oe_variations, oe_moc | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `clash` | `oe_clash` | Clash Detection | `core` | **DISABLE** | oe_projects, oe_users, oe_bim_hub, oe_bcf | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `clash_ai_triage` | `oe_clash_ai_triage` | Clash AI Triage | `core` | **DISABLE** | oe_clash, oe_projects, oe_ai | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `clash_cost_impact` | `oe_clash_cost_impact` | Clash Cost Impact | `core` | **DISABLE** | oe_clash, oe_boq, oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `client_errors` | `oe_client_errors` | Client Error Sink | `infra` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `closeout` | `oe_closeout` | Handover & Closeout | `core` | **KEEP** | oe_users, oe_projects, oe_documents | Core RDash-parity operational module |
| `collaboration` | `oe_collaboration` | Comments & Viewpoints | `core` | **KEEP** | oe_users | Core RDash-parity operational module |
| `collaboration_locks` | `oe_collaboration_locks` | Real-time collaboration locks | `core` | **KEEP** | oe_users | Core RDash-parity operational module |
| `commissioning` | `oe_commissioning` | Commissioning (Cx) | `business` | **MERGE** | oe_projects, oe_users | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `commitment_release` | `oe_commitment_release` | Commitment release | `core` | **KEEP** | oe_users, oe_projects, oe_approval_routes, oe_project_governance, oe_costmodel | Core RDash-parity operational module |
| `compliance` | `oe_compliance` | Compliance DSL | `core` | **MODIFY** | oe_users | Retain and align with RDash scope / workflow integration / tenant isolation |
| `compliance_ai` | `oe_compliance_ai` | Compliance AI | `core` | **MODIFY** | oe_users, oe_projects, oe_dashboards | Retain and align with RDash scope / workflow integration / tenant isolation |
| `compliance_docs` | `oe_compliance_docs` | Compliance Documents | `core` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `condition` | `oe_condition` | Condition & Maintenance Plan | `core` | **DISABLE** | oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `connectors` | `oe_connectors` | Document Connectors | `core` | **MERGE** | oe_users, oe_projects, oe_documents | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `construction_control` | `oe_construction_control` | Construction Control | `core` | **MODIFY** | oe_users, oe_projects, oe_bim_hub, oe_ncr | Retain and align with RDash scope / workflow integration / tenant isolation |
| `contacts` | `oe_contacts` | Contacts Directory | `core` | **KEEP** | oe_users | Core RDash-parity operational module |
| `contracts` | `oe_contracts` | Contract Types Engine | `business` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `coordination_hub` | `oe_coordination_hub` | Coordination Hub | `core` | **MODIFY** | oe_projects, oe_users | Retain and align with RDash scope / workflow integration / tenant isolation |
| `correspondence` | `oe_correspondence` | Correspondence | `core` | **KEEP** | oe_users, oe_projects, oe_contacts | Core RDash-parity operational module |
| `cost_benchmarks` | `oe_cost_benchmarks` | Past project benchmarks | `estimation` | **MODIFY** | oe_projects, oe_boq, oe_price_index, oe_fx | Retain and align with RDash scope / workflow integration / tenant isolation |
| `cost_explorer` | `oe_cost_explorer` | Cost Explorer | `business` | **MODIFY** | oe_costs, oe_catalog | Retain and align with RDash scope / workflow integration / tenant isolation |
| `cost_match` | `oe_cost_match` | Cost Match | `core` | **MODIFY** | oe_users, oe_projects, oe_costs, oe_dashboards | Retain and align with RDash scope / workflow integration / tenant isolation |
| `cost_plan` | `oe_cost_plan` | Elemental Cost Plan | `business` | **KEEP** | oe_boq, oe_projects | Core RDash-parity operational module |
| `cost_recovery` | `oe_cost_recovery` | Cost Recovery | `controls` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `costmodel` | `oe_costmodel` | 5D Cost Model | `core` | **KEEP** | oe_projects, oe_boq | Core RDash-parity operational module |
| `costs` | `oe_costs` | Cost Database | `core` | **KEEP** | — | Core RDash-parity operational module |
| `credentials` | `oe_credentials` | Credentials Registry | `core` | **MERGE** | oe_users, oe_projects | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `crm` | `oe_crm` | CRM Sales Pipeline | `business` | **KEEP** | oe_users | Core RDash-parity operational module |
| `cutting` | `oe_cutting` | Cutting Optimisation | `business` | **DISABLE** | oe_users, oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `cvr` | `oe_cvr` | Cost-Value Reconciliation & Cashflow | `business` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `dach_pack` | `oe_dach_pack` | Regional Pack - DACH (DE/AT/CH) | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `daily_diary` | `oe_daily_diary` | Daily Site Diary | `business` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `dashboard` | `oe_dashboard` | Dashboard Rollup | `core` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `dashboards` | `oe_dashboards` | Dashboards | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `dataflow` | `oe_dataflow` | Data paths | `core` | **MERGE** | oe_projects | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `deadlines` | `oe_deadlines` | Deadlines | `core` | **KEEP** | oe_users, oe_projects, oe_notifications | Core RDash-parity operational module |
| `defects_liability` | `oe_defects_liability` | Defects Liability Register | `business` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `delivery_model` | `oe_delivery_model` | Delivery model | `core` | **MERGE** | oe_users, oe_projects, oe_project_governance, oe_risk, oe_contracts | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `design` | `oe_design` | Design | `integration` | **MERGE** | oe_projects, oe_bim_hub, oe_boq, oe_collaboration_locks | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `design_management` | `oe_design_management` | Design management | `core` | **KEEP** | oe_users, oe_projects, oe_cde, oe_transmittals, oe_file_distribution, oe_review_authority, oe_approval_routes, oe_project_governance | Core RDash-parity operational module |
| `design_options` | `oe_design_options` | Design Options | `core` | **MERGE** | oe_projects, oe_boq | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `dispatch` | `oe_dispatch` | Dispatch board | `business` | **MODIFY** | oe_projects, oe_resources, oe_equipment | Retain and align with RDash scope / workflow integration / tenant isolation |
| `doc_assistant` | `oe_doc_assistant` | Document Assistant | `core` | **MODIFY** | oe_users, oe_projects, oe_documents, oe_file_search, oe_rfi | Retain and align with RDash scope / workflow integration / tenant isolation |
| `doc_templates` | `oe_doc_templates` | Documents & templates | `core` | **MODIFY** | oe_users | Retain and align with RDash scope / workflow integration / tenant isolation |
| `documents` | `oe_documents` | Documents | `core` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `drawing_compare` | `oe_drawing_compare` | Drawing Revision Compare | `extension` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `dwg_takeoff` | `oe_dwg_takeoff` | DWG Takeoff | `extension` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `eac` | `oe_eac` | EAC v2 Engine | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `economics` | `oe_economics` | Economics | `business` | **DISABLE** | oe_users, oe_projects, oe_project_governance, oe_boq, oe_costmodel | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `einvoice` | `oe_einvoice` | E-invoice | `core` | **MODIFY** | — | Retain and align with RDash scope / workflow integration / tenant isolation |
| `einvoice_clearance` | `oe_einvoice_clearance` | E-invoice clearance | `core` | **MODIFY** | oe_finance, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `einvoice_eta` | `oe_einvoice_eta` | Egypt ETA e-invoicing | `integration` | **MODIFY** | oe_einvoice_clearance | Retain and align with RDash scope / workflow integration / tenant isolation |
| `einvoice_ksef` | `oe_einvoice_ksef` | Poland KSeF e-invoicing | `integration` | **MODIFY** | oe_einvoice_clearance | Retain and align with RDash scope / workflow integration / tenant isolation |
| `einvoice_zatca` | `oe_einvoice_zatca` | Saudi Arabia ZATCA e-invoicing | `integration` | **MODIFY** | oe_einvoice_clearance | Retain and align with RDash scope / workflow integration / tenant isolation |
| `engineering_brief` | `oe_engineering_brief` | Engineering brief | `core` | **DISABLE** | oe_users, oe_projects, oe_project_governance, oe_requirements, oe_schedule | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `enterprise_workflows` | `oe_enterprise_workflows` | Enterprise Workflows | `enterprise` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `equipment` | `oe_equipment` | Equipment & Fleet Management | `business` | **DISABLE** | oe_users, oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `erp_chat` | `oe_erp_chat` | ERP Chat | `core` | **KEEP** | oe_ai, oe_projects | Core RDash-parity operational module |
| `esg` | `oe_esg` | ESG Site Performance | `business` | **DISABLE** | oe_users, oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `estimate_archive` | `oe_estimate_archive` | Sealed Estimates | `business` | **MODIFY** | oe_users, oe_projects, oe_boq, oe_contracts, oe_documents, oe_signing, oe_variations | Retain and align with RDash scope / workflow integration / tenant isolation |
| `estimate_basis` | `oe_estimate_basis` | Basis of Estimate | `business` | **MODIFY** | oe_boq, oe_projects, oe_allowances, oe_preliminaries, oe_costs | Retain and align with RDash scope / workflow integration / tenant isolation |
| `estimate_checks` | `oe_estimate_checks` | Estimate Check | `estimation` | **MODIFY** | oe_projects, oe_boq | Retain and align with RDash scope / workflow integration / tenant isolation |
| `estimate_rollup` | `oe_estimate_rollup` | Estimate Rollup | `business` | **MODIFY** | oe_boq, oe_projects, oe_preliminaries, oe_allowances | Retain and align with RDash scope / workflow integration / tenant isolation |
| `field_diary` | `oe_field_diary` | Field Diary | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `field_time` | `oe_field_time` | Field Time | `business` | **MODIFY** | oe_projects, oe_resources, oe_equipment, oe_variations, oe_field_diary | Retain and align with RDash scope / workflow integration / tenant isolation |
| `fieldreports` | `oe_fieldreports` | Field Reports | `core` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `file_approvals` | `oe_file_approvals` | File Approvals | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `file_comments` | `oe_file_comments` | File Comments | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `file_distribution` | `oe_file_distribution` | File Distribution | `core` | **KEEP** | oe_projects, oe_users, oe_documents | Core RDash-parity operational module |
| `file_favorites` | `oe_file_favorites` | File Favourites | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `file_references` | `oe_file_references` | File References | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `file_saved_views` | `oe_file_saved_views` | File Saved Views | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `file_search` | `oe_file_search` | File Search | `core` | **KEEP** | oe_projects, oe_documents | Core RDash-parity operational module |
| `file_tags` | `oe_file_tags` | File Tags | `core` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `file_transmittals` | `oe_file_transmittals` | File Transmittals | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `file_trash` | `oe_file_trash` | Recycle Bin | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `file_versions` | `oe_file_versions` | File Versioning | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `finance` | `oe_finance` | Finance | `core` | **KEEP** | oe_users, oe_projects, oe_contacts | Core RDash-parity operational module |
| `forms` | `oe_forms` | Forms & Checklists | `business` | **MODIFY** | oe_projects, oe_users | Retain and align with RDash scope / workflow integration / tenant isolation |
| `formwork` | `oe_formwork` | Formwork | `estimation` | **DISABLE** | oe_projects, oe_boq | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `framework_agreements` | `oe_framework_agreements` | Framework Agreements | `business` | **KEEP** | oe_users, oe_projects, oe_contracts, oe_variations, oe_price_index | Core RDash-parity operational module |
| `full_evm` | `oe_full_evm` | Full EVM | `enterprise` | **MODIFY** | oe_finance, oe_eac, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `funding` | `oe_funding` | Public Funding & Grants | `business` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `fx` | `oe_fx` | Currency / FX | `core` | **MODIFY** | oe_costs | Retain and align with RDash scope / workflow integration / tenant isolation |
| `geo_hub` | `oe_geo_hub` | Geo Hub | `core` | **DISABLE** | oe_users, oe_projects, oe_bim_hub, oe_property_dev, oe_uploads | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `global_presence` | `oe_global_presence` | Global Presence | `core` | **MERGE** | oe_users | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `guarantees` | `oe_guarantees` | Guarantees and Bonds | `business` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `haul_tickets` | `oe_haul_tickets` | Haul Tickets | `field` | **DISABLE** | oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `hse_advanced` | `oe_hse_advanced` | HSE Advanced | `business` | **MERGE** | oe_users, oe_projects | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `hse_frame` | `oe_hse_frame` | HSE frame | `core` | **KEEP** | oe_users, oe_projects, oe_project_governance | Core RDash-parity operational module |
| `i18n_foundation` | `oe_i18n_foundation` | Internationalization Foundation | `core` | **KEEP** | oe_users | Core RDash-parity operational module |
| `inbound_capture` | `oe_inbound_capture` | Inbound Capture Gateway | `integration` | **MODIFY** | oe_correspondence, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `inbound_email` | `oe_inbound_email` | Inbound Email | `controls` | **MODIFY** | oe_users | Retain and align with RDash scope / workflow integration / tenant isolation |
| `india_pack` | `oe_india_pack` | Regional Pack - India | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `inspections` | `oe_inspections` | Quality Inspections | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `integrations` | `oe_integrations` | Integrations | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `interface_management` | `oe_interface_management` | Interface Register | `business` | **MODIFY** | oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `jobs` | `oe_jobs` | Background Jobs | `core` | **KEEP** | — | Core RDash-parity operational module |
| `labor_rates` | `oe_labor_rates` | Labor & Crew Rates | `core` | **MERGE** | oe_users | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `land_parcels` | `oe_land_parcels` | Land & Parcels | `core` | **DISABLE** | oe_projects, oe_survey_core | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `latam_pack` | `oe_latam_pack` | Regional Pack - Latin America | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `leasing` | `oe_leasing` | Leasing | `business` | **DISABLE** | oe_projects, oe_contacts, oe_finance | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `legal_entities` | `oe_legal_entities` | Legal Entities | `core` | **MODIFY** | — | Retain and align with RDash scope / workflow integration / tenant isolation |
| `lessons_learned` | `oe_lessons_learned` | Lessons Learned | `business` | **MERGE** | oe_projects | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `letter_templates` | `oe_letter_templates` | Letter Templates | `core` | **MODIFY** | oe_projects, oe_users | Retain and align with RDash scope / workflow integration / tenant isolation |
| `list_views` | `oe_list_views` | List Views | `core` | **KEEP** | oe_users | Core RDash-parity operational module |
| `markups` | `oe_markups` | Markups & Annotations | `core` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `match` | `oe_match` | Element Match | `core` | **MODIFY** | oe_users, oe_projects, oe_costs | Retain and align with RDash scope / workflow integration / tenant isolation |
| `match_elements` | `oe_match_elements` | CAD-BIM Match → Cost | `core` | **MODIFY** | oe_users, oe_projects, oe_costs, oe_boq, oe_bim_hub | Retain and align with RDash scope / workflow integration / tenant isolation |
| `mcp` | `oe_mcp` | MCP server | `integration` | **MERGE** | oe_users, oe_projects, oe_erp_chat | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `measurement` | `oe_measurement` | Measurement | `core` | **KEEP** | — | Core RDash-parity operational module |
| `measurement_book` | `oe_measurement_book` | Measurement Book | `business` | **KEEP** | oe_projects, oe_boq, oe_progress | Core RDash-parity operational module |
| `meetings` | `oe_meetings` | Meetings | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `methodology` | `oe_methodology` | Estimating Methodologies | `core` | **DISABLE** | oe_projects, oe_boq | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `mexico_pack` | `oe_mexico_pack` | Regional Pack - Mexico | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `middle_east_pack` | `oe_middle_east_pack` | Regional Pack - Middle East & GCC | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `mine_survey` | `oe_mine_survey` | Mine Survey | `core` | **DISABLE** | oe_survey_core, oe_surfaces_volumes | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `moc` | `oe_moc` | Management of Change | `project_controls` | **MODIFY** | oe_projects, oe_variations, oe_changeorders | Retain and align with RDash scope / workflow integration / tenant isolation |
| `module_builder` | `oe_module_builder` | Module Builder | `core` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `monitoring` | `oe_monitoring` | Deformation Monitoring | `core` | **MERGE** | oe_projects, oe_survey_core | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `ncr` | `oe_ncr` | Non-Conformance Reports | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `norm_expansion` | `oe_norm_expansion` | Production-Norm Expansion | `core` | **MERGE** | — | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `norm_pricing` | `oe_norm_pricing` | Norm Pricing | `core` | **MERGE** | oe_projects, oe_boq | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `notifications` | `oe_notifications` | Notifications | `core` | **KEEP** | oe_users | Core RDash-parity operational module |
| `offers` | `oe_offers` | Customer offers | `business` | **KEEP** | oe_boq, oe_projects, oe_contacts | Core RDash-parity operational module |
| `onboarding` | `oe_onboarding` | Onboarding | `core` | **KEEP** | oe_users, oe_costs, oe_projects | Core RDash-parity operational module |
| `opencde_api` | `oe_opencde_api` | OpenCDE API | `core` | **MERGE** | oe_users, oe_projects, oe_collaboration | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `owner_schedule` | `oe_owner_schedule` | Owner Bid Schedule | `estimation` | **MODIFY** | oe_projects, oe_boq | Retain and align with RDash scope / workflow integration / tenant isolation |
| `payment_clock` | `oe_payment_clock` | Payment Clock | `regional` | **MODIFY** | oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `payment_release` | `oe_payment_release` | Payment Release | `core` | **KEEP** | oe_projects, oe_contracts, oe_finance, oe_costmodel | Core RDash-parity operational module |
| `payroll` | `oe_payroll` | Payroll | `core` | **DISABLE** | oe_projects, oe_fieldreports, oe_resources | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `permits` | `oe_permits` | Authority permits | `core` | **MODIFY** | oe_users, oe_projects, oe_approval_routes, oe_project_governance, oe_schedule | Retain and align with RDash scope / workflow integration / tenant isolation |
| `phonelog` | `oe_phonelog` | Phone Log | `core` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `photos` | `oe_photos` | Photos | `field` | **KEEP** | oe_projects, oe_documents, oe_file_tags | Core RDash-parity operational module |
| `pipelines` | `oe_pipelines` | Pipeline Builder | `core` | **DISABLE** | oe_users, oe_projects, oe_validation | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `plan_room` | `oe_plan_room` | Plan Room | `business` | **KEEP** | oe_projects, oe_users, oe_documents | Core RDash-parity operational module |
| `plant_register` | `oe_plant_register` | Plant register | `core` | **DISABLE** | oe_users, oe_projects, oe_approval_routes, oe_project_governance, oe_site_logistics | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `pointcloud` | `oe_pointcloud` | Point Cloud / Reality Capture | `core` | **DISABLE** | oe_projects, oe_bim_hub, oe_geo_hub, oe_uploads, oe_takeoff, oe_costs | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `portal` | `oe_portal` | Client & Partner Portal | `business` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `portfolio` | `oe_portfolio` | Portfolio | `business` | **MODIFY** | oe_users, oe_projects, oe_schedule_advanced | Retain and align with RDash scope / workflow integration / tenant isolation |
| `postcalc` | `oe_postcalc` | Post-calculation | `business` | **MERGE** | oe_boq, oe_costmodel | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `prefab` | `oe_prefab` | Off-site / Prefab / DfMA | `business` | **DISABLE** | oe_users, oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `preliminaries` | `oe_preliminaries` | Preliminaries | `core` | **MODIFY** | oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `price_breakdown` | `oe_price_breakdown` | Price Breakdown | `core` | **KEEP** | — | Core RDash-parity operational module |
| `price_index` | `oe_price_index` | Price Index Adjustment | `core` | **MODIFY** | oe_costs | Retain and align with RDash scope / workflow integration / tenant isolation |
| `procurement` | `oe_procurement` | Procurement | `core` | **KEEP** | oe_users, oe_projects, oe_contacts | Core RDash-parity operational module |
| `procurement_concept` | `oe_procurement_concept` | Procurement concept | `core` | **MERGE** | oe_users, oe_projects, oe_project_governance, oe_bid_management, oe_rfq_bidding | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `progress` | `oe_progress` | Progress Tracking | `core` | **KEEP** | oe_projects, oe_boq | Core RDash-parity operational module |
| `project_catalogue` | `oe_project_catalogue` | Project Catalogue | `core` | **MODIFY** | oe_projects, oe_costs, oe_boq | Retain and align with RDash scope / workflow integration / tenant isolation |
| `project_controls` | `oe_project_controls` | Project Controls | `extension` | **MODIFY** | oe_projects, oe_users, oe_bi_dashboards | Retain and align with RDash scope / workflow integration / tenant isolation |
| `project_governance` | `oe_project_governance` | Project governance | `core` | **MODIFY** | oe_users, oe_projects, oe_approval_routes, oe_cde | Retain and align with RDash scope / workflow integration / tenant isolation |
| `project_handbook` | `oe_project_handbook` | Project handbook | `core` | **MODIFY** | oe_users, oe_projects, oe_project_governance, oe_documents | Retain and align with RDash scope / workflow integration / tenant isolation |
| `project_intelligence` | `oe_project_intelligence` | Project Intelligence | `core` | **MODIFY** | oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `project_route` | `oe_project_route` | Work-type Route Classifier | `core` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `project_tax` | `oe_project_tax` | Project Tax Profile | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `projects` | `oe_projects` | Projects | `core` | **KEEP** | oe_users | Core RDash-parity operational module |
| `property_dev` | `oe_property_dev` | Property Development | `business` | **DISABLE** | oe_users, oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `punchlist` | `oe_punchlist` | Punch List | `core` | **KEEP** | oe_projects | Core RDash-parity operational module |
| `qms` | `oe_qms` | Quality Management System (QMS) | `extension` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `quality_concept` | `oe_quality_concept` | Quality and acceptance concept | `core` | **MERGE** | oe_users, oe_projects, oe_project_governance, oe_construction_control, oe_commissioning, oe_requirements, oe_closeout, oe_defects_liability, oe_qms | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `quote_capture` | `oe_quote_capture` | Quote Capture and Levelling | `business` | **MODIFY** | oe_projects, oe_tendering | Retain and align with RDash scope / workflow integration / tenant isolation |
| `rate_feedback` | `oe_rate_feedback` | Rate feedback | `business` | **MODIFY** | oe_costs, oe_boq, oe_postcalc, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `rebar_schedule` | `oe_rebar_schedule` | Rebar Schedule | `business` | **DISABLE** | oe_users, oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `reconciliation` | `oe_reconciliation` | Event Reconciliation | `controls` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `record_publishing` | `oe_record_publishing` | Record Publishing | `core` | **MODIFY** | oe_projects, oe_users | Retain and align with RDash scope / workflow integration / tenant isolation |
| `reporting` | `oe_reporting` | Reporting & Dashboards | `core` | **KEEP** | oe_users, oe_projects, oe_boq, oe_bim_hub | Core RDash-parity operational module |
| `requirements` | `oe_requirements` | Requirements & Quality Gates | `core` | **DISABLE** | oe_projects | Unclassified / review before enabling |
| `resource_summary` | `oe_resource_summary` | Resource Summary | `core` | **MODIFY** | oe_boq | Retain and align with RDash scope / workflow integration / tenant isolation |
| `resources` | `oe_resources` | Resource Planning | `business` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `resumable_uploads` | `oe_resumable_uploads` | Resumable Uploads | `core` | **KEEP** | oe_projects, oe_users, oe_documents | Core RDash-parity operational module |
| `retrieval` | `oe_retrieval` | Find Records | `core` | **MODIFY** | oe_users, oe_projects, oe_documents, oe_correspondence, oe_changeorders | Retain and align with RDash scope / workflow integration / tenant isolation |
| `review_authority` | `oe_review_authority` | Review Authority | `core` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `rfi` | `oe_rfi` | Requests for Information | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `rfq_bidding` | `oe_rfq_bidding` | Supplier RFQ | `enterprise` | **KEEP** | oe_users, oe_projects, oe_contacts, oe_procurement, oe_bid_management | Core RDash-parity operational module |
| `risk` | `oe_risk` | Risk Register | `core` | **DISABLE** | oe_projects | Unclassified / review before enabling |
| `rom_estimate` | `oe_rom_estimate` | Conceptual Estimate | `core` | **MERGE** | oe_projects, oe_costmodel | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `russia_pack` | `oe_russia_pack` | Regional Pack - Russia & CIS | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `sa_pack` | `oe_sa_pack` | Regional Pack - South Africa | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `safety` | `oe_safety` | Safety Management | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `saved_views` | `oe_saved_views` | Saved Views | `core` | **KEEP** | oe_users, oe_projects, oe_teams | Core RDash-parity operational module |
| `schedule` | `oe_schedule` | 4D Schedule | `core` | **KEEP** | oe_projects, oe_boq | Core RDash-parity operational module |
| `schedule_advanced` | `oe_schedule_advanced` | Schedule Advanced (Last Planner) | `business` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `scim` | `oe_scim` | SCIM Provisioning | `core` | **KEEP** | oe_users | Core RDash-parity operational module |
| `search` | `oe_search` | Semantic Search | `core` | **KEEP** | — | Core RDash-parity operational module |
| `service` | `oe_service` | Service & Maintenance | `business` | **DISABLE** | oe_users, oe_projects, oe_contacts | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `service_charges` | `oe_service_charges` | Service Charges | `business` | **MODIFY** | oe_projects, oe_finance | Retain and align with RDash scope / workflow integration / tenant isolation |
| `setting_out` | `oe_setting_out` | Setting-out | `core` | **DISABLE** | oe_projects, oe_survey_core | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `signing` | `oe_signing` | E-Signature Registry | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `site_inventory` | `oe_site_inventory` | Site Inventory | `business` | **KEEP** | oe_projects, oe_boq, oe_procurement | Core RDash-parity operational module |
| `site_logistics` | `oe_site_logistics` | Site Logistics & Delivery | `business` | **MODIFY** | oe_projects, oe_users, oe_boq, oe_project_governance, oe_schedule, oe_documents | Retain and align with RDash scope / workflow integration / tenant isolation |
| `site_prep` | `oe_site_prep` | Site Mobilisation Readiness | `business` | **DISABLE** | oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `site_sensors` | `oe_site_sensors` | Site sensors | `business` | **DISABLE** | oe_users, oe_projects, oe_notifications | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `site_supervision` | `oe_site_supervision` | Site Supervision | `core` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `smart_views` | `oe_smart_views` | Smart Views | `core` | **MODIFY** | oe_projects, oe_users, oe_bim_hub | Retain and align with RDash scope / workflow integration / tenant isolation |
| `source_data` | `oe_source_data` | Source Data Register | `core` | **MODIFY** | oe_users, oe_projects | Retain and align with RDash scope / workflow integration / tenant isolation |
| `staffing` | `oe_staffing` | Staffing | `core` | **MODIFY** | oe_users, oe_projects, oe_project_governance, oe_teams, oe_credentials, oe_accommodation | Retain and align with RDash scope / workflow integration / tenant isolation |
| `stakeholders` | `oe_stakeholders` | Stakeholders and organisation | `core` | **KEEP** | oe_users, oe_projects, oe_teams, oe_contacts, oe_approval_routes, oe_project_governance | Core RDash-parity operational module |
| `stockpiles` | `oe_stockpiles` | Stockpiles | `core` | **DISABLE** | oe_survey_core, oe_surfaces_volumes | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `subcontractors` | `oe_subcontractors` | Subcontractor Management | `business` | **KEEP** | oe_users, oe_projects, oe_contacts, oe_contracts | Core RDash-parity operational module |
| `submittals` | `oe_submittals` | Submittals | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `supplier_catalogs` | `oe_supplier_catalogs` | Supplier Catalogs & Vendor Management | `extension` | **MODIFY** | oe_projects, oe_users, oe_procurement | Retain and align with RDash scope / workflow integration / tenant isolation |
| `surfaces_volumes` | `oe_surfaces_volumes` | Surfaces & Volumes | `core` | **DISABLE** | oe_survey_core | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `survey_core` | `oe_survey_core` | Survey Register | `core` | **DISABLE** | oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `takeoff` | `oe_takeoff` | Quantity Takeoff | `extension` | **KEEP** | oe_projects, oe_cad | Core RDash-parity operational module |
| `tasks` | `oe_tasks` | Tasks | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `tax_withholding` | `oe_tax_withholding` | Withholding Tax | `core` | **KEEP** | oe_projects, oe_users | Core RDash-parity operational module |
| `teams` | `oe_teams` | Team Visibility | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `temporary_works` | `oe_temporary_works` | Temporary Works Register | `business` | **DISABLE** | oe_projects | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `tendering` | `oe_tendering` | Main Contract Tender | `core` | **KEEP** | oe_projects, oe_boq | Core RDash-parity operational module |
| `timeline` | `oe_timeline` | Project Timeline | `core` | **KEEP** | oe_users, oe_projects | Core RDash-parity operational module |
| `transmittals` | `oe_transmittals` | Transmittals | `core` | **KEEP** | oe_users, oe_projects, oe_contacts | Core RDash-parity operational module |
| `uk_pack` | `oe_uk_pack` | Regional Pack - United Kingdom | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `uploads` | `oe_uploads` | Direct Uploads | `core` | **KEEP** | — | Core RDash-parity operational module |
| `us_ca_pack` | `oe_us_ca_pack` | Regional Pack - California | `regional` | **DISABLE** | oe_us_pack | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `us_pack` | `oe_us_pack` | Regional Pack - United States | `regional` | **DISABLE** | — | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `us_tx_pack` | `oe_us_tx_pack` | Regional Pack - Texas | `regional` | **DISABLE** | oe_us_pack | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `users` | `oe_users` | Users & Authentication | `core` | **KEEP** | — | Core RDash-parity operational module |
| `validation` | `oe_validation` | Validation Engine | `core` | **MERGE** | oe_projects, oe_boq | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `value` | `oe_value` | Value Realized | `controls` | **MERGE** | oe_users, oe_projects, oe_changeorders, oe_variations, oe_moc, oe_cost_recovery, oe_change_intelligence | Consolidate into primary parent module (Projects, Finance, Procurement, Docs, AI) |
| `variations` | `oe_variations` | Variations & Site Measurements | `business` | **KEEP** | oe_users, oe_projects, oe_boq | Core RDash-parity operational module |
| `voice` | `oe_voice` | Voice Capture | `core` | **DISABLE** | oe_users, oe_projects, oe_phonelog | Out-of-scope (engineering/CAD sim/payroll/IoT/carbon/regional pack) - disable via feature flag |
| `waste_factors` | `oe_waste_factors` | Waste Factors | `core` | **MODIFY** | — | Retain and align with RDash scope / workflow integration / tenant isolation |
| `webhook_leads` | `oe_webhook_leads` | Webhook Leads | `business` | **KEEP** | oe_crm | Core RDash-parity operational module |
| `win_loss` | `oe_win_loss` | Bid Outcome Ledger | `business` | **MODIFY** | oe_users | Retain and align with RDash scope / workflow integration / tenant isolation |
| `wip_report` | `oe_wip_report` | WIP Report | `business` | **KEEP** | oe_projects | Core RDash-parity operational module |
