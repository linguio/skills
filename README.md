# skills

个人通用 Agent Skills，供本地与云端开发复用。

## Coding Workflow

每个角色只做自己的职责，通过明确交接协作。需求明确后自主推进，到验收再交给用户。非必要连接失效可降级，从持久任务记录恢复。

| Skill | 职责 |
|---|---|
| `coding-workflow` | 研发编排与恢复 |
| `agy-cloud-bootstrap` | Antigravity 云端 Linux 环境一键初始化 |
| `personal-harness` | 个人常用第三方全局 Skills 与插件清单（`superpowers`、`diagram-design`） |
| `preflight-check` | 工具、认证、权限与联通检查 |
| `project-discussion` | 需求、Bug 与方案讨论 |
| `cross-review` | 交叉审核与独立验收 |
| `linear-issue` | 工单管理 |
| `agent-dispatch` | 拆单与通用 CLI 派活 |
| `worker-code` | 编码、调试、测试与修复 |
| `project-docs` | 文档规范与维护 |
| `git-commit` | Git 验证与操作 |
| `slack-thread` | 工单关键节点与团队状态播报 |

[研发流程图](skills/coding-workflow/references/workflow.svg)

各 Skill 可独立使用。Coding Workflow 按需组合；第三方能力统一由 `personal-harness` 声明并按需引用，而非复制源码。项目专属规则及非敏感外部映射（Linear Project、Slack 频道）留在各项目 `AGENTS.md` 和 `docs/engineering/workflow.md`。

## Install

安装已发布的个人 Skills：

```bash
npx skills add linguio/skills -g -y
```

云端新窗口一键初始化（同步本仓库、`personal-harness` 第三方 Skills、三端单源软链与 Worker CLI）：

```bash
git clone https://github.com/linguio/skills.git ~/github/skills && bash ~/github/skills/skills/agy-cloud-bootstrap/scripts/bootstrap.sh
```

需要 Superpowers 等第三方能力时，按实际宿主的支持方式安装和发现；工作流会检查使用到的依赖。安装与授权独立，不在 Skill 内自动写入凭证或更改宿主设置。
