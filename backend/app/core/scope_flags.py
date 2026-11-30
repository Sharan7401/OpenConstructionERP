# DDC-CWICR-OE: DataDrivenConstruction · OpenConstructionERP
# Copyright (c) 2026 Artem Boiko / DataDrivenConstruction
"""Product scope feature flags for RDash functional parity (Phase 3).

Disables out-of-scope engineering, CAD/BIM authoring, simulation, IoT,
carbon, payroll, and regional-pack modules at module-loader startup without
dropping database tables or deleting shared libraries.

Set ``OE_PRODUCT_SCOPE=full`` in the environment to restore all modules.
"""

from __future__ import annotations

import os

RDASH_DISABLED_MODULES: frozenset[str] = frozenset(
    {
        # Engineering calculators, clash simulation & spatial/survey tooling
        "oe_clash",
        "oe_clash_ai_triage",
        "oe_clash_cost_impact",
        "oe_pointcloud",
        "oe_mine_survey",
        "oe_stockpiles",
        "oe_surfaces_volumes",
        "oe_survey_core",
        "oe_setting_out",
        "oe_rebar_schedule",
        "oe_formwork",
        "oe_cutting",
        "oe_prefab",
        "oe_temporary_works",
        "oe_site_prep",
        "oe_site_sensors",
        "oe_geo_hub",
        "oe_land_parcels",
        "oe_pipelines",
        "oe_monitoring",
        # Carbon / ESG / Equipment / Payroll / Facility & Property
        "oe_carbon",
        "oe_esg",
        "oe_equipment",
        "oe_plant_register",
        "oe_haul_tickets",
        "oe_dispatch",
        "oe_field_time",
        "oe_leasing",
        "oe_accommodation",
        "oe_staffing",
        "oe_property_dev",
        "oe_certified_payroll",
        "oe_payroll",
        "oe_economics",
        "oe_condition",
        "oe_methodology",
        "oe_engineering_brief",
        "oe_architecture_map",
        "oe_module_builder",
        "oe_voice",
        "oe_service",
        # Regional packs (disabled in focused SaaS scope)
        "oe_asia_pac_pack",
        "oe_china_pack",
        "oe_dach_pack",
        "oe_india_pack",
        "oe_latam_pack",
        "oe_mexico_pack",
        "oe_middle_east_pack",
        "oe_russia_pack",
        "oe_sa_pack",
        "oe_uk_pack",
        "oe_us_ca_pack",
        "oe_us_pack",
        "oe_us_tx_pack",
        # Demo / internal diagnostics
        "oe_cases",
        "oe_client_errors",
    }
)


def is_scope_disabled(module_name: str) -> bool:
    """Return True when ``module_name`` is disabled by the active product scope."""
    scope = os.getenv("OE_PRODUCT_SCOPE", "rdash").strip().lower()
    if scope == "full":
        return False
    return module_name in RDASH_DISABLED_MODULES
