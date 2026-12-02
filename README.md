<h1 align="center">Imperium for Zsh</h1>
<h3 align="center"><strong>English</strong> · <a href="./README.ru.md">Русский</a></h3>

**A Warhammer 40,000–inspired prompt for Zsh and Oh My Zsh.** Warm gold, deep red, and charcoal frame a two-line prompt with a vox clock, a Git standard, and an `EXCOMMUNICATUS` alert for failed commands.

![Real Alacritty session showing compact command history, a modified Git working tree, and the active VOX timer](./imperium-terminal.png)

## Vox readout

| Signal | What the prompt shows |
| --- | --- |
| **Host and directory** | Your username, hostname, and current directory. In Git projects, long paths keep the repository name and current folder, for example `forge/…/tests`. The lower line stays open for typing. |
| **Git standard** | `⚑ main` for the current branch. A `*` marks tracked changes or untracked files. In detached HEAD, the theme shows a short commit hash. |
| **VOX** | Local time in 24-hour format. A command that runs longer than three seconds adds its duration beside the clock. |
| **EXCOMMUNICATUS** | A failed command adds its exit code on the right and turns the input chevron red. |

Imperium is a single theme file. Git is optional and is used only for the branch and working-tree status. The layout and filled separators are inspired by [Powerlevel10k](https://github.com/romkatv/powerlevel10k).

The active prompt uses two lines. After you press Enter, the previous prompt shrinks to a chevron so the command and its output are easier to scan in terminal scrollback. The VOX clock stays on the right when there is room, along with the duration of a command that took more than three seconds.

![A failed fixture lookup displaying EXCOMMUNICATUS 1 below a successful 3.8-second run](./imperium-timer.png)

In this Alacritty session on WSL, the previous check keeps its `3.8s` in scrollback. The active prompt reports the failed fixture lookup as `EXCOMMUNICATUS 1`.

## Installation

Download [`imperium.zsh-theme`](./imperium.zsh-theme).

### Oh My Zsh

Run this from the directory containing the downloaded theme:

```zsh
theme_dir="${ZSH_CUSTOM:-${ZSH:-$HOME/.oh-my-zsh}/custom}/themes"
mkdir -p "$theme_dir"
cp imperium.zsh-theme "$theme_dir/"
```

Set `ZSH_THEME="imperium"` in `~/.zshrc` before the line that loads Oh My Zsh, then run `exec zsh`.

### Standalone Zsh

Run this from the directory containing the downloaded theme:

```zsh
mkdir -p "$HOME/.zsh/themes"
cp imperium.zsh-theme "$HOME/.zsh/themes/"
```

Add the following line to `~/.zshrc`, then run `exec zsh`:

```zsh
source "$HOME/.zsh/themes/imperium.zsh-theme"
```

## Fonts and Powerline

Imperium uses Powerline glyphs for filled transitions between segments. [Download MesloLGS NF from the Powerlevel10k font guide](https://github.com/romkatv/powerlevel10k/blob/master/font.md#manual-font-installation), or use another font with Powerline glyphs.

Install the downloaded `.ttf` files on the system running your terminal emulator. Select **MesloLGS NF** in that terminal’s font settings, then open a new tab or window to check the separators. If your shell runs in WSL, a container, or over SSH, install and select the font on the system that displays the terminal.

If your terminal shows boxes at the segment boundaries or does not let you choose a font, set one of these options in `~/.zshrc` before the theme loads:

- `IMPERIUM_POWERLINE=0` uses `>` and `<` for the separators and keeps the Unicode icons, including the Git flag.
- `IMPERIUM_ASCII=1` uses ASCII for the separators and icons.

Run `exec zsh` to apply the change.

## Options

Set these variables in `~/.zshrc` before loading the theme or Oh My Zsh.

| Setting | Effect |
| --- | --- |
| `IMPERIUM_POWERLINE=0` | Replaces the filled separators with `>` and `<` and keeps the Unicode icons. |
| `IMPERIUM_ASCII=1` | Uses ASCII for both the icons and separators. |
| `IMPERIUM_GIT=0` | Hides the Git segment. |
| `IMPERIUM_TRANSIENT=0` | Keeps the full two-line prompt in terminal scrollback. |

Try `sleep 4` to see the timer and `false` to trigger `EXCOMMUNICATUS 1`.

## Credits

Imperium is an independent fan project inspired by the Imperium of Man from Warhammer 40,000. Warhammer 40,000 is a Games Workshop setting.

## License

The theme code is available under the [MIT License](./LICENSE).
