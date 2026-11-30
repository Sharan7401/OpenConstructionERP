# Changelog — RDash Parity Refactoring

## [refactor/rdash-scope-parity] - 2026-12-01
### Added
- `backend/app/core/scope_flags.py`: Feature-flag module disabling (`OE_PRODUCT_SCOPE=rdash`) for 56 out-of-scope modules.
- `frontend/public/brand/arkis-logo.png`: ARKiS Construction brand logo.
- Full Phase 1 & Phase 8 documentation suite in `docs/`.

### Changed
- `frontend/src/index.css`, `frontend/src/shared/ui/Logo.tsx`, `frontend/index.html`: Applied ARKiS Construction branding and orange-red color palette.
- `backend/app/core/module_loader.py`: Enforced `scope_flags.is_scope_disabled()` at startup.
- `frontend/src/app/layout/navCatalog.ts`: Consolidated 31 groups (190 routes) into 15 RDash-aligned primary navigation groups.
