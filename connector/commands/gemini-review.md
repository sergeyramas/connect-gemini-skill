---
description: Independent code review of the current git changes by Google Gemini — second opinion alongside Claude/Codex
argument-hint: '[optional focus area or path]'
allowed-tools: Bash(gemini:*), Bash(git:*), Read, Glob, Grep
---

Get a second-opinion code review from Gemini on the current working changes. Review-only — do not apply fixes.

Optional focus: $ARGUMENTS

## Steps

1. Scope the change:
   - `git status --short --untracked-files=all`
   - `git diff` (working tree) and `git diff --cached` (staged)
   - Treat untracked files as reviewable — include their contents.
2. Send to Gemini for review (suppress cosmetic stderr):
   - Small diff: `git diff | gemini --skip-trust -p "Review this diff for correctness bugs, security issues, and design/simplicity problems. Be concrete, cite file:line. Focus: $ARGUMENTS" 2>/dev/null`
   - Large diff or many files: point Gemini at the repo with `--include-directories <path>` so it reads full context, not just the patch.
3. Return Gemini's findings, attributed to **Gemini**. Keep them separate from your own view; if you disagree with a finding, say so.

## Rules

- Review-only: do not edit, patch, or stage anything.
- If there is nothing to review (clean tree, empty diff), say so instead of inventing findings.
- Report CLI errors (auth/quota) verbatim.
