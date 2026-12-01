# Imperium для Zsh

Двухстрочная тема для Zsh и Oh My Zsh в духе Powerlevel10k. Слева — имя пользователя и узла, путь и ветка Git. Справа — часы `VOX` и время последней команды, если она выполнялась дольше трёх секунд. При ошибке появляется `EXCOMMUNICATUS` с кодом возврата.

Git-сегмент отмечает изменения и новые файлы звёздочкой. В detached HEAD он показывает короткий хеш коммита.

## Установка

Скачай [imperium.zsh-theme](./imperium.zsh-theme). Для Oh My Zsh скопируй файл из текущей папки:

```zsh
theme_dir="${ZSH_CUSTOM:-${ZSH:-$HOME/.oh-my-zsh}/custom}/themes"
mkdir -p "$theme_dir"
cp imperium.zsh-theme "$theme_dir/"
```

В `~/.zshrc` укажи `ZSH_THEME="imperium"` перед загрузкой Oh My Zsh. Для обычного Zsh добавь в `~/.zshrc` строку `source /путь/к/imperium.zsh-theme`. Перезапусти оболочку командой `exec zsh`.

## Настройки

Укажи параметры в `~/.zshrc` перед загрузкой темы или Oh My Zsh.

| Параметр | Эффект |
| --- | --- |
| `IMPERIUM_POWERLINE=0` | Заменяет только залитые разделители на `>` и `<`. |
| `IMPERIUM_ASCII=1` | Включает ASCII для всех значков и разделителей. |
| `IMPERIUM_GIT=0` | Отключает Git-сегмент. |

Для залитых переходов выбери шрифт с поддержкой Powerline в своём терминале. Проверь таймер командой `sleep 4`, а статус ошибки — командой `false`.
