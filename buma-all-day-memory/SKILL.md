---
name: buma-all-day-memory
description: Protect chat continuity for OpenClaw-style assistants by archiving raw conversation, generating compact handoff summaries, warning about context-risk events, and restoring the most relevant memory after new sessions, model switches, API changes, crashes, or other likely context-loss moments. Use when the user wants persistent conversation continuity, session recall, context recovery, cross-session memory, chat backup, or lightweight handoff between sessions.
---

# Buma All Day Memory

Protect conversation continuity without wasting the next session's context window.

## Use this skill when

Use this skill when any of these are true:
- the user wants continuity across new sessions
- the user wants the previous chat recovered quickly
- a model or provider switch may break continuity
- context pressure is rising and a handoff should be prepared
- a long or important conversation needs durable backup
- a bug, crash, or risky action may interrupt the session

## Goals

- Preserve important chat state before context is lost
- Separate raw chat from low-token recovery summaries
- Keep durable facts, working preferences, and execution lessons in the right layer
- Make the next session recover fast from the smallest useful file first
- Warn the user when memory artifacts become too large or risky

## Memory layers

Use these layers together:
- `chat-archive/raw/` -> full chat archive
- `chat-archive/core/` -> per-session condensed summary
- `chat-archive/daily/` -> daily summary
- `chat-archive/handoff/` -> smallest next-session restore file
- `memory/YYYY-MM-DD.md` -> factual daily continuity
- `MEMORY.md` -> stable long-term facts
- `self-improving/` -> execution lessons, corrections, and preferences

## Trigger levels

### Light trigger

Use when:
- the conversation is getting long
- a natural checkpoint appears
- the user asks to remember current progress

Actions:
- update `chat-archive/handoff/`
- update `chat-archive/daily/`
- append important facts to `memory/YYYY-MM-DD.md`

### Heavy trigger

Use when:
- a new session is about to start
- a model or API switch is happening
- context loss seems likely
- the runtime is unstable
- the user explicitly asks for backup or protection

Actions:
- archive raw chat into `chat-archive/raw/`
- write a condensed session summary into `chat-archive/core/`
- refresh `chat-archive/handoff/`
- sync durable facts into `memory/YYYY-MM-DD.md` and `MEMORY.md`
- sync reusable execution lessons into `self-improving/`
- warn the user if anything failed or grew too large

## Recovery order

On next-session restore, read in this order:
1. `memory-optimizer` outputs and compressed memory guidance
2. `self-improving` hot memory and only the smallest relevant domain or project files
3. latest file from `chat-archive/main/handoff/` or the current agent's `handoff/`
4. latest file from `chat-archive/main/daily/` or the current agent's `daily/`
5. latest file from `chat-archive/main/core/` or the current agent's `core/`
6. raw archive only if the user explicitly requests it or summaries are clearly insufficient

Do not load raw chat by default unless the compact summaries are insufficient.

## Explicit recall commands

Treat these as high-priority recall commands:
- `调用全天聊天记录` -> load the main chat raw archive
- `调用<agent-name>全天聊天记录` -> load only that agent's raw archive
- `调用<agent-name>核心记忆` -> load only that agent's compressed memory layers

If recall still looks incomplete after compressed memory recovery, tell the user that recovery may be partial before reading raw archives.

## Handoff format

Read `references/recovery-format.md` and produce the smallest useful summary containing:
- assistant identity
- user identity
- current conversation theme
- confirmed decisions
- active tasks
- blockers or risks
- important preferences and rules
- the next best action

## Safety and efficiency

- Prefer summaries over full transcripts for restore
- Never silently drop important decisions
- Warn when files become too large for efficient reuse
- Keep one source of truth per layer instead of duplicating everything everywhere
- If uncertain whether something is a durable fact or an execution lesson, store the fact in `memory/` and the lesson in `self-improving/`

## Warning conditions

Tell the user when:
- context appears close to its practical limit
- handoff files are growing too large
- daily summaries are bloated
- archive write failed
- restore inputs are incomplete
- recovery may be partial or stale

## Bundled resources

- `references/recovery-format.md` -> recommended handoff structure
- `references/risk-triggers.md` -> when to trigger protection and what to read
- `references/agent-map.md` -> main session and per-agent archive keys
- `scripts/archive-session.ps1` -> archive and summary flow
- `scripts/restore-last-session.ps1` -> handoff-first recovery flow

## Notes

This skill is designed to work alongside memory-optimizer and self-improving workflows. It is the coordinator for archive, handoff, restore, and warning behavior.
