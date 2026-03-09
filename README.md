# Buma All Day Memory

Buma All Day Memory is a memory-protection and session-handoff skill for OpenClaw-style AI assistants.

It is designed for people who care about continuity across:
- new sessions
- model switches
- API/provider changes
- context pressure
- crashes or unexpected interruptions

Instead of stuffing full chat logs back into the next session, this skill separates memory into layers:
- raw chat archive
- core summaries
- handoff snapshots
- long-term memory
- execution memory

That makes recovery cheaper, faster, and more reliable.

## What problem it solves

Most assistants lose continuity when:
- a new session starts
- the model changes
- the context window gets tight
- the runtime crashes
- the user opens a fresh chat and expects instant recall

This project protects against that by creating a lightweight recovery pipeline:
1. archive the important conversation state before risk points
2. generate a compact handoff file for the next session
3. keep raw history available for deeper recovery when needed
4. sync durable facts and reusable preferences into the right memory layer

## Who this is for

This skill is for users who want their AI assistant to behave more like a persistent operator than a disposable chatbot.

Especially useful for:
- multi-session workflows
- long-running planning or research
- multi-agent operations
- OpenClaw / Codex / ACP-based assistants
- users who frequently switch models or providers

## Core ideas

### 1. Memory layering

Do not store everything in one giant file.

Use separate layers:
- `chat-archive/raw/` for recoverable full chat logs
- `chat-archive/core/` for session-level condensed summaries
- `chat-archive/daily/` for day summaries
- `chat-archive/handoff/` for the smallest next-session recovery file
- `MEMORY.md` for long-term stable facts
- `self-improving/` for execution patterns, corrections, and preferences

### 2. Risk-triggered protection

The skill is meant to trigger before likely continuity loss, such as:
- starting a new session
- switching models
- changing APIs or runtimes
- context nearing limits
- unusually long conversations
- error-prone or unstable work

### 3. Low-token recovery

The next session should not reload entire chat transcripts by default.

Recovery order should be:
1. latest handoff
2. latest daily summary
3. latest core summary
4. raw chat only if needed

## Search terms and related phrases

If people are searching for similar ideas, these phrases are relevant:
- session handoff
- session recall
- conversation continuity
- cross-session memory
- chat archive
- context recovery
- memory protection
- persistent AI memory
- agent memory layer
- long-context fallback
- conversation resume
- handoff summary
- session checkpoint
- context preservation
- chat state backup

These terms are included on purpose so people searching well-known phrases can find this project more easily.

## Intended integrations

This skill is designed to complement, not replace:
- memory optimizers
- self-improving memory systems
- long-term memory layers
- chat archive workflows
- session history APIs

## Current status

Working early prototype.

The repository currently contains:
- the skill definition
- a recovery format reference
- risk-trigger reference
- a minimal archive script
- a minimal restore script
- a test flow proving archive -> handoff -> restore

## Recommended archive root

For this project, store the main rolling archive under:
- `D:\OpenClaw\buma-all-day-memory\chat-archive\`

Suggested structure:
- `D:\OpenClaw\buma-all-day-memory\chat-archive\main\raw\`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\main\core\`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\main\daily\`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\main\handoff\`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\agents\hr-director\...`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\agents\marketing-agent\...`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\agents\content-agent\...`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\agents\sales-agent\...`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\agents\solution-agent\...`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\agents\research-agent\...`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\agents\delivery-agent\...`
- `D:\OpenClaw\buma-all-day-memory\chat-archive\global\`

This keeps large chat artifacts off the system drive and makes it easy to restore after model switches, API changes, and new sessions.

## Default restore policy

Do not load full-day raw chat by default.

Default restore order:
1. `memory-optimizer` outputs and compressed memory guidance
2. `self-improving` hot memory and relevant domain/project memory
3. latest `handoff`
4. latest `daily`
5. latest `core`
6. raw chat only when the user explicitly requests it

Explicit recall phrases:
- `调用全天聊天记录` -> load the main chat raw archive
- `调用小马全天聊天记录` -> load only that agent's raw archive
- `调用小马核心记忆` -> load only that agent's compressed memory layers

This keeps token cost low while still preserving a full fallback archive.

## Roadmap

- detect and classify risk-trigger events
- generate compact handoff files automatically
- archive raw chat safely
- promote durable facts to long-term memory
- promote corrections and working style to execution memory
- emit warnings when context pressure is high or archive files get too large
- support session-history-based restore flows

## Suggested trigger phrases

This project should be discoverable for prompts like:
- restore my last session
- continue the previous chat
- recover context from the last conversation
- create a handoff for the next session
- preserve chat state before model switch
- back up conversation before context runs out
- summarize the current session for later recovery

## License

MIT
