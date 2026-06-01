# WezTerm Module Guidelines

## Назначение

Этот модуль хранит публичный конфиг WezTerm. Не добавляй сюда локальные absolute paths, приватные hostname или machine-specific настройки без безопасного fallback.

## Структура

- `wezterm.lua` линкуется в `~/.config/wezterm/wezterm.lua`.
- `keybindings.lua` линкуется в `~/.config/wezterm/keybindings.lua`.

Если нужны локальные настройки, подключай ignored файл из установленной директории, например `~/.config/wezterm/local.lua`, и держи в Git только безопасный `.example` при необходимости.

## Установка И Проверка

Установка выполняется из корня репозитория:

```sh
make wezterm
```

Target должен создавать директории через `mkdir -p` и линковать каждый управляемый файл отдельно через `scripts/link-file.sh`. Не линкуй директорию `wezterm/` целиком.

Для изменений в Lua-файлах минимум проверяй dry-run установки:

```sh
make -n wezterm
```
