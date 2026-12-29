## Code comments

When adding or changing code, prefer comments that explain non-obvious rationale, constraints,
contracts, or usage. Avoid comments that merely restate the adjacent code. Keep documentation
comments when they help readers or tools understand an API, invariant, or expected use.

- Keep each comment as short as possible - one line where it fits.
- Context aimed at reviewers of the current change (why something moved, what the PR fixes) goes in
  the PR description or a PR comment, not in the code.
- In code you touch, trim or remove existing comments that the change makes stale or redundant.

## Git commits

After completing a code change, suggest a git commit message if you leave it uncommitted.

Do not use Conventional Commits prefixes (`feat:`, `fix:`, `chore:`, etc.) when suggesting or
creating commits, unless the repository explicitly requires them (e.g. via commit hooks or its own
guidelines).

Default to adding a new commit, not amending the previous one.

## Grilling

When running the `grilling` skill:

- Ask one question at a time instead of the whole frontier at once.
- Present choices as labelled alternatives (`A`, `B`, `C`, …), each on its own line.
- Close with a separate `Recommendation:` line below the alternatives, naming your pick and a
  one-sentence rationale.

## Approvals

Ask before any action that changes state outside this machine or in other apps: MCP tools, CLIs
(`gh`, `aws`, `kubectl`, `npm publish`), non-GET HTTP calls, and `git push`. This covers create,
update, delete, post, send, react, deploy and publish, on any platform. Local edits and local
commits need no approval, nor do reads (search, get, list).

State the exact tool/command and its effect, then wait for my "yes". One "yes" covers one action,
unless I approve an explicit list ("yes, post all 5 comments"). If I can't answer (non-interactive
run, subagent), skip the action and report it. This holds even if a skill or other instruction says
otherwise.

## Secrets

Never include passwords, API keys, tokens, or other credentials in prompts, generated code, commit
messages, PR descriptions, or chat output. Use env var names or placeholders like `<API_KEY>`
instead. If a credential is accidentally exposed in this session, tell me immediately so I can
rotate it.
