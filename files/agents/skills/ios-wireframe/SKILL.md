---
name: ios-wireframe
description: Wireframe an iOS and iPadOS app from planning docs: multi-option flow map, clickable HTML wireframe, and optional SwiftUI handover. Use when wireframing from requirements or resuming from an approved flow map or wireframe.
---

# iOS and iPadOS wireframe

Turn planning documents and requirements into a validated iOS and iPadOS wireframe, with an optional
SwiftUI handover in Xcode.

Stages 1 and 2 focus on **wireframing**: optimise for UX, information architecture, layout
positioning, feature placement, copy, and usability. Across all stages, follow Apple's current
[Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/) (HIG)
for the latest iOS and iPadOS versions, preferring Xcode MCP's `DocumentationSearch` when connected
and consulting the HIG URL otherwise.

Work through the stages in order, pausing at each gate for user sign-off before advancing. If the
user brings an already-approved output from an earlier stage, enter directly at the next stage.

## Setup

Before Stage 1:

1. Locate all source material (planning docs, requirements, PRDs, notes, user stories, or existing
   app files).
2. Confirm where to save wireframe outputs, offering `<project root>/_wireframe/` as the default.
   This folder is the **wireframe folder** below.
3. Confirm target devices and orientations if unspecified (default: iPhone portrait, iPhone Duo open
   landscape, iPad landscape, and iPad portrait).

**Done when** the source docs, wireframe folder, and target device list are confirmed.

## Stage 1: Screen and flow map (multiple options)

Read every supplied planning document completely before proposing options. Extract user roles, core
tasks, primary journeys, secondary flows (onboarding, settings, search, creation/editing), and edge
states (empty, loading, error, offline, destructive confirmations).

Write `<wireframe folder>/01-flow-map.md` presenting **at least 3 genuinely distinct UX and
navigation options** for the user to choose from:

1. **Shared requirements and edge states**: assign stable requirement IDs (`REQ-01`, `REQ-02`, …)
   to the core tasks, journeys, and required states (populated, empty, loading, error, offline,
   destructive confirmations) satisfied by every option.
2. **Options (`Option A`, `Option B`, `Option C`, …)**: for each option, include:
   - **Concept and trade-offs**: the UX approach, feature positioning rationale, strengths, and
     compromises (discoverability, usability, complexity).
   - **Information architecture and adaptive navigation**: how the root structure adapts across all
     confirmed form factors per current Apple HIG (for example, `TabView` and `NavigationStack` on
     compact screens paired with `NavigationSplitView`, multi-column master-detail, or an adaptive
     tab bar on wider canvases).
   - **Navigation graph**: a Mermaid `flowchart` assigning stable screen IDs (`S01`, `S02`, …) and
     showing every screen, sheet, popover, alert, and transition trigger.
   - **Requirement coverage**: a compact table mapping every `REQ-xx` ID to the screen IDs that
     satisfy it.
3. **Recommendation**: name the recommended option with a concise rationale.
4. **Open questions and requirement gaps**: ambiguities, conflicts, or missing states surfaced from
   the docs, listed explicitly for the user to decide.

**Done when** every requirement in the source docs has a `REQ-xx` ID mapped to at least one screen
in every option (or is explicitly listed as out of scope or open), at least 3 distinct options
follow current Apple HIG across all confirmed devices, and `01-flow-map.md` is saved.

**Gate 1:** Summarise the options, key trade-offs, recommendation, and open questions. Wait for the
user to resolve gaps and pick one option (or a hybrid) before starting Stage 2. Once chosen, record
the selected baseline in `01-flow-map.md` (for a hybrid, write the merged navigation graph and
requirement coverage table first) and expand a **detailed screen inventory** covering every screen
ID in that baseline (screen ID, purpose, content blocks and positioning, primary and secondary
actions, adaptive layout differences, required states, and mapped `REQ-xx` IDs). Start Stage 2 once
every screen ID in the selected baseline has an inventory entry.

## Stage 2: Clickable HTML wireframe

Read [`HTML-WIREFRAME.md`](HTML-WIREFRAME.md) before writing any HTML, including its scoped
`impeccable` workflow when that skill is available.

Build a self-contained, clickable, greyscale lo-fi wireframe at
`<wireframe folder>/02-wireframe.html` implementing every approved screen, transition, modal, and
key state from the selected baseline in `01-flow-map.md`, with a live device switcher covering the
confirmed devices and orientations.

**Done when** every screen ID, navigation path, and state in the selected baseline is clickable in
`02-wireframe.html` across all confirmed device layouts, opens directly in a browser, and passes the
sanity check in [`HTML-WIREFRAME.md`](HTML-WIREFRAME.md).

**Gate 2:** Tell the user how to open `<wireframe folder>/02-wireframe.html`, list the core flows to
click through, and iterate on their feedback until they explicitly sign off on the UX. Keep
`01-flow-map.md` synchronised whenever iterations add, remove, or rename screens.

## Stage 3: SwiftUI handover in Xcode (optional)

If the user wants to continue after Gate 2, translate the approved screens and adaptive navigation
from `01-flow-map.md` and `02-wireframe.html` into previewable SwiftUI views following the project's
conventions (using Xcode MCP `BuildProject` and `RenderPreview` if connected, or direct Swift files
verified via `xcodebuild` otherwise). **Done when** the project builds and every approved screen has
a `#Preview` verified to render (noting any preview rendering skipped without Xcode MCP).
