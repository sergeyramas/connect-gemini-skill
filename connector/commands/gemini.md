---
description: Ask Google Gemini (local CLI) a question and return its answer — independent second model, Google-grounded web search, huge context
argument-hint: <your question or task>
allowed-tools: Bash(gemini:*), Read, Glob, Grep
---

Run a one-shot Gemini query through the locally installed, already-authenticated `gemini` CLI and return Gemini's answer to the user.

User's request:
$ARGUMENTS

## How to run

- Primary (clean text): `gemini --skip-trust -p "<the user's request>" 2>/dev/null`
  - stderr carries only cosmetic warnings (256-color / ripgrep); suppress it with `2>/dev/null`.
  - For machine-parseable output use `-o json` and read the response field.
- Model selection: default model is fine; add `-m gemini-2.5-flash` for cheap/fast bulk work.
- Large context: add `--include-directories <path>` to give Gemini whole folders, or pipe content via stdin: `cat bigfile | gemini --skip-trust -p "..."`.
- Fresh facts: tell Gemini explicitly to use its `google_web_search` tool.

## Rules

- This is a read/think query. Do NOT pass `--yolo` and do NOT let Gemini edit files here.
- Return Gemini's answer clearly attributed as **"Gemini:"**. Do not silently blend it into your own voice.
- If Gemini's answer conflicts with your own analysis, surface the disagreement explicitly rather than papering over it — the value is the second opinion.
- If the CLI errors (auth, quota), report the raw error; do not fabricate an answer.
