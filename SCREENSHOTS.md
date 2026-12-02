# Imperium screenshots

[English README](./README.md) · [Русский README](./README.ru.md)

Captured in Zsh with Powerline enabled, using Cascadia Mono in Alacritty on WSL.

## Git and compact history

The branch is two commits ahead of its upstream and one behind. The active prompt shows the command duration beside the VOX clock.

![Git branch main with ahead and behind counts, compact history, and command timing](./imperium-terminal.png)

After the completed prompt collapses, its duration remains visible in scrollback. The active prompt shows `EXCOMMUNICATUS 1` for the failed command.

![Compact history and the EXCOMMUNICATUS exit-code alert](./imperium-timer.png)

## Git stash

Two real stash entries appear in `git stash list`. Imperium shows their count beside the branch as `stash:2`.

![Git stash list with two entries and stash:2 in the Imperium prompt](./imperium-stash-preview.png)

## Docker

The optional Docker count appears before the duration, and VOX stays at the right edge. The container count is simulated. The command duration was measured in Zsh.

![Docker 2, a 4.0-second command, and VOX at the right edge](./imperium-docker-preview.png)

## Merge and rebase conflicts

These are real conflicts in disposable Git repositories. The current operation and the conflict indicator appear together.

![MERGE and CONFLICT beside the main branch](./imperium-merge-preview.png)

![REBASE and CONFLICT beside a detached commit](./imperium-rebase-preview.png)

## Root shell indicator

The red `ROOT` label appears next to the hostname when the shell runs with effective UID 0. The second capture uses a simulated effective UID to demonstrate the indicator.

![Imperium in a regular shell](./imperium-user-preview.png)

![Imperium showing the red ROOT label](./imperium-root-preview.png)
