# ROADMAP.md

## 当前状态快照

- 项目定位：商业新项目立项前标准工作流与跨工具 Agent Skill 仓库（`project-inception`）。
- 当前阶段：v1.0 初始版本已搭建并完成脚本、软链与路径完整性验证，可投入真实项目实战迭代。

## 进行中

（当前无进行中开发项）

## 待办

- 使用真实商业项目（如 `openhskk`）跑通第 1 遍完整 Gate 0 -- Gate 4 实战，并根据实操摩擦迭代模板与 Skill 描述。
- 评估是否补充 `evals/` 触发测试用例，验证跨工具（Claude Code / Codex / Antigravity）触发准确率。

## 最近完成

- `2026-12-07 16:41` 完成 `project-inception` 独立仓库搭建，包含项目规范文档（`AGENTS.md`、`CLAUDE.md`、`README.md`、`ROADMAP.md`、`.gitignore`）、自包含跨工具 Skill（`skills/project-inception/SKILL.md` + 3 份参考手册）、Gate 0 -- Gate 4 全部 8 份标准模板、4 份赛道专项 Addons、一键初始化脚本及全局安装脚本，并已软链安装至 `~/.agents/skills/project-inception`。

## 最近验证

- `2026-12-07 16:41` 对 3 份 Shell 脚本执行 `bash -n` 语法检查，全部通过。
- `2026-12-07 16:41` 通过全局软链 `/Users/rebornnie/.agents/skills/project-inception/scripts/init_inception.sh` 与仓库入口脚本在 `.tmp/test-init/` 执行初始化、幂等防覆盖及非法 `--addons` 失败路径测试，新建 12 份文档、二次执行跳过 12 份且未覆盖自定义内容、非法参数正常返回非零状态；全部 17 个 Skill 资产路径通过软链可达，测试目录已清理。
