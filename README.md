# Imperium for Zsh

A two-line theme for Zsh and Oh My Zsh inspired by the Imperium of Man from Warhammer 40,000. Its layout and filled Powerline separators take inspiration from Powerlevel10k.

The left prompt shows your username, hostname, current directory, and Git branch. An asterisk marks local changes or untracked files. In detached HEAD, the theme shows the short commit hash.

The right prompt shows the `VOX` clock and the duration of the last command if it ran for more than three seconds. A failed command displays `EXCOMMUNICATUS` with its exit code.

## Installation

Download [imperium.zsh-theme](./imperium.zsh-theme).

### Oh My Zsh

From the directory where you downloaded the theme, run:

```zsh
theme_dir="${ZSH_CUSTOM:-${ZSH:-$HOME/.oh-my-zsh}/custom}/themes"
mkdir -p "$theme_dir"
cp imperium.zsh-theme "$theme_dir/"
```

Set `ZSH_THEME="imperium"` in `~/.zshrc` before Oh My Zsh loads, then run `exec zsh`.

### Standalone Zsh

Add `source /path/to/imperium.zsh-theme` to `~/.zshrc`, then run `exec zsh`.

## Options

Set these variables in `~/.zshrc` before loading the theme or Oh My Zsh.

| Setting | Effect |
| --- | --- |
| `IMPERIUM_POWERLINE=0` | Uses `>` and `<` as separators and keeps the Unicode icons. |
| `IMPERIUM_ASCII=1` | Uses ASCII icons and separators. |
| `IMPERIUM_GIT=0` | Hides the Git segment. |

Use a font with Powerline glyphs for filled separators. Run `sleep 4` to try the timer, or `false` to see the error indicator.
