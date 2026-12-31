---
name: personal-harness
description: "Use when checking, installing, updating or managing the user's curated third-party global skills and plugins (such as superpowers and diagram-design) across Antigravity, Codex CLI and Claude Code."
---

# Personal Harness

集中声明个人跨项目复用的**第三方全局 Skills 与插件清单**，作为云端初始化（`agy-cloud-bootstrap`）和环境自检（`coding-workflow` → `references/preflight-check.md`）的唯一来源，不在仓库内拷贝第三方源码。

## 当前清单（见 `manifest.json`）

| 名称 | 类型 | 来源 | 用途与宿主方式 |
|---|---|---|---|
| `superpowers` | 宿主插件 / 第三方技能集 | `obra/superpowers` | 流程纪律（`brainstorming`、`writing-plans`、`test-driven-development`、`systematic-debugging`、`verification-before-completion` 等）；Antigravity 优先通过官方已连接插件使用，Codex / Claude 如需本地同步可按需拉取 |
| `diagram-design` | Git 第三方 Skill | `cathrynlavery/diagram-design`（`skills/diagram-design`） | 架构图、泳道图、流程图 HTML/SVG/PNG 设计与几何自动校验；克隆到 `~/github/third-party/diagram-design` 并单源软链至 `~/.agents/skills/`、`~/.codex/skills/`、`~/.claude/skills/` |

## 维护规则

- 新增或移除常用第三方 Skill 时，仅更新同目录 `manifest.json` 与上表；`agy-cloud-bootstrap/scripts/bootstrap.sh` 会自动读取清单执行同步。
- 所有第三方源码均放在 `~/github/third-party/`，与个人 `~/github/skills` 物理隔离，统一通过软链暴露给 AGY / Codex / Claude，避免多份副本漂移。
- 凭证与登录态独立管理，不写入清单或脚本。
