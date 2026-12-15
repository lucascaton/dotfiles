---
name: local-kanban
description: Plan work as a local kanban board of numbered, standalone _tasks/NNN.md tasks, each a thin end-to-end slice that a fresh agent session implements. Use at project start, when breaking down new work into tasks, or when adding tasks to an existing _tasks/ board.
---

# Local kanban

Keep the project's kanban board in the repo: a temporary `_tasks/` folder holding one Markdown file per task, named by the task's number zero-padded to at least three digits (Task 3 lives in `_tasks/003.md`, Task 1042 in `_tasks/1042.md`). Each task is implemented in its own fresh agent session ("implement `_tasks/003.md`"). A task has two states: **to do** while its file exists, **done** once its file is deleted. Each task carries its own working instructions, so it is **standalone**: an agent with no memory of this conversation can read it, do it, commit it step by step, and clean up after itself. The folder is deleted when the last task goes, and recreated the next time new work arrives.

## Steps

When `_tasks/` already has tasks, this run adds a batch to an existing board: read every task first, skip step 1, and keep discovery in step 2 to the new work.

When the repo has no product code yet, the stack decides what the foundations look like. That covers an empty repo and a fresh scaffold holding only a generator's output (`rails new`, `npm create vite`, and the like). Product code exists only if there are commits after the generator's, or source files the generator did not create. In that case, open with a short round of step 2: grill only on what the product is and how it will be built. A scaffold has already fixed the language and framework, so take those as given and ask whether to keep each generated default (database, test framework, linters). That round is done when the user has settled the language, framework, data storage and test tools. Then do step 1, building the foundations from those answers and recording the stack choices as the first ADRs, and resume step 2 for everything else.

### 1. Check the foundations

Tasks lean on the repo's shared context, so it must exist first. Look for each of these:

- App skeleton with the linters and test framework configured.
- A pre-commit hook that runs linters and tests (note its exact command, every task names it).
- `AGENTS.md` with the project's conventions.
- `docs/adr/` with a template ADR.
- `GLOSSARY.md` for domain terms.
- A README product overview.
- Docs for any data or config file formats the app reads.

Report what is missing and offer to create it (use the `domain-modeling` skill for the glossary and ADRs). Done when each item exists or the user has chosen to skip it.

### 2. Discover the product

Grill the user (using the `grilling` skill) on what the app does until every decision a task depends on has an answer. As answers land:

- Record each hard-to-reverse or surprising decision as an ADR.
- Add each domain term to `GLOSSARY.md`.
- Update the format docs when a data shape is settled.

Tasks will cite these files, never this conversation: "per Q22" means nothing in a fresh session, "per [ADR 0005](../docs/adr/0005-...md)" does. Done when the only open questions are inputs only the user can supply (gitignored local config/secrets, env vars, exported data), which become Task 0, or design questions the user wants the implementing agent to investigate.

### 3. Draft the breakdown

Cut the work as **Elephant Carpaccio**: each task is a thin vertical slice through every layer it touches (UI, logic, storage) that leaves the app working with one more outcome someone can see or run. Each task builds on the one before, so the board as a whole grows toward the bigger goal.

Propose a numbered list. For each task: title, blocked by, blocks, one-line goal naming the outcome it delivers.

- **Task 0** is the user's own work: populating real config, exporting real data, anything an agent cannot do. It blocks every task that needs that data, so later tasks are developed and checked against the real thing.
- On a new board, the first task is the walking skeleton: the thinnest path that runs end to end, carrying the scaffolding cleanup, persistence and shared constants it needs. Later tasks extend that path in dependency order, each building only the infrastructure it uses.
- Size each task to fit one fresh session. To cut one thinner, take happy path before edge cases and failures, one case before many, fixed values before configurable ones, manual before automated. Each numbered step inside a task is roughly one commit.
- On an existing board, number new tasks after the highest number ever used, deleted ones included (`git log --name-only -- _tasks`), so a number never points at two tasks. Wire their edges to the open tasks they block or depend on.

