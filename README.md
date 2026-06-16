# Connect Gemini to Claude Code — Gemini CLI connector skill

> Wire Google's **Gemini CLI** into **Claude Code** as a second, independent AI model — `/gemini` ask, `/gemini-review` code review, and a dispatchable `gemini` subagent. Google-grounded web search, huge context, second-opinion reviews.

**Claude Code skill** | Works with: Codex CLI · Gemini CLI

<!-- ENGLISH -->

## What it does

This **Claude Code skill** turns your locally installed Google **Gemini CLI** into a second LLM agent inside Claude Code. Claude stays the driver; Gemini becomes a callable second brain for an independent opinion, Google-grounded web research, very-large-context analysis (1M+ tokens), and diff review. It mirrors the OpenAI **Codex** connector pattern — except Google ships no official plugin, so this is a lightweight wrapper over the already-authenticated `gemini` CLI.

**Before:** one model's view; you switch terminals to ask Gemini and copy answers back by hand.
**After:** `/gemini ...` and `/gemini-review` inside Claude Code, plus a `gemini` subagent Claude can run in parallel.

**Note on images:** the Gemini CLI is a coding/text agent — it **cannot generate Nano Banana images**. It can read and analyze images. Image generation needs the separate Gemini image API (`GEMINI_API_KEY`).

## Requirements

- **Agent:** Claude Code (primary)
- **Tools:** the `gemini` CLI (Homebrew `gemini-cli` or npm `@google/gemini-cli`), `git`, `bash`
- **Accounts / API keys:** a Google account authenticated to the CLI (OAuth, uses Code Assist / AI credits — no API key needed)
- **OS:** macOS / Linux

---

## Installation — two ways

### Way 1 — the simple one: let Claude install it for you

Paste this prompt into a Claude Code session. Claude will check the Gemini CLI, install the connector, and verify it:

```text
Install the Gemini connector for Claude Code.

1. Check the gemini CLI is present and authenticated:
   - run: command -v gemini || brew install gemini-cli   (fallback: npm install -g @google/gemini-cli)
   - run: gemini --version
   - smoke test: gemini --skip-trust -p "Reply with exactly: GEMINI OK" 2>/dev/null
     If it errors about auth, tell me to run `gemini` once interactively and finish the Google login in the browser, then continue.
2. Install the connector:
   curl -fsSL https://raw.githubusercontent.com/sergeyramas/connect-gemini-skill/main/install.sh | bash
3. Tell me to restart Claude Code, then confirm by running:
   /gemini Reply with exactly one line: GEMINI CONNECTOR OK, then your model name.
```

That's it — restart Claude Code when asked and you're done.

### Way 2 — the manual one: do it yourself

Ready to reproduce on a clean machine.

**Step 1 — install the Gemini CLI**

```bash
brew install gemini-cli          # or: npm install -g @google/gemini-cli
gemini --version
```

**Step 2 — authenticate once (interactive OAuth)**

```bash
gemini
```

Complete the Google login in the browser on first run. Then verify it works headless:

```bash
gemini --skip-trust -p "Reply with exactly: GEMINI OK" 2>/dev/null
```

**Step 3 — install the connector files**

One command:

```bash
curl -fsSL https://raw.githubusercontent.com/sergeyramas/connect-gemini-skill/main/install.sh | bash
```

…or by hand — copy the three files from this repo's `connector/` folder into place:

```bash
git clone --depth 1 https://github.com/sergeyramas/connect-gemini-skill /tmp/cg
mkdir -p ~/.claude/commands ~/.claude/agents
cp /tmp/cg/connector/commands/gemini.md        ~/.claude/commands/
cp /tmp/cg/connector/commands/gemini-review.md ~/.claude/commands/
cp /tmp/cg/connector/agents/gemini.md          ~/.claude/agents/
```

**Step 4 — restart Claude Code**

Slash commands and the subagent register only after a restart. Fully quit and relaunch.

