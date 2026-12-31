# Clickable HTML wireframe (Stage 2)

Blueprint for building `<wireframe folder>/02-wireframe.html` from the selected baseline in
`01-flow-map.md`.

## Delivery format

Write a single, self-contained HTML file with inline CSS and JavaScript so the user can open it
directly in any browser with zero build step and zero network requests.

## Scoped `impeccable` workflow

If the [`impeccable`](https://github.com/pbakaus/impeccable) skill is available, use it in
**Operate mode** with the brief pinned to **grayscale lo-fi Apple HIG wireframing** so
`impeccable`'s "The brief wins" rule preserves the neutral palette and Apple system font stack
below, bypassing `init`, visual-world picking, `DESIGN.md`, and branding steps.

Limit `impeccable` to its UX and native-structure playbooks during construction and self-review:

- `ios` (the iOS slop test, safe areas, 44×44 pt touch targets, platform controls, deliberate
  modality) and `adapt.native` (structural phone-to-tablet/foldable adaptation), while keeping
  browser-based HTML delivery for Stage 2.
- `layout` (spacing, rhythm, hierarchy), `clarify` (action-named controls, clear labels, and error
  recovery), and `critique` (UX heuristic review before Gate 2).

## Lo-fi wireframe aesthetic

Optimize every screen for UX (hierarchy, element positioning, feature placement, copy, and
usability):

- **Palette**: neutral grayscale surfaces, crisp dark-gray/black text, subtle hairline dividers, and
  at most one muted tint to mark active selection or interactive controls.
- **Typography and icons**: use Apple's system font stack
  (`-apple-system, BlinkMacSystemFont, "SF Pro Text", "SF Pro Display", sans-serif`) and clean
  inline SVG glyphs styled after SF Symbols.
- **Mock data**: populate lists, cards, headers, and detail panes with realistic domain data drawn
  from the planning docs so text wrapping, scannability, and density reflect real usage.

## Outer review toolbar

Place a compact control bar outside the simulated device bezel so it stays clearly separate from the
app UI:

- **Device and orientation switcher**: one preset for each device and orientation confirmed during
  Setup (for example, `iPhone Portrait` 393×852 pt, `iPhone Duo Open Landscape` ~880×680 pt
  placeholder viewport for a foldable inner display, `iPad Landscape` 1194×834 pt, and
  `iPad Portrait` 834×1194 pt), scaled proportionally to fit the browser viewport comfortably.
- **State switcher**: switch the active screen across `Populated`, `Empty`, `Loading`, `Error`, and
  `Offline` (enabling the states relevant to that screen).
- **Screen jump menu and breadcrumb**: jump directly to any screen ID (`S01`, `S02`, …) from the
  selected baseline in `01-flow-map.md` and show the active route.
- **Annotations toggle**: optional overlay pinning brief wireframe notes and `REQ-xx` requirement
  IDs to the active screen.
- **Reset button**: restore the initial in-memory mock data.

Preserve the current route and selected item whenever the user switches devices or orientations so
layouts can be compared directly in context.

## iOS and iPadOS adaptive fidelity

Model genuine structural adaptation per current Apple HIG so each form factor uses its native layout
idioms. Examples of platform-idiomatic patterns include:

- **Compact widths (such as iPhone portrait)**:
  - Bottom tab bar for top-level destinations.
  - Pushed navigation stacks (e.g. `NavigationStack`) with a back chevron and large or inline titles.
  - Bottom sheets (medium or large detents) and bottom toolbars for creation, filters, and secondary
    actions.
- **Regular widths (such as iPhone Duo open landscape and iPad)**:
  - Persistent or collapsible sidebar (e.g. `NavigationSplitView`) or an adaptive tab bar with a
    sidebar toggle.
  - Multi-column master-detail layouts where selecting a list item updates the adjacent detail pane
    in place.
  - Centered modal form sheets, anchored popovers for menus and pickers, and optional trailing
    inspectors for metadata or properties.

## Interactivity and state

- Wire every primary journey to real in-memory state updates (creating or editing items, toggling
  status, searching/filtering, switching tabs, pushing detail views, and opening/dismissing sheets,
  popovers, alerts, and destructive confirmations).
- Route any secondary or out-of-scope control to a subtle wireframe toast explaining its intended
  behavior so every tap gives clear feedback.
- Include realistic Apple status bar chrome (time, indicators, home indicator) sized appropriately
  to the chosen device.

## Sanity check before Gate 2

Verify the generated HTML before handing it to the user:

1. Confirm every screen ID, transition, and state from the selected baseline in `01-flow-map.md` is
   reachable in `02-wireframe.html`.
2. Verify rendered presets in a headless browser (using `browser_*` MCP tools, `impeccable shot`
   when `impeccable` is available, or Playwright/headless Chrome), cycling through every confirmed
   device preset and screen to confirm zero console/page errors and no horizontal overflow or
   clipped/overlapping controls. If no headless browser is available, validate the inline JavaScript
   syntax (for example via `node --check` on the extracted script), inspect layout geometry
   manually, and note the manual check at Gate 2.
