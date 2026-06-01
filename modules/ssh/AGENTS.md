# SSH Module Guidelines

## Назначение

Этот модуль хранит публичный SSH client config. Не добавляй приватные ключи, реальные private network inventories, IP-адреса конкретных сетей или machine-specific host blocks.

## Структура

- `config` линкуется в `~/.ssh/config`.
- `~/.ssh/config.d/*.conf` используется для локальных override-файлов и не должен попадать в Git.

Общие безопасные настройки можно держать в `config`; локальные хосты, IP и IdentityFile для конкретной машины выноси в `~/.ssh/config.d/*.conf`.

## Установка И Проверка

Установка выполняется из корня репозитория:

```sh
make ssh
```

Target должен создавать директории через `mkdir -p` и линковать `config` через `scripts/link-file.sh`. Не линкуй директорию `ssh/` целиком.

Перед завершением изменений проверяй конфиг:

```sh
ssh -F modules/ssh/config -G github.com >/dev/null
```
