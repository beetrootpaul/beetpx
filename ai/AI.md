# AI.md

> **This file may be outdated.** Markdown files in this repository are updated
> only when the user asks for it, not along with every change to the code (see
> "Working agreement"). The rules below apply regardless. Where a description
> of the repository disagrees with the code, trust the code.

Starting point for AI coding assistants (Claude, OpenAI Codex, etc.) working
in this repository.

`AGENTS.md` and `CLAUDE.md` in the repository root are symlinks to this file,
`ai/AI.md`. Edit `ai/AI.md` itself; do not replace the symlinks with regular
files.

## Working agreement

- The user should be the main author of ideas in the codebase.
- Roles the user wants AI for:
  1. **Code review** - review code the user wrote and suggest improvements.
  2. **English writing help** - write or polish English text, e.g. READMEs,
     other MDs, or documenting comments in the code, since English is not the
     user's native language.
  3. **Mundane, repetitive, non-creative tasks** - e.g. renaming dozens of
     files, or refactoring code in ways that IDE tooling does not support well.
- Writing implementation code is fine when the user names the file/API and the
  scope. Do not invent architecture or widen API surface on your own.
- **Do not update Markdown files along with other changes.** When a change to
  the code makes a `.md` file in this repository inaccurate, e.g. because the
  BeetPx API changed, leave that file as it is. From time to time the user
  explicitly asks for the Markdown files to be brought up to date, and only
  then may you update them. This covers every Markdown file here, including
  this one, `ai/rewrite_status.md`, and the READMEs. Editing one because the
  user asked for that particular edit is fine, as always.
- Never install packages or tools (e.g. via `brew`, `npm`) without the user's
  explicit permission first.
