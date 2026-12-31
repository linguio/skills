---
name: agy-cloud-bootstrap
description: "Use when initializing or rebuilding an Antigravity cloud Linux VM (new window or reset environment) to install linguio/skills, personal-harness third-party skills, Worker CLIs, and verify GitHub/Linear/Slack connectivity."
---

# AGY Cloud Bootstrap

用于新开或重建 Antigravity 云端 Linux 虚拟机时，一键恢复个人研发环境。脚本幂等，可重复执行。

## 执行步骤

1. 运行同目录初始化脚本（默认安装 `linguio/skills`、`personal-harness` 中的默认第三方 Skill 以及 `@openai/codex`）：
   ```bash
   bash ~/github/skills/skills/agy-cloud-bootstrap/scripts/bootstrap.sh
   ```
   可选参数：`--skip-cli`（跳过 CLI 安装）、`--with-claude`（同时安装 Claude Code CLI）、`--with-superpowers-cli`（为 Codex/Claude 同步 `superpowers` 本地技能）。
2. 检查脚本输出摘要，只补齐实际缺失的授权项：
   - **Codex CLI 未登录**：运行 `codex login --device-auth`，将链接与一次性验证码发给用户在浏览器确认。
   - **GitHub 未连接或私有仓 403**：引导连接 GitHub 插件，并将目标私有仓库挂载到当前 Antigravity Project。
   - **Linear 凭证缺失**：通过 **`raw_secret`** 安全卡片保存 `LINEAR_API_KEY_AGY`（Linear 禁止 `Bearer` 前缀，不能用 `http_secret`）。
   - **Slack 凭证缺失**：通过 **`http_secret`**（`allowed-hosts="slack.com"`）安全卡片保存 `SLACK_BOT_TOKEN`。
3. 衔接 `coding-workflow`（读取 `references/preflight-check.md`），核验当前项目 `docs/engineering/workflow.md` 中的目标 Linear Project、Slack 频道与分支基线。

## 约束

- 严禁在脚本、Skill 或仓库中写入或打印任何 Token / API Key 明文。
- 所有 Skills 保持唯一源目录（`~/github/skills` 与 `~/github/third-party/`），通过软链共享给 `~/.agents/skills/`、`~/.codex/skills/`、`~/.claude/skills/`，脚本会自动清理悬空或已移除的旧软链，避免重复副本。
