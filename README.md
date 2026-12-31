# skills

个人通用 Agent Skills，供本地与云端开发复用。`skills/` 下严格收口为 **3 个顶层 Skill 目录**，子规范放在 `references/` 内按需渐进读取。

## Top-Level Skills

| Skill | 职责 |
|---|---|
| `coding-workflow` | 研发协作全流程总入口与子规范集合（按环节按需读取 `references/*.md`） |
| `agy-cloud-bootstrap` | Antigravity 云端 Linux 环境一键初始化与悬空软链清理 |
| `personal-harness` | 个人常用第三方全局 Skills 与插件清单（`superpowers`、`diagram-design`） |

### `coding-workflow` 内置按需子规范（`references/`）

- `preflight-check.md` — 工具、鉴权、云端映射与环境检查
- `project-discussion.md` — 需求、Bug 与方案讨论
- `linear-issue.md` — Linear 工单管理
- `agent-dispatch.md` — 拆单与通用 Worker CLI 派活
- `worker-code.md` — Worker 编码、调试、测试与修复
- `cross-review.md` — 交叉审核与独立验收
- `project-docs.md` & `doc-templates.md` — 文档规范与简版模板
- `git-commit.md` — Git 差异审查与提交操作
- `slack-thread.md` — Slack 工单状态播报
- [研发流程图](skills/coding-workflow/references/workflow.svg)

第三方能力统一由 `personal-harness` 声明并按需引用，而非复制源码。项目专属规则及非敏感外部映射（Linear Project、Slack 频道）留在各项目 `AGENTS.md` 和 `docs/engineering/workflow.md`。

## Install

安装已发布的个人 Skills（仅安装上述 3 个顶层目录及其附属 `references/`、`scripts/`）：

```bash
npx skills add linguio/skills -g -y
```

云端新窗口一键初始化（同步本仓库、`personal-harness` 第三方 Skills、三端单源软链、自动清理旧软链与安装 Worker CLI）：

```bash
git clone https://github.com/linguio/skills.git ~/github/skills && bash ~/github/skills/skills/agy-cloud-bootstrap/scripts/bootstrap.sh
```

需要 Superpowers 等第三方能力时，按实际宿主的支持方式安装和发现；工作流会检查使用到的依赖。安装与授权独立，不在 Skill 内自动写入凭证或更改宿主设置。
