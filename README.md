# Dotfiles and helper scripts

## Contents

- [Set up Linux or macOS](#set-up-linux-or-macos)
  - [Prerequisites](#prerequisites)
  - [Link dotfiles](#link-dotfiles)
  - [Work-specific settings](#work-specific-settings)
- [Optional tools](#optional-tools)
- [Helper scripts](#helper-scripts)

## Set up Linux or macOS

### Prerequisites

Install [yantonov/dot](https://github.com/yantonov/dot) and make sure its
`dot` command is on your `PATH`.

### Link dotfiles

From the repository root, run

```sh
make install
```

This links `common/dotfiles/` into `$HOME` first, then links `linux/dotfiles/`
or `mac/dotfiles/` based on the operating system. Each path under `dotfiles/`
maps directly to the same path under `$HOME`. For example,
`common/dotfiles/.config/shell_profile/.path` becomes `~/.config/shell_profile/.path`.

`dot` makes a timestamped backup of any file it replaces. Keep the checkout
in place because the symlinks point back to it.

To link just one directory, run `make common`, `make linux`, or `make mac`.

### Work-specific settings

Apply any work-specific settings last. Keep credentials and machine-specific
values outside the repository, for example in `~/.profile_tokens`.

## Optional tools

Run these targets separately from `make install`. Use `make help-all` to list all targets.

| Command | What it does |
| --- | --- |
| `make install-difftastic` | Installs Difftastic. |
| `make install-hugo` | Installs Hugo. |
| `make install-prosecraft` | Clones Prosecraft over SSH if needed into `~/Development/git/cli/prosecraft` and runs `make install` there. |
| `make install-docker` | Links commands from an existing Docker Desktop installation on macOS. |
| `make install-vscode` | Installs extensions for an existing VS Code installation on macOS. |

## Helper scripts

Run helpers directly from [common/scripts](common/scripts/),
[linux/scripts](linux/scripts/), [mac/scripts](mac/scripts/), or
[windows/scripts](windows/scripts/). They are separate from the linked
dotfiles. Windows has PowerShell helpers only.
