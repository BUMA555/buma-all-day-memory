# Risk Triggers

Use these events as memory-protection triggers.

## Heavy-risk triggers
- model switch
- API switch
- runtime switch
- new session start
- crash recovery
- explicit user request such as "调用全部聊天记录"
- explicit user request such as "备份一下聊天"

## Medium-risk triggers
- conversation becomes unusually long
- complex multi-step work continues for a long time
- multiple important decisions were just made
- context appears close to practical limits

## Required behavior on heavy-risk trigger
1. Read the latest `chat-archive/handoff/latest-handoff.md` if it exists
2. Read the latest daily summary
3. Read the latest core summary
4. If the user explicitly asks for all chat records, read raw archives from `chat-archive/raw/`
5. Write a fresh handoff snapshot
6. Warn the user that memory protection was triggered

## Required behavior on explicit full-history request
If the user explicitly asks for all chat records or asks to recall everything:
- main session phrase `调用全天聊天记录` -> read from `D:\OpenClaw\buma-all-day-memory\chat-archive\main\raw\`
- agent phrase `调用<agent-name>全天聊天记录` -> read only from that agent's `raw\`
- summarize before replying
- avoid dumping giant raw files unless the user explicitly wants verbatim output

## Required behavior on normal recovery
On normal recovery, do not read raw chat first.
Use this order:
1. `memory-optimizer`
2. `self-improving`
3. `handoff`
4. `daily`
5. `core`
6. `raw` only with explicit user command or severe recall failure
