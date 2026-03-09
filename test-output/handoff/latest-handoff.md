# Session Handoff

- Latest session: demo-session
- Date: 2026-03-10
- Core summary: 2026-03-10-demo-session-core.md

## Continue From Here
- Read the core summary first.
- Fall back to raw archive only if details are missing.

## Snapshot

- 爸爸：我们想做一个布玛全天记忆 skill。
- 布玛：目标是保护聊天连续性，避免新会话、换模型、API 切换时丢上下文。
- 爸爸：要分层保存，既要有全文档案，也要有低 token 的交接摘要。
- 布玛：记忆层建议分为 raw、core、daily、handoff、MEMORY.md、self-improving。
- 爸爸：上下文快满、出现 bug、准备开新会话时，都要自动触发保护。
- 布玛：同时要能提醒文件太大、上下文太满、恢复可能不完整。
