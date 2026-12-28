---
name: agent-dispatch
description: "Use when an authorized coordinator needs to split development work, dispatch an available worker or reviewer CLI, track its execution or resume a delegated task."
---

# Agent Dispatch

按任务选择可用 Worker / Reviewer（如 `codex`、`claude`、`grok` 或独立子 Agent）、模型与真实支持的 CLI 模式，使用 preflight-check 检查必要能力；不绑定厂商或擅自更换指定模型。业务代码改动统一经独立 Worker 会话执行，Worker 只与总控通信，不直接写 Linear、Slack 或全局状态文档。

派活前先核对当前项目 `AGENTS.md` 与 `docs/engineering/workflow.md` 的分支和工作区约束（若项目禁止擅自建 `worktree` 或 `feature/*` 分支，须优先遵守项目规则）。在项目允许时，复杂任务按需使用 Superpowers 的 writing-plans、dispatching-parallel-agents、using-git-worktrees。拆分独立范围，避免多人同时改同一部分。

交接任务 ID、目标与验收、工作区/基线、修改范围和必要验证；Worker 用 worker-code，Reviewer 用 cross-review。

回传实际执行者、模型、会话或任务 ID、关键结果及证据。断开、限额或失败时保存进度，核对原任务后续跑或修复，必要时切换可用 Worker 并同步状态；其他可做的任务继续。不要重复派活，不虚报完成。
