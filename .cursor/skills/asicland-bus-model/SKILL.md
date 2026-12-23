---
name: asicland-bus-model
description: >-
  Apply the Asicland Bus Model for IP-XACT bus definition and interconnection
  (busDef, absDef inheritance, Component busInterface/portMap, and Design
  interconnection) by reading the live AWorldMagic documentation at
  https://asicland.github.io/aworldmagic/asicland-bus-model/overview.html.
  Use when designing, connecting, editing, or validating IP-XACT buses,
  busInterfaces, portMaps, interconnections, or asicland:if_* and asicland:ip_*
  libraries in RVM.
---

# Asicland Bus Model (IP-XACT Bus Interconnection)

## Single Source of Truth

Do **not** rely on memorized VLNV lists, logical port tables, widths, directions, or presence overrides. The live documentation below is continuously maintained and is the sole source of truth — fetch the relevant pages directly (e.g. via `WebFetch`):

- **Documentation root**: `https://asicland.github.io/aworldmagic/asicland-bus-model/`
- **Overview (entry point)**: `https://asicland.github.io/aworldmagic/asicland-bus-model/overview.html`
- **Bus family entry pages** (exact paths under the root above — note hyphen vs. underscore):
  - `if-pad/overview.html`
  - `if_reset_hw/overview.html`
  - `if-clock/overview.html`
  - `if_irq/overview.html`
  - `if-ahb/overview.html`
  - `if-apb/overview.html`
- **Workspace XML source**: `rvm_awm/library/asicland/`

## Interconnection Principle

The bus interconnection model is defined in **`overview.html` — Section `2. Asicland 접근`**:

1. **Three-part alignment**: IP-XACT interconnection depends on `busDef`, `absDef`, and `portMap` aligning across connected interfaces.
2. **Shared `busDef` per bus kind**: Reuse existing `asicland:if_*` VLNVs rather than creating SoC-specific bus definitions.
3. **`absDef` inheritance**: A parent `absDef` (`absdef_ip[n]` -> `absdef_last`) declares the logical port names with `presence` set to `illegal`; child `absDef` definitions extend the parent chain and enable only the logical ports needed for that interface (`required`, or `optional` for `if-pad`). Check the target bus family's page for its exact inheritance chain and enabled `presence` value.
4. **Cross-`absDef` matching & Component-to-Design flow**: `busDef` -> `absDef` (full / per-IP / single-signal) -> Component `busInterface` + `portMap` (physical port to logical port) -> Design `interconnection`. Two interfaces referencing the same `busDef` can interconnect even with different `absDef`s; Verilog Generate wires physical ports mapped to matching logical port names.
5. **Sample project & helper IPs**: Check `overview.html` Section `3. 샘플 프로젝트` (`example1.html` under `if_irq`, `if-apb`, `if-clock`, `if-ahb` for `awm_prj_riscv_verilator_model` examples) and Section `4. 계층` when `ip_*` helper IPs (combiner / splitter) are needed.

## Lookup Workflow

Match lookup depth to the request instead of fetching every bus family:

### Lightweight lookup (naming, concept, or single-family questions)

1. Fetch only the target bus family's `overview.html` (e.g. `https://asicland.github.io/aworldmagic/asicland-bus-model/if_irq/overview.html`) and list `rvm_awm/library/asicland/<if_family>/`.
2. Fetch one linked subpage (e.g. `absdef-ip.html`, `absdef-last.html`, or `<block>.html`) only if exact logical port names or VLNV slices are needed.
3. Skip unrelated `if_*` families and large XML files unless the user explicitly asks for cross-family comparison.

### Full lookup (creating, editing, connecting, or validating XML)

1. **Fetch `overview.html`** (`https://asicland.github.io/aworldmagic/asicland-bus-model/overview.html`) first (Sections `1. 왜 어려운가`, `2. Asicland 접근`, `3. 샘플 프로젝트`, `4. 계층`, `5. 하위 페이지`) to confirm current principles and locate the target bus family page.
2. **Fetch the target bus family's `overview.html`** from Section `5. 하위 페이지` to see its shared `busDef`, inheritance pattern, direction conventions, and block catalog.
3. **Fetch the linked subpages** (e.g. `absdef-ip.html`, `absdef-last.html`, the specific block/protocol HTML page, and `example1.html` when relevant) for exact logical port names, bit widths, master/slave directions, default values, presence rules, and VLNV slices.
4. **Cross-check** the live documentation under `https://asicland.github.io/aworldmagic/asicland-bus-model/` and actual XML files under `rvm_awm/library/asicland/` before editing any Component or Design XML.
5. **Follow workspace rules** when naming or creating XML files:
   - `.cursor/rules/vlnv-reference.mdc` (always cite component/busDef/absDef by full `vendor:library:name:version` VLNV)
   - `.cursor/rules/bus-abs-def.mdc` (busDef/absDef creation rules and directory layout)

### Scope guard

- Do **not** run recursive Glob/Grep across the `AWorldMagicData` root (it contains large Python/runtime trees); scope any lookup to a specific subdirectory only when needed.
- Avoid fetching unrelated `if_*` pages or reading large XML files when the question is scoped to a single bus family.

## Checklist

- [ ] Fetched the live `overview.html` and target bus family page from `https://asicland.github.io/aworldmagic/asicland-bus-model/` instead of guessing from memory
- [ ] Reused existing `asicland:if_*` `busDef`/`absDef` VLNVs rather than inventing SoC-specific bus types
- [ ] Verified matching `busDef`, compatible `absDef` logical ports, master/slave modes, and `portMap` entries across every Design `interconnection`
- [ ] Verified actual XML definitions in `rvm_awm/library/asicland/`
