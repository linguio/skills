---
name: coding-workflow
description: "Use when coordinating a software development task or project with multiple agents, from a request, bug or existing issue through implementation, review and delivery."
---

# Coding Workflow

**唯一原则：每个角色只做自己的职责，通过明确交接协作。**

需求经确认后，总控自主推进到验收，用户不必参与每一步。按任务选用节点，不要求走完全部流程。

| 环节 | Skill |
|---|---|
| 云端初始化 | agy-cloud-bootstrap |
| 第三方全局技能清单 | personal-harness |
| 能力与连接检查 | preflight-check |
| 讨论 | project-discussion |
| 独立审核与验收 | cross-review |
| 工单 | linear-issue |
| 拆单与派活 | agent-dispatch |
| 编码与验证 | worker-code |
| 文档 | project-docs |
| Git | git-commit |
| 状态播报 | slack-thread |

总控负责规划、交接、验收、状态文档与外部同步，**默认不直接改动业务代码**；Worker 只负责实现与验证且仅与总控通信；审核者独立审核。即使由总控同源模型承担编码，也优先走独立 Worker CLI 或隔离子 Agent。不固定 Agent、模型或节点顺序。只有复杂、有风险或用户要求的内容才需要额外需求审核。总控在确认范围内自主决策，只在影响产品方向、验收或需要新增授权时询问用户。

**断点与降级：** 总控在关键交接、阻塞及验收时保存一份可持久恢复的任务记录（优先已有 Issue 或宿主持久记录；不可用时用项目工作区内不提交的本地记录）。记录任务 ID、目标/验收引用、当前节点、负责角色、工作区/分支/基线、已完成证据、待同步事项和下一步。恢复先核对实际状态、已有会话、差异、提交和外部记录，从断点继续，不重复派活、建单或提交。

preflight-check 只检查当前节点需要的能力。Linear、Slack、非必要 Skill 或远端暂时不可用，降级记录并继续独立可做的工作，不阻塞全流程；恢复后去重同步。仅暂停真正依赖缺失能力的节点。确实没有可用独立 Worker 时才降级为单 Agent 模式直接完成已授权工作；需要的独立验收仍标为待验收，由用户或后续独立审核者确认。若环境会被销毁，使用获授权的持久存储保留可恢复结果；没有持久存储或可唤醒任务时，不承诺跨环境自动恢复。

独立验收通过后按授权完成交付；未通过交 Worker 修复，无法完成的验收保留待确认。未授权的外部操作不自动执行。

[研发流程图](references/workflow.svg)