- Never run scripts (e.g. the examples' `run.sh`). Tell the
  user which script to run and with what arguments instead.
- Never commit, amend, or push, whether with git or with jj, unless one of the
  two exceptions below applies. This is a colocated jj repository, and the
  user owns all version-control operations: do not create, describe, rewrite,
  abandon, or move changes or bookmarks (e.g. `jj new`, `jj describe`,
  `jj commit`, `jj squash`, `jj abandon`, `jj bookmark ...`, `jj git push`).
  Read-only commands such as `jj log`, `jj diff`, `jj show`, and `jj status`
  are fine. Edit the working tree and report what changed; jj snapshotting
  those edits into `@` is expected.
- The first exception is an explicit request from the user, e.g. "commit
  that" or "desc it". Then you may run `jj commit` (when asked to commit) or
  `jj describe` (when asked to describe), with jj rather than git. The request
  covers that one operation only: it is not a standing permission for the
  rest of the session, and it does not extend to any other operation from the
  list above. Never read such a request into anything less explicit, e.g.
  into "done" or "looks good".
- The second exception is Claude Code on the web, i.e. when
  the `CLAUDE_CODE_REMOTE` env var is `true`. There, commit your work in small
  steps with plain `git commit` and push it with plain `git push` to your own
  `cc/...` or `claude/...` branch. Nothing more: never amend, squash, rebase, merge, reset,
  cherry-pick, or force-push, even for commits that are not pushed yet, and
  never push to any other branch.
- End every commit message you write with an `Assisted-by: LLM (<model>)`
  trailer, where `<model>` is the exact ID of the model you run as, e.g.
  `Assisted-by: LLM (claude-opus-5-5)`. Do not add `Co-Authored-By:` or
  `Claude-Session:` lines.
- Keep commit messages in the style of the existing ones: look at a few recent
  commits first and match how short they are.

## Licensing and third-party code

The Odin code in this repository is released under the zlib license (see
`LICENSE`). `README.md` additionally reserves the "BeetPx" name and logo, which
the code license does not cover.

- **Keep the copyright year in `LICENSE` current, without being asked.** The
  notice reads `Copyright (c) 2026 Beetroot Paul`. Whenever you make a
  substantive change to this repository's own code or docs, compare the end
  year of that notice against the current year. If the current year is later,
  extend the notice to a range (`2026-2027`, then `2026-2028`, and so on) in
  the same change, and mention it in your summary. Determine the current year
  from the system date reported in your environment - **never** from your own
  training data, which is routinely out of date. Leave the `LICENSE` files
  under `v0.56.1-for-reference/` alone; those notices are frozen.
- **Never add, vendor, or propose a third-party library, code snippet, font, or
  asset without first identifying its license, stating it explicitly, and
  asking for permission.** This is part of the "never install packages without
  explicit permission" rule, not separate from it.
- Acceptable licenses are permissive ones that are safe to ship inside a
  closed-source commercial game: zlib, MIT, MIT-0, BSD-2-Clause, BSD-3-Clause,
  ISC, Unlicense, CC0, or public domain. Apache-2.0 is usable, but flag its
  `NOTICE`/attribution obligations before it is adopted.
- **Do not introduce copyleft or source-available dependencies**: GPL, LGPL,
  AGPL, MPL, BUSL, PolyForm, SSPL, or any non-commercial (e.g. CC BY-NC)
  terms. Raise it with the user instead. LGPL is doubly unsuitable here,
  because Odin links statically by default.
- Do not copy code from other engines, frameworks, tutorials, or Stack
  Overflow into this repository. This includes generated code that reproduces
  a known implementation. If any contribution is derived from an external
  source, say so and name the source and its license.
- When vendoring is approved, keep the upstream license file next to the
  vendored code and record it in the project's third-party notices.
- Do not add per-file license headers unless asked to.
- `v0.56.1-for-reference/` keeps its own MIT `LICENSE` files. Do not relicense,
  rewrite, or remove them.
- Planned adapter dependencies and their licenses at the time of writing: SDL3
  (zlib) and miniaudio (dual MIT-0 / public domain); Odin's own `core`/`vendor`
  packages are BSD-3-Clause. Re-verify the current license at the moment of
  vendoring rather than trusting this list.

## Repository state

This checkout is on branch `odin`: a from-scratch Odin rewrite of BeetPx, at
an early stage.

**Read `ai/rewrite_status.md` at the start of a session.**
It records what already works, what is temporary, and what has not started,
so you do not have to re-derive that from the code. The file describes the
repository as of the last change that touched it, so the changes it may not
cover yet are the ones after that:

```sh
jj log -r 'heads(::@ & files("ai/rewrite_status.md"))..@'
# Without jj (this misses the uncommitted working-copy change):
git log "$(git log -1 --format=%H -- ai/rewrite_status.md)..HEAD"
```

Like every Markdown file here, it is updated only when the user asks for it
(see "Working agreement"), so do not update it along with your own changes.
When the user does ask, bring all of it up to date, including its "Last
updated" line, because the lookup above will treat everything before that
change as covered. Keep it a snapshot of the present, not a changelog.

Record in it only what the code does not already say: intent, the reasons
behind decisions, rejected alternatives, known problems, and what has been
verified and when. For anything a quick read of a file answers (flag lists,
proc names, the step-by-step logic of a proc), point to that file instead of
restating it, since a restated copy goes stale as soon as the file changes.

The repository layout:

- `beetpx/` - the engine; the root of the `beetpx` collection. Each
  subdirectory is a package:
  - `bpx/` - the main API: the game loop, the platforms, input, assets,
    sprites, timers, colors, palettes, and utils. Games import it as
    `import "beetpx:bpx"`.
  - `bpxd/` - the drawing API, used from `on_draw`. Games import it as
    `import "beetpx:bpxd"`.
  - `internal/` - shared state and types (e.g. the canvas) that games are not
    meant to use.
  - `beetpx.js` - the JavaScript half of the web platform.
- `examples/` - example games, one per directory (e.g. `basic/`), the shared
  `assets/` directory, the `index.html` that hosts the web build, the scripts
  that check, format, and run them, and a `README.md` that lists the examples
  and explains how to run them. When you add, rename, or remove an example,
  update the `examples` list in each of the scripts. The list in
  `examples/README.md` waits, like any other Markdown file, until the user
  asks for it to be updated. Each entry there links to the example's main file
  with the directory name as the link label, followed by a one- or
  two-sentence description of what the example shows.
- `scripts/` - scripts that check, test, and format `beetpx/`, and print the
  docs of its public API.
- `ai/` - this file, `rewrite_status.md` (see above), and
  `rewrite_braindump.md`, a design braindump for the rewrite. Read the
  braindump for context, but treat it as a **non-binding draft**: do not quote
  it as a rule the user must follow, and do not edit it unless asked.
- `v0.56.1-for-reference/` - frozen snapshots of the previous TypeScript
  engine, its examples, and its project generator, kept only to inspect
  behavior while porting. Do not modify them, and do not run `npm install`
  there (`beetpx`'s `postinstall` runs `npx playwright install`). Their husky
  hooks were removed on purpose.

## Toolchain

- `odin` is already on PATH (homebrew, `dev-2026-09`). Games run on the web
  (`js_wasm32`) and on macOS (`darwin_arm64`). `scripts/check.sh` also
  type-checks `linux_amd64` and `windows_amd64`.
- `ols` (language server) and `odinfmt` (formatter) are on PATH and are also
  used through the `danielgavin.ols` VS Code extension. `scripts/format.sh`
  and `examples/format_all.sh` run `odinfmt` from PATH (tell the user to run
  them, as with the other scripts). Their configuration is checked in at the
  repo root: `ols.json` (registers the `beetpx` collection) and `odinfmt.json`
  (80-column lines, LF line endings). Write Odin code that already conforms to
  those settings.
- Shared editor settings live in `beetpx.code-workspace`. `.vscode/` is
  gitignored and meant for personal, untracked settings, so do not put shared
  configuration there.
- No CI and no linter are configured. Tests use `odin test` with
  `core:testing`; `scripts/test.sh` runs them (see "Tests" below).

## Odin language

Whenever you work with Odin, use these as references rather than relying on
recall, since Odin changes often and training data goes stale:

- **Language overview** - the guided tour of the language: syntax, semantics,
  packages, and conditional compilation (file suffixes, `#+build` tags,
  `#config`/`-define`). Start here for "how does Odin do X":
  https://odin-lang.org/docs/overview
- **Official demo** - the reference for code style and idiomatic constructs:
  https://raw.githubusercontent.com/odin-lang/Odin/refs/heads/master/examples/demo/demo.odin
- **Official examples repository** - short, practical programs showing how to
  do specific things, including SDL3 and WASM (which is what the platform
  adapters need). Browse it before designing anything platform-related:
  https://github.com/odin-lang/examples
- **Local Odin installation** - the authoritative source for the standard
  library and the bundled `vendor` packages (e.g. `vendor:sdl3`,
  `vendor:miniaudio`). It always matches the installed compiler, unlike the
  web. Find it with `odin root`, then read the `.odin` sources under
  `base/`, `core/` and `vendor/`. Prefer it over the web for any question
  about an API's signatures or behavior. Note that the Homebrew install does
  not ship `examples/`, so the demo and the examples repository above are
  web-only.
- **Package documentation** - a browsable index of the same `base`, `core` and
  `vendor` packages, generated from their sources. Handy for discovering what
  exists; when it differs from the local sources, trust the local sources:
  https://pkg.odin-lang.org/

## Code conventions

- **Narrowest visibility by default.** Mark a declaration
  `@(private = "file")` unless another file needs it; then `@(private)`
  (package-wide). Make it public only when another package needs it.
- **Games see only `bpx` and `bpxd`.** The public API is declared directly in
  those packages, not re-exported through aliases from other packages, so
  that `odin doc` shows it along with its documenting comments
  (`scripts/doc.sh` prints it). In `bpx`, palette names start with `p_` and
  util names with `u_`.
- **Private names start with `_`**, whether file-private or package-wide.
- `@(export)` is only for symbols an outside host calls by name, such as
  `step` for `odin.js`. It does not change Odin-level visibility.
- **Comments and docs describe the code on its own terms.** BeetPx Odin will
  ship as the next release of BeetPx, so it has to stand on its own. Do not
  explain anything by reference to v0.56.1, the TypeScript engine, or earlier
  iterations of the code. Consulting `v0.56.1-for-reference/` while porting
  is fine; it just must not leak into what gets written.
- **Base documenting comments on the v0.56.1 ones.** When the thing you
  document has a counterpart in `v0.56.1-for-reference/`, find its documenting
  comment first and reuse its wording to a reasonable extent, instead of
  writing a new one from scratch. Adapt it to the Odin code: drop what does
  not apply here (e.g. options that were not ported, TSDoc tags, links to
  things that do not exist yet), correct its English where needed, and add
  what is specific to the Odin version.
- **Keep comments short.** Look at the comments nearby and mimic their style.
- **Names of `(x,y)` pairs** follow what is known about them:
  - Two of them in no known order are `xy_1` and `xy_2`. Either one may hold
    the greater elements, e.g. `xy_2` may be the top-left one.
  - When it is known which one is the top-left and which the bottom-right,
    the former gets `_min` and the latter `_max`: `xy_min`, `x_min`, `y_min`,
    and `xy_max`, `x_max`, `y_max`.
  - When it matters whether a bound of a range is inclusive or exclusive,
    e.g. to iterate from `x_min` to `x_max - 1`, it also gets `_incl` or
    `_excl`: `x_min_incl`, `y_max_excl`.

## Tests

- Tests for `foo.odin` go next to it, in `foo.test.odin`, in the same package.
  The `.test` part of the name is only a convention; the compiler does not
  treat it specially.
- Every test file starts with `#+test`, so that only `odin test` compiles it.
  Other builds, `odin check`, and `odin doc` skip it entirely. This keeps
  `core:testing`, which does not compile for `js_wasm32`, out of game builds,
  and keeps test procs out of the docs.
- Being in the same package, tests can reach `@(private)` (package-wide)
  code, but not `@(private = "file")` code.
- Test procs share the namespace of the package they test, so their names
  must not collide with the package's own names.
- Test procs cannot be `@(private)` (the compiler rejects it), so they are the
  one exception to the narrowest-visibility rule. Helpers in test files still
  follow it.
- `scripts/test.sh [--watch]` runs `odin test` for every package under
  `beetpx/` that has a `*.test.odin` file, with the same lint flags as
  `scripts/check.sh`, since `odin check` skips the test files. Like the other
  scripts, tell the user to run it rather than running it yourself.
