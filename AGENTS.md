# AGENTS.md

## Project
Dot files and helper scripts for the author's machines, kept in one repo so a new
machine can be brought up by linking files instead of copying them.
Stack: POSIX shell (`sh`/`bash`, `powershell` on Windows), no build system; files are
linked into `$HOME` with the `dot` tool.

## Layout
- `common/dotfiles/`, `linux/dotfiles/`, `mac/dotfiles/` — directories meant to be
  linked into `$HOME` by `dot`; the directory tree under `dotfiles/` mirrors `$HOME`.
- `common/scripts/`, `linux/scripts/`, `mac/scripts/`, `windows/scripts/` — helpers that
  are **not** linked; they are run in place or copied by hand.

## Starting a session
Work lives in `bl` tickets: one committed `backlog.md` derived from `.tickets/`, so the
tracker stays in the repo and never drifts from the code.
- `bl available` — claimable tickets (open, deps satisfied)
- `bl started` — tickets in progress
- `bl show <id> --json` — one ticket in full
- `bl help` — the full command surface

## Commands
- Link one set of dot files: `make common`, `make linux`, `make mac`
  (each runs `dot link` inside that directory's `dotfiles/`; the target is `$HOME`)
- **Full verification: `make check`** — currently a placeholder that only echoes
  `ALL CHECKS PASSED`. No target detects the platform: you choose which directories to link.

## Definition of Done
A change is done only when:
- `make check` is green, and the links for the directory you changed were confirmed with
  `dot check` from inside that `dotfiles/` directory (`cd linux/dotfiles && dot check`).
- The changed script was run once, or the reason it could not be run is stated.
- The ticket is closed with `bl done <id>`.

NOT done: "the file is written", "looks right", "works on my machine".

## Hard constraints (MUST / MUST NOT)
1. MUST: link with `dot` from inside the relevant `dotfiles/` directory, not with `ln` or
   `cp`. `dot` keeps a timestamped backup of whatever it replaces, so an overridden
   file can be recovered.
2. MUST: keep `dotfiles/` trees mirroring `$HOME` exactly. `dot` maps every file under
   `dotfiles/` to the same relative path in `$HOME`, so an extra directory level
   silently writes into the wrong home directory.
3. MUST: keep every file that `dot` links **inside** its platform directory, and never
   link the same `$HOME` path from two platform directories. `common` is applied first,
   then `linux` or `mac`; an overlap makes the order, not the intent, decide the result.
4. MUST NOT: add credentials or machine-local values (tokens, hosts, keys) to a linked
   file. The README's rule is that such things live in `.profile_tokens` and other
   untracked files, because this repo is public.
5. MUST NOT: commit secrets, and never in `dotfiles/` — see rule 4.

## Work rules
- **WIP=1.** Claim one ticket at a time: `bl start <id>`, and close it with `bl done <id>`
  before claiming another.
- Stay inside the claimed ticket. Record any other problem with `bl add "<title>"` and
  continue.
- Priority order: correctness → performance → style.

## Escalate to human (stop and ask)
- Changing which `$HOME` paths are linked, or moving files between `common`/`linux`/`mac`.
- Deleting anything from a `dotfiles/` tree (the file disappears from `$HOME` on the next
  `dot link`, and `dot` does not remove the old link).
- New external dependency or tool.
- Anything that affects credentials, tokens, or keys.
