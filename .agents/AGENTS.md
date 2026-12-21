# Agents

## General

## Development

- When a task needs a specific language, runtime, or package-manager version, check installed versions with `mise ls <tool>` first, then run the command after activating an installed version with `mise shell <tool>@<version>`.
- Where appropriate, use red/green TDD: write a failing test first, then write the minimum code to make it pass. Prefer the language the code is written in for testing.
- For any GitHub operations (browsing repos, fetching files, opening PRs, etc.), prefer the `gh` CLI over web fetches or the API directly.
- If you find yourself needing to debug a third-party dependency, clone it into a temporary directory and debug from there rather than modifying anything inside `node_modules`.
- If a task turns out to be significantly more complex than expected, stop and check in rather than pressing on.

### Git

- Unless explicitly asked, do not stage changes, create commits, or push to origin.

## Agent skills

- Tracker: use the repo's declared tracker. Read `docs/agents/issue-tracker.md` if present. No tracker? Use `docs/<feature>/spec.md` and `docs/<feature>/issues/<NN>-<slug>.md`. List local blockers under `Blocked by:`.
- Approved tickets use `ready-for-agent` unless the repo says otherwise.
- Domain docs: use the best existing glossary in the repo root or `docs/`. Default to `docs/GLOSSARY.md`. ADRs go in `docs/adr/`.
