---
name: coding-workflow
description: "Use for software development workflows and standalone dev tasks: multi-agent coordination, preflight checks (tools/auth/Linear/Slack/GitHub), requirement/bug/design discussion, Linear issue management, dispatching worker CLIs (Codex/Claude/Grok), scoped worker coding/testing, cross-model code review and acceptance, project documentation/specs/roadmaps, Git diff review/commit/push/merge, and Slack issue thread status updates."
---

# Coding Workflow

**唯一原则：每个角色只做自己的职责，通过明确交接协作。**

需求经确认后，总控自主推进到验收，用户不必参与每一步。按当前任务**只读取**下面对应的 `references/*.md` 规范，不一次性加载无关章节，也支持单独执行任意环节（如只做提交、只写文档、只建工单）。

| 环节 / 独立任务 | 按需读取规范 |
|---|---|
| 能力、鉴权与环境预检 | [references/preflight-check.md](references/preflight-check.md) |
| 需求、Bug 与方案讨论 | [references/project-discussion.md](references/project-discussion.md) |
| Linear 工单管理 | [references/linear-issue.md](references/linear-issue.md) |
| 拆单与通用 Worker CLI 派活 | [references/agent-dispatch.md](references/agent-dispatch.md) |
| Worker 编码、调试与测试 | [references/worker-code.md](references/worker-code.md) |
| 交叉审核与独立验收 | [references/cross-review.md](references/cross-review.md) |
| 项目文档、Spec、路线图与模板 | [references/project-docs.md](references/project-docs.md)（模板：[doc-templates.md](references/doc-templates.md)） |
| Git 差异审查、提交与推送 | [references/git-commit.md](references/git-commit.md) |
| Slack 频道工单状态播报 | [references/slack-thread.md](references/slack-thread.md) |

*(云端新窗口初始化见独立 Skill `agy-cloud-bootstrap`；第三方全局技能清单见独立 Skill `personal-harness`。)*

## 总控边界与降级

总控负责规划、交接、验收、状态文档与外部同步，**默认不直接改动业务代码**；Worker 只负责实现与验证且仅与总控通信；审核者独立审核。即使由总控同源模型承担编码，也优先走独立 Worker CLI 或隔离子 Agent。不固定 Agent、模型或节点顺序。只有复杂、有风险或用户要求的内容才需要额外需求审核。总控在确认范围内自主决策，只在影响产品方向、验收或需要新增授权时询问用户。

**断点与降级：** 总控在关键交接、阻塞及验收时保存一份可持久恢复的任务记录（优先已有 Issue 或宿主持久记录；不可用时用项目工作区内不提交的本地记录）。记录任务 ID、目标/验收引用、当前节点、负责角色、工作区/分支/基线、已完成证据、待同步事项和下一步。恢复先核对实际状态、已有会话、差异、提交和外部记录，从断点继续，不重复派活、建单或提交。

按需执行 `references/preflight-check.md` 检查当前节点依赖。Linear、Slack、非必要 Skill 或远端暂时不可用，降级记录并继续独立可做的工作，不阻塞全流程；恢复后去重同步。仅暂停真正依赖缺失能力的节点。确实没有可用独立 Worker 时才降级为单 Agent 模式直接完成已授权工作；需要的独立验收仍标为待验收，由用户或后续独立审核者确认。若环境会被销毁，使用获授权的持久存储保留可恢复结果；没有持久存储或可唤醒任务时，不承诺跨环境自动恢复。

独立验收通过后按授权完成交付；未通过交 Worker 修复，无法完成的验收保留待确认。未授权的外部操作不自动执行。

[研发流程图](references/workflow.svg)
