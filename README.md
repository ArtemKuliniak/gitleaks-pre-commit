# gitleaks pre-commit hook

Git pre-commit hook, який перевіряє зміни перед комітом за допомогою [gitleaks](https://github.com/gitleaks/gitleaks) і відхиляє коміт, якщо знаходить секрети.

- gitleaks встановлюється автоматично під час першого коміту (Linux, macOS, Windows Git Bash; x64 та arm64)
- перевірка вмикається та вимикається через `git config`
- встановлення однією командою (`curl | sh`)

Потрібні `git`, `curl` та `tar` (для Windows `unzip`). Перевірено на Linux x64.

## Встановлення

Виконайте у своєму git-репозиторії:

```sh
curl -sSfL https://raw.githubusercontent.com/ArtemKuliniak/gitleaks-pre-commit/main/install.sh | sh
```

Скрипт копіює hook у `.git/hooks/pre-commit` (наявний зберігається як `pre-commit.backup`) та вмикає перевірку.

## Увімкнення та вимкнення

```sh
git config hooks.gitleaks.enable true
git config hooks.gitleaks.enable false
```

## Перевірка на Telegram bot token

Команда створює файл із фейковим токеном:

```sh
echo "TELE_TOKEN=123456789:AA$(printf 'x%.0s' $(seq 33))" > .env
git add .env
git commit -m "leak"
```

Результат:

```
Finding:     TELE_TOKEN=REDACTED
Secret:      REDACTED
RuleID:      telegram-token
File:        .env
Line:        1

WRN leaks found: 1
ERROR: gitleaks check failed, commit rejected.
```

## Як це працює

1. Якщо `hooks.gitleaks.enable` не дорівнює `true`, перевірка пропускається.
2. Якщо gitleaks ще немає в `~/.gitleaks-hook`, hook визначає ОС та архітектуру і завантажує його з GitHub Releases.
3. `gitleaks git --pre-commit --staged` перевіряє лише те, що потрапляє в коміт.
4. До стандартних правил додано правило для Telegram-токена, щоб знаходити його і без слова `telegram` поруч (наприклад, `TELE_TOKEN=...`).
