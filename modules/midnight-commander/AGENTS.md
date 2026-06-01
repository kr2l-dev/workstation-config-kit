# Midnight Commander Module Guidelines

## Назначение

Этот модуль хранит публичный конфиг Midnight Commander. Не добавляй сюда локальные absolute paths, credentials, private FTP/SFTP endpoints, history или runtime state.

## Структура

- `ini` линкуется в `~/.config/mc/ini`.

MC может сам перезаписывать `ini` при сохранении настроек. Перед коммитом проверяй diff и не оставляй случайные локальные значения.

## Установка И Проверка

Установка выполняется из корня репозитория:

```sh
make mc
```

Target должен создавать директории через `mkdir -p` и линковать каждый управляемый файл отдельно через `scripts/link-file.sh`. Не линкуй директорию `midnight-commander/` целиком.

Минимальная проверка:

```sh
make -n mc
```
