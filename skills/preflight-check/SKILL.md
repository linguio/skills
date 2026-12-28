---
name: preflight-check
description: "Use before starting or resuming a development workflow, or entering a node that depends on tools, skills, authentication, permissions or connected services."
---

# Preflight Check

只检查当前任务实际依赖的能力，已有可用结果直接复用。

| 能力 | 检查内容 |
|---|---|
| Skills | 所需 Skill 可被目标 Agent 发现、读取 |
| Agent CLI | 可执行、登录、模型及调用模式 |
| Git / GitHub | git CLI、工作区与远端；按需 gh CLI 或授权连接器/SSH/HTTPS |
| Linear | API Key 或授权连接、目标项目及权限 |
| Slack | Bot Token 或授权连接、目标频道及权限 |
| 项目 | AGENTS.md、构建与验收环境 |

以实际检查为准，不输出凭证，不做虚假试写。区分可用、缺失、未验证；只暂停依赖缺失能力的必要节点，其他节点继续。可选连接失效则降级，恢复后补同步。无需每个阶段重新询问用户。
