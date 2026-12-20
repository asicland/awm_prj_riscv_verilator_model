---
name: asicland-bus-model
description: >-
  Apply the Asicland Bus Model for IP-XACT bus definition and interconnection
  (busDef, absDef inheritance, Component busInterface/portMap, and Design
  interconnection) by reading the live AWorldMagic User Manual HTML source.
  Use when designing, connecting, editing, or validating IP-XACT buses,
  busInterfaces, portMaps, interconnections, or asicland:if_* and asicland:ip_*
  libraries in RVM.
---

# Asicland Bus Model (IP-XACT Bus Interconnection)

## Single Source of Truth (Read-Only)

Do **not** rely on memorized VLNV lists, logical port tables, widths, directions, or presence overrides. The HTML manual below is continuously maintained and is the sole source of truth:

- **Manual root & catalog**: `C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\` (authoritative catalog source; do **not** consult `global-library\ip-xact-bus-io.html`)
- **Overview (entry point)**: `C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\overview.html`
  - Corresponds to `http://127.0.0.1:19829/user-manual/aworldmagic/asicland-bus-model/overview.html`
- **Workspace XML source**: `rvm_awm/library/asicland/`

Never modify files under `C:\Asicland\github\AWorldMagicDev\` (read-only).

## Interconnection Principle

The bus interconnection model is defined in **`overview.html` — Section `2. Asicland 접근`** (with diagrams `../picture/Asicland-Bus-Model-AbsDef-Extend.svg` and `../picture/Asicland-Bus-Model-Overview.svg`):

1. **Three-part alignment**: IP-XACT interconnection succeeds only when `busDef`, `absDef`, and `portMap` match on both ends.
2. **Shared `busDef` per bus kind**: Reuse existing `asicland:if_*` VLNVs rather than creating SoC-specific bus definitions.
3. **`absDef` inheritance**: A parent `absDef` declares the logical port names with `presence` set to `illegal`; child `absDef` definitions extend the parent chain and enable only the logical ports required for that interface. Check the target bus family's HTML for its exact inheritance chain and enabled `presence` value.
4. **Component to Design flow**: `busDef` -> `absDef` (full / per-IP / single-signal) -> Component `busInterface` + `portMap` (physical port to logical port) -> Design `interconnection` reusing matching VLNVs.
5. **Bus splitting/combining**: Check `overview.html` Section `4. 계층` and the relevant bus family page when `ip_*` helper IPs (combiner / splitter) are needed.

## Lookup Workflow

Match lookup depth to the request instead of reading every bus family:

### Lightweight lookup (naming, concept, or single-family questions)

1. Read only the target bus family's `overview.html` (e.g. `if_irq\overview.html`) and list `rvm_awm/library/asicland/<if_family>/`.
2. Read one linked subpage only if exact logical port names or VLNV slices are needed.
3. Skip unrelated `if_*` families and large XML files unless the user explicitly asks for cross-family comparison.

### Full lookup (creating, editing, connecting, or validating XML)

1. **Read `overview.html`** first (Sections `1. 왜 어려운가`, `2. Asicland 접근`, `4. 계층`, `5. 하위 페이지`) to confirm current principles and locate the target bus family page.
2. **Read the target bus family's `overview.html`** linked from Section `5. 하위 페이지` to see its shared `busDef`, inheritance pattern, direction conventions, and block catalog.
3. **Read the linked subpages** (e.g., `absdef-ip`, `absdef-last`, and the specific block/protocol HTML page) for exact logical port names, bit widths, master/slave directions, default values, presence rules, and VLNV slices.
4. **Cross-check** the catalog in `C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\` and actual XML files under `rvm_awm/library/asicland/` before editing any Component or Design XML.
5. **Follow workspace rules** when naming or creating XML files:
   - `.cursor/rules/vlnv-reference.mdc` (always cite component/busDef/absDef by full `vendor:library:name:version` VLNV)
   - `.cursor/rules/bus-abs-def.mdc` (busDef/absDef creation rules and directory layout)

### Scope guard

- Do **not** run recursive Glob/Grep across the `AWorldMagicData` root (it contains large Python/runtime trees); scope any lookup to a specific subdirectory only when needed.
- Avoid reading unrelated `if_*` manuals or large XML files when the question is scoped to a single bus family.

## Checklist

- [ ] Read the current `overview.html` and target bus family HTML directly instead of guessing from memory
- [ ] Reused existing `asicland:if_*` `busDef`/`absDef` VLNVs rather than inventing SoC-specific bus types
- [ ] Verified matching `busDef`, `absDef`, master/slave modes, and `portMap` entries across every Design `interconnection`
- [ ] Verified actual XML definitions in `rvm_awm/library/asicland/`
- [ ] Kept the external manual HTML tree read-only
