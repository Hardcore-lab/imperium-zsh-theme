# Imperium screenshots

[English README](./README.md) · [Русский README](./README.ru.md)

## Windows Terminal preview

![Imperium in Windows Terminal with filled separators, the Git branch, and VOX](./imperium-windows-preview.png)

## Display modes

The following sessions were captured in Alacritty on WSL. The Powerline examples use **Cascadia Mono**, with **Segoe UI Symbol** as a fallback for glyphs such as the cross. The text-separator and ASCII examples use **MesloLGS NF**.

### Powerline

The first shows Git status and a long command. The second shows the saved duration in compact history and an exit-code alert in the active prompt.

![Active Imperium prompt and command timing](./imperium-terminal.png)

![Compact history and EXCOMMUNICATUS exit code](./imperium-timer.png)

### Text separators with Unicode icons

Oh My Zsh in Alacritty on WSL with `IMPERIUM_POWERLINE=0`. The branch keeps its flag while the filled transitions become plain separators.

![Oh My Zsh with text separators and the Unicode Git flag](./screenshots/imperium-unicode.png)

### Full ASCII

Standalone Zsh in Alacritty on WSL with `IMPERIUM_ASCII=1`. The branch, shortened path, clock, and timer use ASCII characters.

![Standalone Zsh showing the full ASCII mode and command timer](./screenshots/imperium-ascii.png)

## Docker and Git operations

### Docker, command duration, and VOX

The active prompt places the Docker count first, then the command duration, with the VOX clock at the far right. The count of two containers is simulated. The four-second command was timed in Zsh.

![Docker 2, a 4.0-second command, and VOX at the right edge](./imperium-docker-preview.png)

### Merge and rebase conflicts

These captures show real conflicts in disposable Git repositories. The active operation and unresolved conflict appear together.

![MERGE and CONFLICT beside the main branch](./imperium-merge-preview.png)

![REBASE and CONFLICT beside a detached commit](./imperium-rebase-preview.png)

## Windows Terminal and Codex captures

Fourteen captures from Windows Terminal and Codex are grouped by subject. The crops focus on the prompt and trim unused space in wide terminal windows.

<details>
<summary>Windows Terminal — first runs, Git, Powerline, and VOX</summary>

![Five Windows Terminal captures](./screenshots/windows-terminal.png)

</details>

<details>
<summary>Font troubleshooting — missing glyphs, ASCII, and Unicode icons</summary>

![Six captures of font and separator settings](./screenshots/font-troubleshooting.png)

</details>

<details>
<summary>Compact history and cross close-up</summary>

![Two compact-history captures and a detail of the cross](./screenshots/compact-history.png)

</details>

## Earlier previews

<details>
<summary>Earlier Powerline examples with MesloLGS NF</summary>

![Earlier Powerline session with Git status and a timer](./screenshots/alacritty-meslo-git.png)

![Earlier Powerline session showing the error status](./screenshots/alacritty-meslo-error.png)

</details>

<details>
<summary>Earlier Alacritty captures with DejaVu Sans Mono</summary>

![Earlier live Git prompt and timing](./screenshots/alacritty-dejavu-git.png)

![Earlier live error and compact history](./screenshots/alacritty-dejavu-error.png)

</details>

<details>
<summary>Original layout mockups</summary>

![Original mockups of the ready prompt and error state](./screenshots/early-mockups.png)

</details>
