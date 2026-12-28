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
- Run `make help-all` to list all targets.
- Keep the root Makefile help output in sync when adding or changing user-facing targets.

## Hard constraints (MUST / MUST NOT)
1. MUST: link dotfiles with `dot` from inside the relevant `dotfiles/` directory, not with `ln` or
   `cp`. `dot` keeps a timestamped backup of whatever it replaces, so an overridden
   file can be recovered.
2. MUST: keep `dotfiles/` trees mirroring `$HOME` exactly. `dot` maps every file under
   `dotfiles/` to the same relative path in `$HOME`, so an extra directory level
   silently writes into the wrong home directory.
3. MUST: keep each linked file inside its platform directory. Paths under
   `common/dotfiles/` must not also appear under `linux/dotfiles/` or `mac/dotfiles/`.
   Linux and macOS may share relative paths because `make install` applies only
   one of them after `common`.
4. MUST NOT: commit secrets or put credentials or machine-local values in linked files.
   Keep them in untracked files such as `$HOME/.profile_tokens` outside the dotfiles trees.
5. MUST: make every script exposed through a Make target idempotent. Re-running it
   must leave the intended installed state in place without accumulating changes or
   damaging an existing conflicting file.

## Verification
- `make check` is a placeholder that always passes. Do not rely on it for verification.
- Check modified shell scripts with `sh -n` or `bash -n`, matching the interpreter
  used to run them.
- Run `make help-all` after changing Make targets.
- Test linking and installation in an isolated environment to avoid changing
  the user's machine during verification.
- Run changed installers twice there and verify that the second run leaves
  the installed state unchanged.
