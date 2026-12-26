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

## Link targets
- `make common`, `make linux`, and `make mac` link the corresponding dotfiles.

## Install targets
- `make install-difftastic` runs `common/scripts/install/install-difftastic.sh`.
- Keep the root Makefile help output in sync when adding or changing user-facing targets.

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
6. MUST: make every script exposed through a Make target idempotent. Re-running it
   must leave the intended installed state in place without accumulating changes or
   damaging an existing conflicting file.

