---
name: git-commit
description: "Use when the user requests a Git commit, changeset review, release merge, or commit-message draft."
---

# Git Commit

先读取仓库根 `AGENTS.md` 及其链接的工程规范，确认分支、提交格式、身份与验证命令。用户明确指令优先；缺少关键规则时不要猜测。

- 核对当前分支、远端基线、`git status` 与差异；保留无关改动，不擅自切分支、重置或覆盖。
- 按改动目的分组提交；同一目标的代码、测试与配置一起提交，独立目标分开。
- 涉及代码或配置改动时，提交前按项目规范实际执行受影响的最小必要检查与测试，通过后再提交；纯文档仅做链接与格式检查，不跑无关构建。
- 按项目规范构造提交说明，不自动追加工具署名或 `Co-authored-by`；仅在明确授权后执行提交、推送、合并、打 Tag 或发布。
- 提交后核对提交号、作者、范围与工作区状态，报告实际通过、未运行或失败项；若涉及版本升级、打 Tag 或合并至主发布分支，附一份简洁的中文 Release 建议（无序列表列出核心变化，只写已实现与已验证项）。
