# project-inception

面向独立开发者与小团队的**商业新项目立项前标准工作流与跨工具 Agent Skill**。

核心目标：把每个新项目动工前必做的调研、合规、成本测算与 MVP 界定沉淀为可复用的 5 关（Gate 0 -- Gate 4）标准流程，告别每次开新项目重新敲提示词或拍脑袋直接写代码。

## 核心工作流（Gate 0 -- Gate 4）

| 阶段 | 名称 | 核心产出 | 过关标准（Go / No-Go） |
| :--- | :--- | :--- | :--- |
| **Gate 0** | 想法与约束界定 | `00-brief.md` | 说清卖给谁、解决什么问题，明确时间/资金预算与止损线 |
| **Gate 1** | 痛点与竞品调研 | `01-pain-points.md`、`02-competitors.md` | 用一手证据证明痛点存在，回答「用户为何不选免费替代品而付费」 |
| **Gate 2** | 商业、获客与合规 | `03-business-gtm.md`、`04-compliance-risk.md` | 收款链路走通、无致命版权/合规硬伤、至少有 1 条清晰冷启动获客通道 |
| **Gate 3** | 核心壁垒与成本 PoC | `05-tech-cost-poc.md` | 实测最核心 1--2 个难点可用，算清单次边际成本、毛利与防刷熔断 |
| **Gate 4** | 极简 MVP 与验证交接 | `06-mvp-prd.md`、`07-validation-plan.md` | 砍出最小付费闭环、定好埋点与验证指标，生成研发可接手的 PRD 与规范文档 |

### 按需挂载的专项检查单（Addons）

在 Gate 0 识别项目特征后，按需启用 `skills/project-inception/assets/addons/` 下的专项检查单：

- `ai-cost`：AI / 语音 / 视频类项目（效果盲测、单次 API 成本、防薅羊毛限额与熔断）
- `overseas`：出海项目（多语言 i18n、海外收款与 VAT、弱网与移动端兼容、英文 SEO）
- `content`：内容 / 教育 / 题库类项目（原创版权、内容供应链、质量校准、考期/季节波动）
- `b2b`：B 端项目（决策链、试点转付费、组织权限、交付与售后）

## 仓库结构

```text
project-inception/
├── AGENTS.md                                  # 项目唯一规范源
├── CLAUDE.md                                  # 兼容入口
├── README.md                                  # 使用说明
├── ROADMAP.md                                 # 进度快照与验证记录
├── scripts/
│   ├── init-inception.sh                      # 便捷入口：初始化任意目标项目的立项文档
│   └── install-skill.sh                       # 安装全局 Skill 软链
└── skills/
    └── project-inception/                     # 自包含跨工具 Agent Skill
        ├── SKILL.md
        ├── references/
        │   ├── gate-playbook.md               # 各关卡执行步骤与防偷懒规范
        │   ├── research-methods.md            # 一手痛点挖掘与三类竞品拆解方法
        │   └── go-no-go-rubric.md             # 过关评审量表与红旗预警清单
        ├── assets/
        │   ├── templates/                     # 00~07 标准化立项模板
        │   └── addons/                        # 4 份赛道专项检查单
        └── scripts/
            └── init_inception.sh              # 自包含初始化脚本
```

## 快速开始

### 1. 全局安装 Agent Skill

运行安装脚本，将 `skills/project-inception` 软链到全局技能目录（默认 `~/.agents/skills/project-inception`，并支持通过参数扩展其他目录）：

```bash
./scripts/install-skill.sh
```

安装完成后，在任意新项目目录里直接对 AI Agent 说：

> 「用 `project-inception` 流程启动一个新项目，我想做 xxx」

Agent 会自动按 Gate 0 -> Gate 4 逐关引导、初始化立项文档、执行一手调研并做过关评审。

### 2. 手动初始化目标项目立项目录

也可以直接用脚本为任意项目生成 `docs/inception/` 立项骨架：

```bash
# 仅生成通用 00~07 模板
./scripts/init-inception.sh /path/to/your-project

# 挂载专项检查单（逗号分隔：ai-cost,overseas,content,b2b 或 all）
./scripts/init-inception.sh /path/to/your-project --addons ai-cost,overseas,content

# 如需覆盖已有模板文件，显式追加 --force
./scripts/init-inception.sh /path/to/your-project --addons all --force
```

## 规范与路线图

- 工程与维护规范见 [AGENTS.md](./AGENTS.md)。
- 当前状态、后续迭代与验证记录见 [ROADMAP.md](./ROADMAP.md)。
