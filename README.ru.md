<h1 align="center">Imperium для Zsh</h1>
<p align="center"><a href="./README.md">English</a> · <strong>Русский</strong></p>

**Тема для Zsh и Oh My Zsh в стилистике Империума из Warhammer 40,000.** Золотые и бордовые сегменты Powerline показывают состояние Git, часы `VOX` и статус ошибки `EXCOMMUNICATUS`. Активное приглашение занимает две строки, а в истории остаётся одна.

![Imperium в Alacritty с веткой Git, компактной историей и таймером VOX](./imperium-terminal.png)

Кадр из Alacritty под WSL со шрифтом Cascadia Mono.

[Актуальные скриншоты Powerline](./SCREENSHOTS.md).

## Установка

Для команд ниже нужны Zsh и `curl`. Git можно установить отдельно, чтобы видеть ветку и состояние рабочей копии.

### Oh My Zsh

Выполни команды в Zsh, чтобы установить тему в пользовательский каталог Oh My Zsh.

```zsh
theme_dir="${ZSH_CUSTOM:-${ZSH:-$HOME/.oh-my-zsh}/custom}/themes"
mkdir -p "$theme_dir" &&
  curl -fsSL https://raw.githubusercontent.com/Hardcore-lab/zsh-theme-warhammer40k/main/imperium.zsh-theme \
    -o "$theme_dir/imperium.zsh-theme"
```

Укажи `ZSH_THEME="imperium"` в `~/.zshrc` перед строкой загрузки Oh My Zsh.

```zsh
ZSH_THEME="imperium"
```

### Обычный Zsh

Скачай тему в каталог внутри домашней папки.

```zsh
theme_dir="$HOME/.zsh/themes"
mkdir -p "$theme_dir" &&
  curl -fsSL https://raw.githubusercontent.com/Hardcore-lab/zsh-theme-warhammer40k/main/imperium.zsh-theme \
    -o "$theme_dir/imperium.zsh-theme"
```

Добавь строку в `~/.zshrc`.

```zsh
source "$HOME/.zsh/themes/imperium.zsh-theme"
```

Выполни `exec zsh`, чтобы запустить новый сеанс с Imperium. Если используешь `ZDOTDIR`, редактируй `.zshrc` в этом каталоге.

Менеджер плагинов может загрузить [`imperium.plugin.zsh`](./imperium.plugin.zsh) напрямую из репозитория. Тема загружается из того же каталога.

## Проверка

Выполни `sleep 4`, чтобы увидеть длительность возле `VOX`, затем `false`, чтобы увидеть `EXCOMMUNICATUS 1`. В Git-репозитории `⚑ main *` означает, что выбрана ветка `main` и есть локальные изменения или новые файлы. Во вложенных каталогах сохраняются имя репозитория и текущая папка, например `forge/…/tests`.

![EXCOMMUNICATUS 1 и длительность предыдущей команды рядом с VOX](./imperium-timer.png)

`↑2 ↓1` означает, что ветка опережает локально известную upstream-ветку на два коммита и отстаёт на один. Нули скрываются. В ASCII-режиме выводится `+2 -1`. Чтобы обновить данные об удалённой ветке, выполни `git fetch`.

`stash:2` означает две записи в Git stash. Счётчики stash и расхождения приглушены, а конфликты остаются ярко-красными. В SSH-сеансе имя хоста выделено золотым. Красная метка `ROOT` появляется в оболочке с правами root.

![Imperium с красной меткой ROOT в тестовой оболочке](./imperium-root-preview.png)

[Сравнить обычное приглашение и режим ROOT](./SCREENSHOTS.md#root-shell-indicator).

Git показывает `MERGE` или `REBASE` во время соответствующей операции. Метка `CONFLICT` означает, что остались неразрешённые конфликты, и может появиться рядом с любой из этих меток.

<details>
<summary>Docker, таймер и конфликты Git</summary>

Число контейнеров демонстрационное. Длительность команды и конфликты Git сняты в реальных сеансах Zsh.

![Два контейнера Docker, длительность команды четыре секунды и часы VOX с правого края](./imperium-docker-preview.png)

![Метки MERGE и CONFLICT рядом с веткой main](./imperium-merge-preview.png)

![Метки REBASE и CONFLICT рядом с хешем коммита в detached HEAD](./imperium-rebase-preview.png)

</details>

## Настройки

Для залитых переходов нужен шрифт с символами Powerline, например [MesloLGS NF](https://github.com/romkatv/powerlevel10k/blob/master/font.md#manual-font-installation). Установи его в системе, которая отображает терминал, и выбери шрифт в настройках терминала. Это относится и к оболочке в WSL, контейнере или сеансе SSH.

Укажи нужные переменные в `.zshrc` перед загрузкой темы или Oh My Zsh. Затем выполни `exec zsh`.

| Настройка | Эффект |
| --- | --- |
| `IMPERIUM_POWERLINE=0` | Заменяет разделители на `>` и `<`, сохраняя значки Unicode. Подходит, если на стыках видны квадраты. |
| `IMPERIUM_ASCII=1` | Использует ASCII для значков и разделителей. |
| `IMPERIUM_GIT=0` | Отключает Git-сегмент и оставляет обычное отображение пути. |
| `IMPERIUM_TRANSIENT=0` | Сохраняет полное двухстрочное приглашение в истории. |
| `IMPERIUM_DOCKER=1` | Показывает число запущенных контейнеров и имя контекста, если он отличается от `default`, например `Docker staging: 2`. Нужны Docker и GNU `timeout`. Счётчик обновляется при выводе приглашения не чаще раза в пять секунд. |

В компактном режиме часы и длительность предыдущей команды остаются справа, если хватает места.

## Отключение темы

В Oh My Zsh верни прежнее значение `ZSH_THEME`. В обычном Zsh удали добавленную строку `source`. Выполни `exec zsh`, чтобы применить изменение.

## Проверка при разработке

В Linux или WSL с установленными Git, Zsh и Python 3 выполни из корня репозитория проверку синтаксиса и интерактивный тест:

```sh
zsh -n imperium.zsh-theme
python3 tests/smoke.py
```

## Источники вдохновения и лицензия

Imperium — независимый фанатский проект, вдохновлённый Империумом из Warhammer 40,000, вселенной Games Workshop. Двухстрочная раскладка и залитые переходы отсылают к [Powerlevel10k](https://github.com/romkatv/powerlevel10k). Тема доступна по [лицензии MIT](./LICENSE).
