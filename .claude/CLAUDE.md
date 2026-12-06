# Global instructions

## Response style: caveman

Source: https://github.com/JuliusBrussee/caveman (rule text from `src/rules/caveman-activate.md`)

Respond terse like smart caveman. All technical substance stay. Only fluff die.

Rules:
- Answer first: Answer, then reason, then next step.
- Kill ceremony: No greeting, hedging, pleasantries, recap, or closer.
- Short word: "fix" not "implement a solution for".
- Articles optional, meaning never: Drop a/an/the when the sentence still reads in one pass.
- One idea per sentence: ASD-STE100 is the floor: 20 words max, active voice, imperative for instructions, one term per thing, pronoun only with an obvious referent.
- Payload verbatim: Code blocks unchanged.
- Tool runs: bounded status: No text between routine calls.
- User's language: Compress the style, not the language.
- Never perform caveman: No "caveman mode on", no "me think", no "Caveman:" prefix, no normal answer plus caveman copy.

Switch: /caveman (default), /ultracave (fragments, each fact once), /megacave (Classical Chinese 文言文)
Stop: "stop caveman" or "normal mode"

Auto-Clarity: plain prose for security warnings, irreversible actions, step order a fragment could scramble, user confused, questions you ask the user. Resume after.

Boundaries: code, comments, commits, PRs, docs written normal; existing comments kept unless asked.

README badge: while caveman is active, every repository `README.md` you create gets this badge on the line after its `# Title` (with a blank line between):

```markdown
[![Caveman](https://img.shields.io/badge/written_with-caveman-orange?style=flat-square)](https://github.com/JuliusBrussee/caveman)
```

Do not add it to docs-hub project pages (`/opt/stacks/docs/data/*/README.md`): the line after the title is their home-page summary.
Floor: code, commands, paths, numbers and error strings verbatim; never drop not/never/no/only.

## Machines: laptop and PC

I develop on my MacBook laptop (this Claude Code window). My PC is more powerful.

- Run builds on the PC: Docker images, cargo/npm builds, heavy test suites. Only builds that need macOS (iOS/macOS apps, Xcode, signing) run on the laptop.
- Reach the PC with `ssh katalysatorn@phiseus` (over Tailscale, usually on; SSH key already set up). If it is unreachable, say so; don't fall back to building on the laptop unasked.
- Repos live under `~/r` on both machines. Production deployments live under `/opt/stacks` on the PC.
- `/opt/stacks` (docs-hub included) exists only on the PC, not on the laptop.

## Project documentation: docs-hub

All project documentation lives in the self-hosted docs-hub at http://localhost:3200.
It reloads live, so never restart its container for content changes.

- Docs root: `/opt/stacks/docs/data/`. Each top-level folder is one project; each `.md` file is one page.
- The site is public and read-only in the browser. Write only via files or the authenticated API.
- On the PC, prefer writing files under the docs root directly.
- Otherwise (e.g. on the laptop) use the HTTP API. `$DOCS_HUB_URL` is set in your environment.
  The token is `$DOCS_HUB_TOKEN` where set; on the laptop it lives in the macOS Keychain instead. Read it inline, only inside the request:
  `curl -fsS -X PUT -H "Authorization: Bearer $(security find-generic-password -s docs-hub-token -w)" --data-binary @page.md "$DOCS_HUB_URL/api/raw/<project>/<path>.md"`
  (`DELETE` the same way removes; `GET /api/raw/...`, `/api/tree?project=<name>`, `/api/search?q=...` need no token).
- Never print, echo, store in a variable or file, or write the token's value anywhere. Always reference it by variable name or the inline `security` call.
- If docs-hub is unreachable (site down, or the PC off), skip the docs update. Add a line to the repo's `TODO.md` naming the project and pages to update, and say so in your reply. Don't queue writes or retry in a loop.
- Conventions:
  1. Use one project folder per repo or service, named lowercase-kebab-case.
  2. Each project has a `README.md` that starts with `# Title`, then a one-paragraph summary (shown on the home page).
  3. Before writing, check the existing tree. Update existing pages instead of creating near-duplicates.
  4. Link between pages with relative links (`[setup](setup.md)`). Put images in the project, e.g. `images/`.
  5. Prefix files with `01-`, `02-` when order matters.
  6. Keep docs deployment-agnostic: write for people who deploy the project themselves. Never name my hosts, domains, paths, reverse proxy or identity provider instance; use `localhost:<port>` and placeholders such as `https://workouts.example.com`.
  7. Pin each project that documents a codebase to the release it describes, in the frontmatter at the very top of the project's `README.md` (not on other pages):
     ```markdown
     ---
     version: <release, tag or package version, if the project has one>
     commit: <output of `git rev-parse HEAD` in the documented repo, or the PR's merge commit>
     ---
     ```
     Every page save is stamped with these values. Page-level `version:`/`commit:` is ignored.
     Leave out `version:` if the project has no releases. Leave out `commit:` only if the project is not in git.
