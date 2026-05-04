---
name: telegram
description: Use when an agent needs to send Telegram notifications or receive Telegram bot messages using TELEGRAM_API_KEY and TELEGRAM_CHAT_ID from .env.
---

# Telegram

Use this skill when work needs Telegram notifications or inbound Telegram bot messages.

## Environment

Load credentials from `.env` in the workspace:

```bash
source .env
```

Required variables:

- `TELEGRAM_API_KEY`
- `TELEGRAM_CHAT_ID`

## Send A Notification

Use the bundled script:

```bash
skills/telegram/scripts/send.sh "message text"
```

For multiline messages, pass a quoted shell string.

## Receive Messages

Fetch recent bot updates:

```bash
skills/telegram/scripts/updates.sh
```

Fetch from an offset:

```bash
skills/telegram/scripts/updates.sh 123456789
```

After reading updates, use the newest `update_id + 1` as the next offset to avoid rereading the same messages.

