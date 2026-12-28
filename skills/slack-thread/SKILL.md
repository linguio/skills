---
name: slack-thread
description: "Use when a coordinator reports the real-time status and lifecycle of a development issue to its Slack thread."
---

# Slack Thread

一个 Issue 一个 Thread，仅总控播报。目标频道 ID 优先从当前项目 `docs/engineering/workflow.md` 读取（环境变量可覆盖）；全 Workspace 共用同一个 Bot，按频道隔离多项目，绝不参与派活。消息用简短中文：实际执行者 / 当前阶段 / 关键进展或结果（具备 `chat:write.customize` 时可按实际执行角色显示名称与图标）。

只发开始、重要阶段切换、阻塞、验收、交付等关键变化；主消息可更新当前状态，不刷屏、不贴日志、不逐条播报命令。

连接中断时继续工作，保留关键待同步结果；恢复后核对现有 Thread，按需合并补发，避免重复消息。
