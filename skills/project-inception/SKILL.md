---
name: project-inception
description: 商业新项目立项前标准工作流（Gate 0--Gate 4）。当用户提出一个新的商业想法、想做网站/App/SaaS/AI 产品或工具、询问「新项目开始前要做什么」「帮我立项」「先调研痛点和竞品」「评估这个项目能不能做」「按 project-inception 流程启动」或要求做立项可行性/需求与竞品/商业模式与 MVP 前置梳理时，务必使用此 Skill；即使当前目录是空的或用户只给了一句话想法，也应先用此流程跑完立项验证，而不是直接开始写代码或直接跳过调研去画重型架构。
---

# Project Inception（商业新项目立项前标准工作流）

把一个模糊的商业想法，通过 **5 个递进关卡（Gate 0 -- Gate 4）** 逐步验证为「有真实痛点证据、有清晰差异化、合规且算得过账、有冷启动获客路径、边界极简可落地」的立项包，再交接进入开发。

采用关卡制的原因很简单：绝大多数独立开发与小团队项目失败，不是因为代码写不出来，而是因为开工前没核实「有没有人真愿意掏钱」「能不能绕开免费替代品」「收款和版权能不能过」「单次成本会不会被薅穿」。每一关都设置 **Go / Pivot / Kill** 评审，目的是把试错成本锁死在写代码之前。

## 核心资产地图（按需加载，不要一次全读）

所有路径均相对于本 Skill 所在目录：

- **初始化脚本**：`scripts/init_inception.sh` -- 将通用模板与选定专项 Addons 复制到目标项目的 `docs/inception/`。
- **阶段执行手册**：`references/gate-playbook.md` -- 推进具体 Gate 前读取对应章节。
- **一手调研方法论**：`references/research-methods.md` -- 执行 **Gate 1** 痛点与竞品调研前读取。
- **过关评审量表**：`references/go-no-go-rubric.md` -- 每次做关卡评审或给 Go / Pivot / Kill 建议前读取。
- **通用模板**：`assets/templates/00-brief.md` ~ `07-validation-plan.md`。
- **专项 Addons**：`assets/addons/`（`addon-ai-cost.md`、`addon-overseas.md`、`addon-content.md`、`addon-b2b.md`）。

## 启动与断点续跑流程

每次触发本 Skill 时，先确认目标项目根目录（默认当前工作区），然后检查是否存在 `docs/inception/`：

1. **断点续跑（已有 `docs/inception/`）**：
   - 读取已有立项文档的过关评审区，向用户简明汇报「当前已完成到哪一关、下一关要做什么」，获得确认后从当前未通过的 Gate 继续。
2. **全新启动（尚无 `docs/inception/`）**：
   - 先执行 **Gate 0**：用一次聚焦提问（最多 5 个问题，不要逐条挤牙膏）向用户补齐想法边界（卖给谁、解决什么痛点、个人时间与资金预算、止损线、自带资源与明确不做的事），同时根据想法自动识别需要挂载哪些 `addons`（`ai-cost` / `overseas` / `content` / `b2b`）。
   - 用户确认 Gate 0 信息后，运行初始化脚本生成目标项目的 `docs/inception/` 目录并填写 `00-brief.md`：
     ```bash
     bash <skill-dir>/scripts/init_inception.sh <target-project-dir> --addons <comma-separated-addons>
     ```

## 5 关总览与推进纪律

| 关卡 | 核心任务 | 写入文档 | 必须参考 |
| :--- | :--- | :--- | :--- |
| **Gate 0** | 界定想法、约束预算、止损线并选定 Addons | `00-brief.md` | `references/gate-playbook.md` |
| **Gate 1** | 一手痛点/吐槽挖掘 + 三类竞品拆解 | `01-pain-points.md`、`02-competitors.md` | `references/research-methods.md` |
| **Gate 2** | 商业模式、付费墙、冷启动获客 + 版权/收款/合规 | `03-business-gtm.md`、`04-compliance-risk.md` + 相关 Addons | `references/gate-playbook.md` |
| **Gate 3** | 核心技术/体验难点 PoC + 单位经济成本与防刷风控 | `05-tech-cost-poc.md` + 相关 Addons | `references/gate-playbook.md` |
| **Gate 4** | 极简 MVP PRD、转化埋点、Smoke Test 与工程交接 | `06-mvp-prd.md`、`07-validation-plan.md` + 项目根文档 | `references/go-no-go-rubric.md` |

### 推进铁律

1. **一关一停，绝不越过用户拍板直接写代码**：每完成一个 Gate，输出精炼的阶段结论摘要 + **Go / Pivot / Kill 建议**（对照 `references/go-no-go-rubric.md`），由用户决定过关、调整或终止后，再推进下一关。只有当用户明确要求「连续跑完 Gate X 到 Gate Y」时，才连续执行并在终点统一评审。
2. **证据优先，严禁脑补和空话**：
   - Gate 1 必须优先通过联网搜索采集真实社区讨论、差评、公开定价与流量线索，并保留可核查来源；找不到一手证据的条目必须显式标为「待实测 / 待访谈」，不得用「市场前景广阔」「用户需求强烈」搪塞。
   - Gate 2 的冷启动获客必须落到具体渠道、关键词和首批触达方式，不得写「多渠道全网推广」。
   - Gate 3 必须算到真实单价与单次成本，不能只写「成本可控」。
3. **诚实给反对意见**：如果某个环节触及红灯（例如免费替代品完全够用、收款主体走不通、单位毛利为负、版权存在硬伤），必须直接指出并给出 Pivot 建议或 Kill 建议，而不是顺着用户想法硬圆。
4. **仅按需挂载 Addons**：如果一个纯国内工具项目不涉及出海或 AI 算力，不要强行塞入无关检查单，保持立项包精悍可执行。

## Gate 4 完成后的工程交接

只有当用户确认 **Gate 4 结论为 Go（正式立项）** 时，才执行交接动作：

1. 将 `06-mvp-prd.md` 与 `07-validation-plan.md` 中的关键边界提炼写入目标项目的 `AGENTS.md`（若尚无则新建）和 `ROADMAP.md`（附上 `docs/inception/` 链接与立项决策摘要）。
2. 明确告知用户「立项阶段已闭环，随时可以进入 MVP 开发」，等待用户下达开发指令后再写业务代码。
