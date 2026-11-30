# Excluded & Disabled Features (Phase 3)

**Total Disabled Modules:** 56  
**Physical Removals:** 0 (all disabled safely via `backend/app/core/scope_flags.py` + `module_loader.py`; no database tables dropped)

## Recovery / Restoration Procedure
Set `OE_PRODUCT_SCOPE=full` in `.env` and restart the backend container to re-enable all 261 modules.

| Module Dir | Module ID | Display Name | Reason for Exclusion | Dependencies | DB Impact | Status |
|---|---|---|---|---|---|---|
| `accommodation` | `oe_accommodation` | Accommodation | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_contacts | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `architecture_map` | `oe_architecture_map` | Architecture Map | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `asia_pac_pack` | `oe_asia_pac_pack` | Regional Pack - Asia-Pacific | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `carbon` | `oe_carbon` | Carbon & Sustainability | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `cases` | `oe_cases` | Cases | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_users | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `certified_payroll` | `oe_certified_payroll` | Certified Payroll | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_payroll, oe_projects, oe_resources | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `china_pack` | `oe_china_pack` | Regional Pack - China | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `clash` | `oe_clash` | Clash Detection | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_users, oe_bim_hub, oe_bcf | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `clash_ai_triage` | `oe_clash_ai_triage` | Clash AI Triage | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_clash, oe_projects, oe_ai | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `clash_cost_impact` | `oe_clash_cost_impact` | Clash Cost Impact | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_clash, oe_boq, oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `client_errors` | `oe_client_errors` | Client Error Sink | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `condition` | `oe_condition` | Condition & Maintenance Plan | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `cutting` | `oe_cutting` | Cutting Optimisation | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `dach_pack` | `oe_dach_pack` | Regional Pack - DACH (DE/AT/CH) | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `dispatch` | `oe_dispatch` | Dispatch board | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_resources, oe_equipment | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `economics` | `oe_economics` | Economics | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects, oe_project_governance, oe_boq, oe_costmodel | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `engineering_brief` | `oe_engineering_brief` | Engineering brief | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects, oe_project_governance, oe_requirements, oe_schedule | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `equipment` | `oe_equipment` | Equipment & Fleet Management | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `esg` | `oe_esg` | ESG Site Performance | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `field_time` | `oe_field_time` | Field Time | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_resources, oe_equipment, oe_variations, oe_field_diary | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `formwork` | `oe_formwork` | Formwork | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_boq | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `geo_hub` | `oe_geo_hub` | Geo Hub | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects, oe_bim_hub, oe_property_dev, oe_uploads | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `haul_tickets` | `oe_haul_tickets` | Haul Tickets | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `india_pack` | `oe_india_pack` | Regional Pack - India | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `land_parcels` | `oe_land_parcels` | Land & Parcels | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_survey_core | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `latam_pack` | `oe_latam_pack` | Regional Pack - Latin America | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `leasing` | `oe_leasing` | Leasing | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_contacts, oe_finance | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `methodology` | `oe_methodology` | Estimating Methodologies | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_boq | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `mexico_pack` | `oe_mexico_pack` | Regional Pack - Mexico | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `middle_east_pack` | `oe_middle_east_pack` | Regional Pack - Middle East & GCC | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `mine_survey` | `oe_mine_survey` | Mine Survey | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_survey_core, oe_surfaces_volumes | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `module_builder` | `oe_module_builder` | Module Builder | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `monitoring` | `oe_monitoring` | Deformation Monitoring | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_survey_core | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `payroll` | `oe_payroll` | Payroll | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_fieldreports, oe_resources | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `pipelines` | `oe_pipelines` | Pipeline Builder | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects, oe_validation | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `plant_register` | `oe_plant_register` | Plant register | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects, oe_approval_routes, oe_project_governance, oe_site_logistics | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `pointcloud` | `oe_pointcloud` | Point Cloud / Reality Capture | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_bim_hub, oe_geo_hub, oe_uploads, oe_takeoff, oe_costs | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `prefab` | `oe_prefab` | Off-site / Prefab / DfMA | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `property_dev` | `oe_property_dev` | Property Development | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `rebar_schedule` | `oe_rebar_schedule` | Rebar Schedule | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `russia_pack` | `oe_russia_pack` | Regional Pack - Russia & CIS | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `sa_pack` | `oe_sa_pack` | Regional Pack - South Africa | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `service` | `oe_service` | Service & Maintenance | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects, oe_contacts | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `setting_out` | `oe_setting_out` | Setting-out | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects, oe_survey_core | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `site_prep` | `oe_site_prep` | Site Mobilisation Readiness | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `site_sensors` | `oe_site_sensors` | Site sensors | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects, oe_notifications | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `staffing` | `oe_staffing` | Staffing | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects, oe_project_governance, oe_teams, oe_credentials, oe_accommodation | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `stockpiles` | `oe_stockpiles` | Stockpiles | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_survey_core, oe_surfaces_volumes | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `surfaces_volumes` | `oe_surfaces_volumes` | Surfaces & Volumes | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_survey_core | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `survey_core` | `oe_survey_core` | Survey Register | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `temporary_works` | `oe_temporary_works` | Temporary Works Register | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_projects | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `uk_pack` | `oe_uk_pack` | Regional Pack - United Kingdom | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `us_ca_pack` | `oe_us_ca_pack` | Regional Pack - California | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_us_pack | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `us_pack` | `oe_us_pack` | Regional Pack - United States | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | — | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `us_tx_pack` | `oe_us_tx_pack` | Regional Pack - Texas | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_us_pack | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
| `voice` | `oe_voice` | Voice Capture | Out-of-scope (engineering/CAD sim/IoT/carbon/payroll/regional pack) | oe_users, oe_projects, oe_phonelog | Tables preserved (untouched) | **DISABLED** (`scope_flags.py`) |
