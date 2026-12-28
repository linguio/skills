---
name: preflight-check
description: "Use before starting or resuming a development workflow, or entering a node that depends on tools, skills, authentication, permissions or connected services."
---

# Preflight Check

只检查当前任务实际依赖的能力，已有可用结果直接复用。

| 能力 | 检查内容 |
|---|---|
| Skills | 所需个人 Skill 及 `personal-harness` 第三方依赖可被目标 Agent 发现、读取 |
| Agent CLI | 可执行、登录、模型及调用模式（新云机缺失时先跑 `agy-cloud-bootstrap`） |
| Git / GitHub | git CLI、工作区与远端；按需 gh CLI 或授权连接器/SSH/HTTPS（私有仓需已挂载项目作用域） |
| Linear | API Key 或授权连接、目标 Team/Project 及读写权限 |
| Slack | Bot Token 或授权连接、目标频道及权限 |
| 项目 | `AGENTS.md`、`docs/engineering/workflow.md`（含非敏感外部映射）、构建与验收环境 |

**云端鉴权与映射注意点：**
- 优先从当前项目 `docs/engineering/workflow.md`（或环境变量覆盖）读取目标 Linear Project、Slack 频道 ID 及约定的凭证变量名；凭证值绝不写入仓库。
- **Linear**：Personal API Key（`lin_api_...`）**禁止带 `Bearer` 前缀**，须发送裸 `Authorization: $KEY`；在代理替换型云端环境中须以原生环境变量（`raw_secret`）注入，不能用仅匹配 `Bearer` 的代理秘密模式。
- **Slack**：Bot Token（`xoxb-...`）使用标准 `Authorization: Bearer $TOKEN`（`http_secret` 可用）；权限须配置在 **Bot Token Scopes**（非 User Token Scopes，至少含 `chat:write`，建议加 `chat:write.customize` 与频道历史权限），且 Bot 已加入目标频道。

以实际检查为准，不输出凭证，不做虚假试写。区分可用、缺失、未验证；只暂停依赖缺失能力的必要节点，其他节点继续。可选连接失效则降级，恢复后补同步。无需每个阶段重新询问用户。