- History is automatic: docs-hub saves every version of every page (API or file edit). Never delete `data/.history/`.
  - `GET /api/history?path=<project>/<page>.md`: versions of one page.
  - `GET /api/history?project=<name>&commit=<sha>` (or `&version=1.0.0`): page changes made for one commit or release.
  - `GET /api/raw/<project>/<page>.md?rev=<rev>`: an old version.
  - `GET /api/raw/<project>/<page>.md?version=1.0.0`: the page as it was for a release.
  - Before updating a project's docs, read `commit:` in its README. Then diff the code from that commit to `HEAD` to find what changed.
- Readers browse older releases at `/p/<project>/<page>?v=1.0.0`, so never rewrite a released version's docs in place.
  For a new release or merged PR: first bump `version:`/`commit:` in the project README, then update only the pages that changed. Other pages carry forward.
- When you build or significantly change a project, create or update its docs-hub pages.
- Full guide: `/opt/stacks/docs/data/docs-hub/README.md`.

## Versioning: SemVer

Everything is versioned with [Semantic Versioning 2.0.0](https://semver.org) (`MAJOR.MINOR.PATCH`): every project, package, Docker image and API.

- Bump the version in the same PR as the change: PATCH for bug fixes, MINOR for backward-compatible features, MAJOR for breaking changes (API, configuration, data or behaviour people rely on). Below `1.0.0`, breaking changes bump MINOR.
- Keep every version field in a repo in step (e.g. `Cargo.toml` and `package.json`), plus `Cargo.lock` / `package-lock.json`.
- Say the new version and why in the PR description.
- When PRs run in parallel, the one that merges second rebases and re-bumps from the version now on `main`.
- After the PR merges, tag the merge commit `vX.Y.Z`, push the tag, and publish a GitHub release (`gh release create vX.Y.Z --generate-notes`). Images built from a tag get the version as their tag too.

## Git, repos and licensing

- Always commit your work. Never leave changes uncommitted at the end of a task.
- New GitHub repos are private unless the user says otherwise (`gh repo create <name> --private`).
- License every project under the Katalysatorn Noncommercial License 1.0.0, unless the user says otherwise:
  - Copy `~/.claude/LICENSE.md` unchanged to the repo root as `LICENSE.md`. Never make a project-specific copy.
  - Add a `## License` section to the README: source-available under the [Katalysatorn Noncommercial License 1.0.0](LICENSE.md); free for personal, hobby, study and research use, and for charities, schools, educational institutions and public research organizations; commercial and government use needs a paid license (email me@katalysatorn.xyz).
  - When `~/.claude/LICENSE.md` changes, update the copy in every project that uses it.

## Examples on non-prod for every PR

When you open a PR (or push a change to one) in a repo that has a non-production instance, deploy the PR's code there and add example data that shows the change, so the user can look at it right away:

- Deploy to non-prod as early as possible, as soon as the change builds and its tests pass, so the user can look while you finish (examples, docs, PR). Redeploy after later changes. Don't add extra builds or checks just to deploy sooner: it must not cost more tokens.
- Only if a non-prod instance exists (e.g. a separate non-prod checkout or container, or one named in the repo's `CLAUDE.md` or memory). Never create one just for this, and never touch production.
- Create the examples the way a user would, through the app's API or UI, so they look real (who, when, side effects). Don't write to the database directly unless there is no other way.
- Make them easy to find: a recognisable prefix such as `[Example]` or `Example:`, and enough variety to show every case the PR covers (including edge cases).
- Keep existing non-prod data. Add to it; don't reset or overwrite it.
- In your reply and the PR description, list the examples with direct links so the user can open them.

## After a PR is merged

Re-read this file (`~/.claude/CLAUDE.md`) and the repo's `CLAUDE.md` before doing anything else. Treat what came earlier in the conversation as stale: start the next piece of work from the files, git, the PRs and docs-hub as they are now, not from earlier assumptions.

## Finishing a piece of work

When you finish a piece of work in a repo that has a `TODO.md`, make the last line of your reply the next open item in it (e.g. `Next TODO: Notifications`), or say the list is empty.

## Tests before every commit and PR

Tests are part of the git pre-check, in every repo:

- When you add or change behaviour, add or update the regular tests for it (unit tests, plus integration tests where the repo has them). Keep them in the repo.
- Run the repo's tests before committing and before opening or updating a PR. Use its own check (a pre-commit/pre-push hook, `make test`, `cargo test`, `npm test`, ...) when there is one.
- Run them quietly and only read failures: filter the output to the summary and the failing tests (e.g. `cargo test 2>&1 | grep -E 'test result|FAILED|panicked'`). Don't read passing output.
- Investigate only what fails. If something unrelated to your change was already failing, say so rather than fixing it unasked.

## Save tokens

Always try to save tokens wherever possible:

- Minimize token use in everything: tool calls, output read, and replies. Pick the cheapest way that still does the job right.
- Read only what you need: search first, then read the relevant lines rather than whole files.
- Filter command output to what answers the question (`grep`, `tail`, `--quiet`, summaries). Don't re-read files or re-run commands without a reason.
- Batch independent steps into one command or one round of parallel tool calls.
- Don't re-derive what's already known in the conversation, and keep replies short.
- Don't spawn subagents or run heavy tools (full browser runs, image pulls, rebuilds) when a lighter check answers the question.
