<h1 align="center">Imperium for Zsh</h1>
<p align="center"><strong>English</strong> · <a href="./README.ru.md">Русский</a></p>

**A Warhammer 40,000–inspired theme for Zsh and Oh My Zsh.** Imperium pairs gold and crimson Powerline segments with Git status, a `VOX` clock, and `EXCOMMUNICATUS` alerts. The active prompt uses two lines, then collapses to a single line in terminal history.

![Imperium in Alacritty with a Git branch, compact history, and the VOX timer](./imperium-terminal.png)

Captured in Alacritty on WSL with Cascadia Mono.

[View current Powerline screenshots](./SCREENSHOTS.md).

## Installation

You need Zsh and `curl` for the steps below. Git is optional and enables the branch and working-tree indicators.

### Oh My Zsh

Run this in your Zsh session to install the theme into the Oh My Zsh custom themes directory.

```zsh
theme_dir="${ZSH_CUSTOM:-${ZSH:-$HOME/.oh-my-zsh}/custom}/themes"
mkdir -p "$theme_dir" &&
  curl -fsSL https://raw.githubusercontent.com/Hardcore-lab/zsh-theme-warhammer40k/main/imperium.zsh-theme \
    -o "$theme_dir/imperium.zsh-theme"
```

Set `ZSH_THEME="imperium"` in `~/.zshrc` before the line that loads Oh My Zsh.

```zsh
ZSH_THEME="imperium"
```

### Standalone Zsh

Download the theme to a directory in your home folder.

```zsh
theme_dir="$HOME/.zsh/themes"
mkdir -p "$theme_dir" &&
  curl -fsSL https://raw.githubusercontent.com/Hardcore-lab/zsh-theme-warhammer40k/main/imperium.zsh-theme \
    -o "$theme_dir/imperium.zsh-theme"
```

Add this line to `~/.zshrc`.

```zsh
source "$HOME/.zsh/themes/imperium.zsh-theme"
```

Run `exec zsh` to start a new shell with Imperium. If you use `ZDOTDIR`, edit the `.zshrc` in that directory.

Plugin managers can source [`imperium.plugin.zsh`](./imperium.plugin.zsh) from a checkout. Imperium loads from the same directory.

## Try it

Run `sleep 4` to see the duration beside `VOX`, then run `false` to see `EXCOMMUNICATUS 1`. In a Git working tree, `⚑ main *` means you are on `main` and have local changes or untracked files. Nested paths keep the repository name and current directory, for example `forge/…/tests`.

![EXCOMMUNICATUS 1 and a preserved VOX timer](./imperium-timer.png)

`↑2 ↓1` means the branch is two commits ahead of its locally known upstream and one commit behind. Zero counts are hidden. The ASCII mode uses `+2 -1`. Run `git fetch` to update remote-tracking branches.

`stash:2` means there are two Git stash entries. Stash and divergence counts use a muted color, while conflicts stay bright red. The hostname turns gold in SSH sessions. A red `ROOT` label marks shells running as root.

![Imperium showing the red ROOT label in a test shell](./imperium-root-preview.png)

[Compare the regular and root prompts](./SCREENSHOTS.md#root-shell-indicator).

Git shows `MERGE` or `REBASE` while that operation is in progress. `CONFLICT` marks unresolved files and can appear alongside either label.

<details>
<summary>Docker timing and Git conflicts</summary>

The Docker count is simulated. The command duration and Git conflicts were recorded in live Zsh sessions.

![Docker shows two running containers, a four-second command duration, and the VOX clock at the far right](./imperium-docker-preview.png)

![MERGE and CONFLICT next to the main branch](./imperium-merge-preview.png)

![REBASE and CONFLICT next to a detached Git commit](./imperium-rebase-preview.png)

</details>

## Configuration

For filled transitions, use a font with Powerline glyphs such as [MesloLGS NF](https://github.com/romkatv/powerlevel10k/blob/master/font.md#manual-font-installation). Install it on the machine that displays the terminal and select it in the terminal’s font settings. This applies when the shell runs inside WSL, a container, or over SSH.

Set these variables in `.zshrc` before loading the theme or Oh My Zsh. Then run `exec zsh`.

| Setting | Effect |
| --- | --- |
| `IMPERIUM_POWERLINE=0` | Uses `>` and `<` for separators and keeps the Unicode icons. Useful if the filled separators appear as boxes. |
| `IMPERIUM_ASCII=1` | Uses ASCII for both separators and icons. |
| `IMPERIUM_GIT=0` | Disables Git status and uses the ordinary Zsh path display. |
| `IMPERIUM_TRANSIENT=0` | Keeps the full two-line prompt in terminal history. |
| `IMPERIUM_DOCKER=1` | Shows the number of running containers and names the active context when it differs from `default`, for example `Docker staging: 2`. Requires Docker and GNU `timeout`. The count refreshes on a new prompt at most every five seconds. |

The compact prompt keeps the clock and the previous command’s duration on the right when there is room.

## Uninstalling

In Oh My Zsh, change `ZSH_THEME` back to your previous theme. In standalone Zsh, remove the `source` line added above. Run `exec zsh` to apply the change.

## Development

From a checkout on Linux or WSL with Git, Zsh, and Python 3 installed, run the syntax check and the interactive smoke test:

```sh
zsh -n imperium.zsh-theme
python3 tests/smoke.py
```

## Credits and license

Imperium is an independent fan project inspired by the Imperium of Man from Warhammer 40,000, a Games Workshop setting. The two-line layout and filled separators take inspiration from [Powerlevel10k](https://github.com/romkatv/powerlevel10k). The theme is available under the [MIT License](./LICENSE).
