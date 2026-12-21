# monke

The CLI of the operator's Fedora Sway Atomic machines (Monkeyworks). It is one bash script that wraps the machine's
own tools. It prints each command before it runs it, so the person sees what it does and can do it by hand.

- `+ cmd`: a command that changes something
- `? cmd`: a check, which changes nothing

The full reference (each command, `help`'s two models, the config, how the image ships it) is `monke.md`. The image
installs it at `/usr/share/doc/monkeyworks/monke.md`.

## The commands

| Command | What it does |
| --- | --- |
| `status` | The system (booted, staged, rollback), the installed apps, and the app updates there are |
| `update [everything\|system\|apps\|settings]` | Updates. With no argument it asks, and Enter is everything |
| `rollback` | The previous system boots next. Apps are not rolled back |
| `restart` | Restarts the machine, after asking |
| `help ["<question>"]` | A chat about the machine in pi: a local model on the laptop, or the main model online |
| `init` | Sets up a new person, step by step: the mesh, the vault, GitHub, the dotfiles, backup |
| `wtf [all]` | The main keys at a glance, read live from the person's sway config |
| `version` | The version |

Each person can call it by their own name: a symlink to `/usr/bin/monke` in their dotfiles. It names itself by the
name it was called by.

## The files

| Path | Installed at | What it is |
| --- | --- | --- |
| `bin/monke` | `/usr/bin/monke` | The script |
| `etc/monke/config` | `/etc/monke/config` | The config for every person. `~/.config/monke/config` is read after it |
| `libexec/monke-keys` | `/usr/libexec/monke-keys` | Reads the person's sway key bindings |
| `libexec/monke-model-fetch` | `/usr/libexec/monke-model-fetch` | Downloads `help`'s local model |
| `systemd/monke-model.service` | `/usr/lib/systemd/system/` | Runs the download on the first boot that is online |
| `share/monke/*.md` | `/usr/share/monke/` | `help`'s prompts |
| `monke.md` | `/usr/share/doc/monkeyworks/monke.md` | The reference |

## Work on it

`just check` runs `scripts/check.sh`: shellcheck (in a pinned image) and the tests in `.tests/`. The tests run each
command with stub tools, so nothing touches the machine, the network or a vault. CI runs the same file
(`.github/workflows/checks.yml`).

## Ship

1. Push a tag `v*`. `release.yml` runs `scripts/dist.sh`, which puts the files at their install paths in
   `monke.tar.gz`, with `SHA256SUMS`, and makes a GitHub release.
2. The monkeyimage recipe's `monke` stage takes the latest release at each build and checks its `SHA256SUMS`. So a
   new tag reaches the image at the next daily build.

License: Apache 2.0.