**Step 5 — verify**

```
/gemini Reply with exactly one line: GEMINI CONNECTOR OK, then your model name.
```

## Usage

The connector adds three entry points:

| Entry point | What it does |
|---|---|
| `/gemini <question>` | One-shot Gemini query — second opinion, Google-grounded web search, huge context |
| `/gemini-review` | Independent code review of the current `git diff` (review-only) |
| `gemini` subagent | Claude can dispatch Gemini for parallel / background sub-tasks |

Trigger phrases for the installer skill:

- "connect gemini to claude code"
- "set up gemini cli"
- "install gemini connector"

## How it works

Every call shells out to the local CLI: `gemini --skip-trust -p "<task>" 2>/dev/null` — stderr carries only cosmetic warnings, so it's suppressed; the answer is on stdout. For machine-parseable output add `-o json`. For very large context pass `--include-directories <path>` or pipe content via stdin. For a stronger model use `-m gemini-2.5-pro`; for cheap bulk work use `-m gemini-2.5-flash`. The commands are read/think-only (no `--yolo`), so Gemini never edits your files unless you dispatch the subagent with an explicit mandate.

---

<!-- RUSSIAN -->

## На русском

### Что делает

Скилл превращает локально установленный Google **Gemini CLI** во второй LLM-агент внутри Claude Code. Claude рулит, Gemini становится вызываемым «вторым мозгом»: независимое мнение, веб-поиск с Google-grounding, анализ огромного контекста (1M+ токенов), ревью диффа. Это зеркало связки с OpenAI **Codex** — только официального плагина у Google нет, поэтому здесь лёгкая обёртка над уже залогиненным `gemini` CLI.

**До:** одно мнение; чтобы спросить Gemini — переключаешь терминал и копируешь ответ руками.
**После:** `/gemini ...` и `/gemini-review` прямо в Claude Code + субагент `gemini` для параллельной работы.

**Про картинки:** Gemini CLI — кодовый/текстовый агент, он **НЕ генерит картинки Nano Banana**. Читать и анализировать изображения умеет. Для генерации нужен отдельный image-API (`GEMINI_API_KEY`).

### Установка — два способа

**Способ 1 (простой) — скорми промпт Клоду, он сам поставит.** Вставь в сессию Claude Code:

```text
Установи Gemini-коннектор для Claude Code.
1. Проверь, что gemini CLI стоит и залогинен:
   command -v gemini || brew install gemini-cli   (запасной: npm install -g @google/gemini-cli)
   gemini --version
   смоук-тест: gemini --skip-trust -p "Reply with exactly: GEMINI OK" 2>/dev/null
   Если ругается на авторизацию — скажи мне один раз запустить `gemini` интерактивно и войти в Google, потом продолжай.
2. Поставь коннектор:
   curl -fsSL https://raw.githubusercontent.com/sergeyramas/connect-gemini-skill/main/install.sh | bash
3. Скажи перезапустить Claude Code, потом проверь:
   /gemini Ответь одной строкой: GEMINI CONNECTOR OK и назови свою модель.
```

**Способ 2 (ручной) — командами:**

```bash
# 1. Поставить CLI
brew install gemini-cli            # или: npm install -g @google/gemini-cli
gemini --version
# 2. Залогиниться один раз (откроется браузер)
gemini
# 3. Поставить коннектор
curl -fsSL https://raw.githubusercontent.com/sergeyramas/connect-gemini-skill/main/install.sh | bash
# 4. Перезапустить Claude Code
# 5. Проверить:  /gemini Ответь: GEMINI CONNECTOR OK
```

### Триггер-фразы

- "подключи гемини"
- "связка claude+gemini"
- "настрой gemini"

---

## Author

[@sergeyramas](https://github.com/sergeyramas) — I publish proven AI agent processes as reusable skills at [sergeyramas.vercel.app](https://sergeyramas.vercel.app).
