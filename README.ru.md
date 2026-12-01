<h1 align="center">Imperium для Zsh</h1>
<h3 align="center"><a href="./README.md">English</a> · <strong>Русский</strong></h3>

**Тема для Zsh и Oh My Zsh в стилистике Империума из Warhammer 40,000.** Золото, глубокий красный и графитовый фон обрамляют двухстрочное приглашение с часами `VOX`, знаменем Git и сигналом `EXCOMMUNICATUS` при ошибке.

![Тема Imperium в Windows Terminal под WSL с веткой Git и залитыми разделителями Powerline](./imperium-terminal.png)

![Часы VOX и таймер команды, которая выполнялась 78 секунд](./imperium-timer.png)

## Что показывает приглашение

| Сегмент | Что отображается |
| --- | --- |
| **Узел и каталог** | Имя пользователя, имя компьютера и текущий каталог. Нижняя строка остаётся свободной для ввода. |
| **Знамя Git** | Текущая ветка, например `⚑ main`. Звёздочка означает изменения или новые файлы. В режиме detached HEAD отображается короткий хеш коммита. |
| **VOX** | Местное время в 24-часовом формате. Если команда выполнялась дольше трёх секунд, рядом появляется её длительность. |
| **EXCOMMUNICATUS** | При ошибке справа отображается код возврата, а стрелка у курсора становится красной. |

Imperium состоит из одного файла темы. Git нужен только для отображения ветки и состояния рабочей копии. Раскладка и залитые переходы вдохновлены [Powerlevel10k](https://github.com/romkatv/powerlevel10k).

## Установка

Скачай [`imperium.zsh-theme`](./imperium.zsh-theme).

### Oh My Zsh

Выполни команды из каталога, куда скачал тему:

```zsh
theme_dir="${ZSH_CUSTOM:-${ZSH:-$HOME/.oh-my-zsh}/custom}/themes"
mkdir -p "$theme_dir"
cp imperium.zsh-theme "$theme_dir/"
```

Укажи `ZSH_THEME="imperium"` в `~/.zshrc` перед загрузкой Oh My Zsh и выполни `exec zsh`.

### Обычный Zsh

Выполни команды из каталога, куда скачал тему:

```zsh
mkdir -p "$HOME/.zsh/themes"
cp imperium.zsh-theme "$HOME/.zsh/themes/"
```

Добавь эту строку в `~/.zshrc` и выполни `exec zsh`:

```zsh
source "$HOME/.zsh/themes/imperium.zsh-theme"
```

## Шрифты и Powerline

Imperium использует символы Powerline для залитых переходов между сегментами. [Скачай MesloLGS NF из инструкции Powerlevel10k](https://github.com/romkatv/powerlevel10k/blob/master/font.md#manual-font-installation) или выбери другой шрифт с поддержкой Powerline.

Для **Windows Terminal с WSL** установи скачанные файлы `.ttf` в Windows. В настройках Windows Terminal выбери профиль Ubuntu или WSL, затем **Оформление → Шрифт → MesloLGS NF**. Открой новую вкладку, чтобы проверить разделители.

Если на стыках сегментов видны квадраты или в терминале нельзя выбрать шрифт, добавь один из вариантов в `~/.zshrc` перед загрузкой темы:

- `IMPERIUM_POWERLINE=0` заменяет разделители на `>` и `<`, сохраняя значки Unicode, в том числе флажок Git.
- `IMPERIUM_ASCII=1` использует ASCII для разделителей и значков.

Выполни `exec zsh`, чтобы применить настройку.

## Настройки

Укажи нужные переменные в `~/.zshrc` перед загрузкой темы или Oh My Zsh.

| Настройка | Эффект |
| --- | --- |
| `IMPERIUM_POWERLINE=0` | Заменяет залитые разделители на `>` и `<`, сохраняя значки Unicode. |
| `IMPERIUM_ASCII=1` | Использует ASCII для значков и разделителей. |
| `IMPERIUM_GIT=0` | Скрывает сегмент Git. |

Выполни `sleep 4`, чтобы проверить таймер, или `false`, чтобы увидеть `EXCOMMUNICATUS 1`.

## Источники вдохновения

Imperium — независимый фанатский проект, вдохновлённый Империумом из Warhammer 40,000. Warhammer 40,000 — вселенная Games Workshop.