Ask whether the tasks are thin enough and the blocking edges are right, and iterate. Done when every task's goal names an outcome someone can see or run, and the user approves the list.

### 4. Write the tasks

Create `_tasks/.prettierrc.json` containing `{ "proseWrap": "never" }` if it's missing, then one `_tasks/<NNN>.md` per task from the [template](#task-template). Make each task standalone:

- Name exact file paths, class and method names, constants with their values, config keys, and example YAML/JSON.
- Link ADRs, docs and other tasks by relative path.
- State each dependency choice with its reason (why this library, or standard library over a third-party package).
- Spell out seams between tasks (e.g. fields, routes, or config keys a later task will model that this task should tolerate or stub).
- The first task that needs a tool says to set it up if missing ("set up the minimal Playwright harness if not yet configured").
- Point at the real data supplied by Task 0 as the working dataset, while keeping automated tests on explicit fixtures.
- Phrase an open design question as an investigation step naming the options to evaluate.
- Testing names concrete scenarios (edge dates, boundaries, failure cases), split by test tool.
- Manual verification walks the slice's outcome as a person would: each step names the command to run or the page to open, the action to take, and the result to expect.

Done when every task passes the standalone check: no reference to this conversation, every `Blocks` edge has a matching `Blocked by` edge in the other task, and every cited path exists or is created by an earlier task.

### 5. Hand off

Suggest a commit message: `Add implementation tasks (temporary files)` for a new board, or `Add Task <N> for <goal>` when adding to one. Then tell the user how to work the tasks: start a fresh session per task, pick any task whose `Blocked by` is `None`, and tell the agent to implement `_tasks/<NNN>.md`.

## Task template

```markdown
# Task <N>: <Imperative title>

## Dependencies

- **Blocked by:** [`_tasks/<NNN>.md`](./<NNN>.md), ... | None
- **Blocks:** [`_tasks/<NNN>.md`](./<NNN>.md), ... | None

## Goal

<One paragraph: the outcome this task adds (what someone can see or run once it lands), how it builds toward the bigger goal, and links to the ADRs it implements.>

## Scope & Implementation Details

Keep each numbered step in its own self-contained commit when it changes code. Run `<pre-commit command>` to run linters/tests before committing changes. After each commit, stop and ask the user to review it. Continue only after they respond.

1. **<Step title> (`<path/to/file>`):**
   - <Concrete detail>
   - <Concrete detail>

2. **<Step title> (`<path/to/file>`):**
   - <Concrete detail>

## Testing

- **<Unit/request test tool>:**
  - <Scenario to cover>
- **<Browser test tool>:**
  - <End-to-end flow to cover>

## Manual verification

1. <Command to run or page to open> - <action to take> - <result to expect>

---

After finishing up all steps from the "Scope & Implementation Details" section and confirming this task is fully done, give the user the "Manual verification" steps, updated to match what was actually built, so they can see the slice working for themselves. Then delete this task's file and update any other tasks that reference it: drop it from their `Blocked by` (write `None` when empty), reword any text that points at it so it stands alone, and add any follow-up work this task surfaced to the task it belongs to.
```

For Task 0, replace `## Scope & Implementation Details` with `## Checklist`: the items the user fills in, each naming the file, the keys, and the values to gather. Leave out the commit preamble, `## Testing` and `## Manual verification`.

## Keeping tasks current

Tasks are living specs until they are deleted. When implementation or real data turns up something new (a file format quirk, a rule that needs an exception, a follow-up), edit the affected tasks in a small separate commit so later sessions pick it up. When a change departs from an ADR or a task's stated rule, suggest a new ADR.

## Required skills

This skill calls two skills from [mattpocock/skills](https://github.com/mattpocock/skills):

- [`domain-modeling`](https://www.skills.sh/mattpocock/skills/domain-modeling) for the glossary and ADRs.
- [`grilling`](https://www.skills.sh/mattpocock/skills/grilling) for product discovery.
