# VSCodium Module Guidelines

## Назначение

Этот модуль хранит публичные user-настройки VSCodium. Не добавляй сюда `globalStorage`, `workspaceStorage`, `History`, extension state, credentials, machine-specific paths или runtime state.

## Структура

- `settings.json` линкуется в user config VSCodium.
- macOS target: `~/Library/Application Support/VSCodium/User/settings.json`.
- Linux target: `~/.config/VSCodium/User/settings.json`.

Если нужны snippets или keybindings, добавляй только переносимые файлы в корень модуля или понятные подкаталоги; storage-каталоги не коммить.

## Установка И Проверка

Установка выполняется из корня репозитория:

```sh
make vscodium
```

Target должен выбирать OS-specific user config directory, создавать ее через `mkdir -p` и линковать каждый управляемый файл отдельно через `scripts/link-file.sh`.

Минимальные проверки:

```sh
make -n vscodium
python3 -m json.tool modules/vscodium/settings.json >/dev/null
```
