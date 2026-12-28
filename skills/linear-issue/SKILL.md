---
name: linear-issue
description: "Use when reading, creating, splitting, associating or updating Linear issues and their development status."
---

# Linear Issue

总控通过已授权的 Linear 连接管理任务。目标 Team / Project 及约定凭证变量名优先从当前项目 `docs/engineering/workflow.md` 读取（环境变量可覆盖），避免多项目并行串单。优先复用已有 Issue，按需拆分并关联父子任务。

记录目标、验收、依赖、状态；正式 Spec 或 Plan 用 project-docs，工单只链接，不复制全文。关键节点更新状态，达到实际验收要求才标 Done。使用 Personal API Key（`lin_api_...`）直连 GraphQL 时，请求头须发裸 `Authorization`（不带 `Bearer`）。

连接中断时本地记录任务与待同步状态，不阻塞开发；恢复后按稳定任务 ID 查询、关联及去重同步。
