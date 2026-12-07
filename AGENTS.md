# AGENTS.md

## 项目定位

`project-inception` 是面向个人独立开发者与小团队的**新项目立项前标准工作流与跨工具 Agent Skill 仓库**。用于把商业新项目开工前的关键验证（需求痛点、竞品拆解、商业合规、技术与成本 PoC、极简 MVP 边界）沉淀为可复用模板与自动化关卡流程，避免每次开新项目重新摸索或重复编写提示词。

## 核心目录及职责

```text
project-inception/
├── AGENTS.md                           # 本项目唯一规范源
├── CLAUDE.md                           # 兼容入口，指向 AGENTS.md
├── README.md                           # 当前真实状态、目录说明与使用指南
├── ROADMAP.md                          # 当前进度快照与验证记录
├── scripts/
│   ├── init-inception.sh               # 仓库根目录便捷入口，转发调用 Skill 内置初始化脚本
│   └── install-skill.sh                # 将 skills/project-inception 软链安装至全局技能目录
└── skills/
    └── project-inception/              # 完全自包含的跨工具标准 Agent Skill（唯一资产源）
        ├── SKILL.md                    # 总控说明：触发条件、Gate 0--4 流程与渐进加载指针
        ├── references/                 # 阶段执行手册、一手调研方法论、Go / No-Go 评审量表
        ├── assets/
        │   ├── templates/              # Gate 0--Gate 4 对应 00~07 标准化 Markdown 模板
        │   └── addons/                 # 按项目类型挂载的专项检查清单（AI、出海、内容、B2B）
        └── scripts/
            └── init_inception.sh       # 自包含初始化脚本：将模板和选定 addon 复制到目标项目 docs/inception/
```

## 工作流导航与文档指针

- 使用方式、安装步骤与命令示例见 `README.md`。
- 当前里程碑、待办与验证历史见 `ROADMAP.md`。
- Skill 主入口见 `skills/project-inception/SKILL.md`，详细阶段规范见 `skills/project-inception/references/`。

## 工程边界与执行纪律

- **单一资产源**：模板、专项检查单和初始化脚本统一维护在 `skills/project-inception/` 下，确保软链安装或独立打包时零断链；不得在仓库根目录复制维护第二份模板副本。
- **渐进披露**：`skills/project-inception/SKILL.md` 保持精炼（建议控制在 300 行以内），深度方法论和长清单下沉到 `references/`、`assets/templates/` 与 `assets/addons/`。
- **通用与专项解耦**：`templates/` 只放所有商业新项目都必做的通用字段；特定赛道（AI 成本、出海收款、教研内容、B2B 销售等）统一放进 `addons/` 按需挂载，避免流程臃肿。
- **脚本可移植性**：`init_inception.sh` 与 `install-skill.sh` 仅依赖 POSIX `sh` / `bash` 与基础系统命令，不引入额外运行时依赖；复制模板时默认不覆盖目标项目已填写的立项文档（除非显式传入 `--force`）。

## 验证入口

修改脚本、模板或 Skill 后，至少完成以下检查：

1. Shell 语法校验：`bash -n scripts/init-inception.sh scripts/install-skill.sh skills/project-inception/scripts/init_inception.sh`
2. 临时目录初始化测试：将脚本输出到 `.tmp/test-init/` 验证 `00`--`07` 模板与指定 `--addons` 复制完整、幂等不误覆盖，测试后清理 `.tmp/test-init/`。
3. 路径与引用核对：确认 `SKILL.md` 中引用的所有 `references/`、`assets/`、`scripts/` 相对路径真实存在。

## 项目特有红线

- 不在模板或 Skill 中硬编码任何具体业务项目的敏感信息、密钥或私有数据；实战立项文档应写入各自目标项目的 `docs/inception/` 目录。
- `install-skill.sh` 写入用户全局技能目录时，不得强制删除非软链的现有目录，遇到冲突必须中止并提示用户处理。
