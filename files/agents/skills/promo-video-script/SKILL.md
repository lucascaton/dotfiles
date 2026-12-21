---
name: promo-video-script
description: Analyze an application's codebase, git history, and tests to produce a grounded promotional video voiceover script, visual sequence, and app screenshots. Use when writing a promo video script, demo video, product walkthrough, or launch video voiceover for an app.
---

# Promo video script

Produce a ready-to-record promotional video voiceover script, a beat-by-beat visual sequence, and supporting screenshots grounded in the real application. Keep tracked project files (including lockfiles) untouched; do not install tools or run project setup steps (`npm install`, `bundle install`, or resetting, migrating, or seeding local databases) unless the user explicitly approves. Normal UI interaction while capturing screenshots is fine.

## Steps

Before Step 1, ask the user where to save the screenshots, offering `<project root>/_temp-promo-screenshots/` as the default. Asking up front lets the rest of the run go unattended. Use the default if the user accepts it or doesn't name another folder. This chosen folder is the **screenshot folder** below.

### 1. Investigate the application

Complete all areas below before drafting the narrative or script. On large codebases, split them across parallel subagents or focus on entry points, major routes, and representative integration/end-to-end tests rather than reading every file.

- **Codebase and docs:** Explore the architecture, core concepts, workflows, business logic, configuration, and available docs (`README`, ADRs, glossaries, design docs). Separate user-facing capabilities from internal technical plumbing.
- **Git history:** Inspect `git log` and key commits or diffs to see how the product evolved, why major architectural or product decisions were made, and what problems features were originally built to solve.
- **User experience:** Map the user-facing surfaces (pages, screens, routes, navigation entries, or CLI flows) and trace the primary end-to-end user journeys and how features connect.
- **Automated tests:** Read end-to-end, integration, and key unit tests. Use test descriptions and assertions to verify real supported behaviour, edge cases, and high-value user scenarios.

Done when you have a verified inventory of the problem solved and target audience, the user-facing screens and journeys backed by code or tests, and the product's differentiators and evolution, with any unresolved gaps noted explicitly rather than assumed.

### 2. Shape the narrative and visual sequence

Choose the strongest story to introduce and demonstrate the product to a potential user, prioritizing practical user value over a feature list.

- Center the narrative on the main problem solved, who it serves, the primary value proposition, and what makes the experience genuinely useful or distinctive.
- Sequence features to match a natural walkthrough through the real UI, favoring concrete on-screen interactions over abstract descriptions.
- Default narrative arc (adapt if another structure serves the product better):
  1. **Hook:** Relatable problem, opportunity, or situation.
  2. **Introduction:** Name the application and explain what it does.
  3. **Demonstration:** Highlight the highest-value capabilities in a natural on-screen sequence.
  4. **Value:** Show how the app solves the problem, removes friction, or improves the user's workflow.
  5. **Close:** Memorable closing line that reinforces the product's value.

Done when every planned beat maps to an existing, reproducible screen or interaction verified in Step 1.

### 3. Draft and polish the voiceover script

Default to ~60 seconds (50–70 seconds, roughly 130–150 spoken words) in clear, conversational English unless the user requests another duration or language.

- **Voice:** Write like a confident, grounded product walkthrough meant to be spoken aloud. Use plain everyday language, concrete capabilities, and real user outcomes, keeping technical jargon, implementation details, and marketing clichés out of the narration.
- **Accuracy:** State only capabilities, workflows, and benefits substantiated by the codebase, git history, or tests. Leave planned or hypothetical functionality out, and favor capabilities that can be clearly demonstrated on screen.
- **Polish:** Check spoken rhythm and conciseness so the pacing feels natural and unhurried. If the `humanizer` skill is available, run a pass over the transcript to remove AI phrasing while preserving every fact and the target word count.

Done when the transcript hits the target word count, reads smoothly aloud, and every claim traces directly to Step 1's verified inventory.

### 4. Capture app screenshots

Capture clean screenshots matching the beats in the visual sequence and save them in the screenshot folder, creating it if needed.

- Run the app locally (or use an already running instance) with existing project tooling and whatever browser or screenshot tool is already available (such as Playwright, headless Chrome, or browser automation).
- Use existing seed or demo data. If the screens would display real personal data, customer records, secrets, or internal URLs, stop and flag it instead of saving those screenshots.
- Name files sequentially in walkthrough order (`01-<slug>.png`, `02-<slug>.png`, ...).
- If inspecting the live UI reveals that a screen differs from expectations or a flow cannot be reproduced cleanly, update the visual sequence and script so the narration matches reality.
- If the app cannot be run or screens cannot be captured without modifying tracked files, installing tools, running unapproved setup commands, or supplying unavailable credentials or data, note the blocker and list the exact screens and states for the user to capture manually.

Done when every visual beat either has a saved screenshot in the screenshot folder or is explicitly listed for manual capture.

### 5. Deliver the output

Present the deliverable in your response (unless the user asked to write it to a file) using the template below, then give the screenshot folder's path. If it sits inside the project, remind the user it is temporary: delete it once they're done with the screenshots, and keep it out of commits until then.

## Output template

```markdown
## Promotional video transcript

<Complete, ready-to-record voiceover script. Spoken text only — keep timestamps, filenames, technical notes, and commentary out of this section.>

## Suggested visual sequence

| Time | Narration cue | Screen / feature | Interaction to capture | Screenshot |
| :--- | :--- | :--- | :--- | :--- |
| 0:00–0:08 | "<Opening phrase...>" | `<Route or screen>` | <Concrete visual or action> | `<screenshot folder>/01-<slug>.png` |

## Duration estimate

- **Word count:** <N> words
- **Estimated duration:** ~<N> seconds (at ~130–150 words/minute)

## Notes

<!-- Include this section only when there are unresolved uncertainties or manual screenshot steps. -->

- <Uncertainty that could not be established from the repository>
- <Screen requiring manual capture and why>
```
