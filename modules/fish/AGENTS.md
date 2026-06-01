# Fish Module Guidelines

## Назначение

Этот модуль хранит публичный конфиг Fish shell. Не добавляй сюда machine-specific секреты, приватные пути, history или runtime state.

## Структура

- `config.fish` линкуется в `~/.config/fish/config.fish`.
- `conf.d/*.fish` линкуются в `~/.config/fish/conf.d/`.
- `functions/*.fish` линкуются в `~/.config/fish/functions/`.

Локальные настройки выноси в ignored файлы рядом с установленным конфигом, например `~/.config/fish/conf.d/local.fish`.

## Установка И Проверка

Установка выполняется из корня репозитория:

```sh
make fish
```

Target должен создавать директории через `mkdir -p` и линковать каждый управляемый файл отдельно через `scripts/link-file.sh`. Не линкуй директорию `fish/` целиком.

Перед завершением изменений проверяй синтаксис всех Fish-файлов:

```sh
fish -n modules/fish/config.fish modules/fish/conf.d/*.fish modules/fish/functions/*.fish
```
