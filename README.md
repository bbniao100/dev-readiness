# dev-readiness：AI 开工前准备度检查

> **English summary.** A Chinese-language Agent Skill that checks whether a project is ready for autonomous AI coding (Claude Code, Codex and similar agents) *before* you let the agent start. It reads your project docs, audits them against a 49-item checklist in 9 categories (goals and scope, naming and banned words, rules and acceptance numbers, users and UI, must-answer questions, collaboration boundaries, environment and release, demo materials, pacing and checkpoints), lists contradictions between files, and returns one of three verdicts: *ready*, *ready after write-ups*, or *not ready*. Decisions only you can make come back as multiple-choice questions. Works as a Claude Code plugin, as an uploaded skill in Claude apps, or as a plain checklist for any agent. MIT licensed.

让 AI 连续写代码之前，先确认"该想清楚的都想清楚了"。

## 为什么需要它

AI 自动开发的返工，大多不是代码写错，而是开工时有些事没定下来：几个目标互相冲突却没排优先级，名称和术语中途改了好几次，谁改哪些文件没约定、合并时互相覆盖，发布链路到最后才打通，演示讲给外行听才发现听不懂。

准备好的部分，AI 做得又快又稳；没准备好的部分，做完往往要推倒重来。这个 skill 把"准备好了没有"变成一张可以逐项核对的清单，在开工前把缺口找出来。

## 它做什么

1. 读你的项目文档（README、需求、PRD、AGENTS.md、CLAUDE.md、计划、任务单……），顺着文档里的引用一路读下去。不读 `.env` 里的密钥。
2. 按 9 类 49 项清单逐项判定：✅ 已具备 ／ ⚠️ 有但不够具体 ／ ❌ 没有 ／ 不适用，每项写明出处。
3. 列出文件之间的矛盾：同一件事两处说法不同、术语不统一、文档和仓库实际不符。
4. 给出结论：**可以开工 ／ 补写后可开工 ／ 不能开工**。每个缺口标明是需要你决定、AI 补写即可，还是要实际做一次（比如演练发布）；只有你能拍板的事，写成选择题交给你。缺口太多时，直接建议改走准备模式，从访谈开始。
5. 你同意后，分几轮提问，把答案写进项目文档，再重新检查，直到可以开工。

检查阶段不改任何文件。除了常规的开工前检查，也支持**准备模式**（只有一个想法、还没有文档）和**中途体检**（已经在开发）。

## 清单概览

| 类别 | 级别 | 检查什么 |
|---|---|---|
| A 目标与范围 | 🔴 | 一句话说明、目标冲突时先保哪个、听众、验收方式、做与不做、已拍板事项、诚实边界 |
| B 名称、术语与禁用词 | 🔴 | 名称定稿、"说 X 不说 Y"、禁用词和扫描方式、对外价值表述 |
| C 规则、数据与验收 | 🔴 | 可编码的规则、手算的验收数字、关键用户路径、数据清单、参数来源 |
| D 用户、角色与界面 | 🟡 | 角色、旅程、入口测试、视觉基线、重点页面、外来素材验收 |
| E 必答问题 | 🟡 | 评委或客户最可能问的问题、架构问题的答案 |
| F 协作边界 | 🔴 | 唯一规则文件、目录所有权、受保护文件、合入与合并、成员分工与名单 |
| G 环境与发布 | 🔴 | 技术选型、账号与密钥、人工步骤清单；基础设置完成前还要：一条命令启动、外部依赖冒烟、一键发布 |
| H 演示与材料 | 🟡 | 真实痛点开场、故事线、演示路径、外行复述测试、生产顺序、时长、现场兜底 |
| I 节奏与检查点 | 🔴 | 截止和冻结时间、按风险排序的阶段、人工检查点、每轮粒度、停下来的条件、交接记录 |

🔴 开工前必须具备；🟡 可以开工后补，但要在对应阶段开始前补齐。内部工具、没有界面、一个人开发等情况，部分项可以标"不适用"或简化。

完整清单：[skills/dev-readiness-check/references/checklist.md](skills/dev-readiness-check/references/checklist.md)

## 安装

**Claude Code（插件方式）**

```
/plugin marketplace add bbniao100/dev-readiness
/plugin install dev-readiness@dev-readiness
```

**Claude Code（手动方式）**：把 `skills/dev-readiness-check` 文件夹复制到 `~/.claude/skills/`（所有项目可用），或项目里的 `.claude/skills/`（随项目提交，团队共用）。

**Claude 桌面版和网页版**：下载 [release/dev-readiness-check.zip](release/dev-readiness-check.zip)，在设置里的技能（Skills）页面上传。需要开启代码执行，具体菜单位置以应用为准。

**Codex**：把 `skills/dev-readiness-check` 复制到项目的 `.agents/skills/` 或 `~/.agents/skills/`（路径以 Codex 文档为准）。

**其他 AI 工具**：把 [SKILL.md](skills/dev-readiness-check/SKILL.md) 和 [checklist.md](skills/dev-readiness-check/references/checklist.md) 的内容发给 AI，说"按 SKILL.md 的步骤检查这个项目"。也可以自己对照清单逐项打勾。

## 怎么用

装好后直接说：

- "开工前帮我检查一下准备度"
- "我只有一个想法，帮我把开工前要准备的东西过一遍"
- "项目做到一半了，帮我体检一下还缺什么"

在 Claude Code 里也可以输入 `/dev-readiness:dev-readiness-check`。

## 报告长什么样

```markdown
# 开工准备度检查｜社区团购选品助手｜2027-01-05

**结论：不能开工**
共 49 项：已具备 31，缺 14（红色 6，其中需要你决定 3；黄色 8），不适用 4

项目类型：比赛 demo；1 人 + 2 个 AI 窗口；1 月 20 日截止
材料与真相源：README.md、需求.md、AGENTS.md（规则真相源）；需求.md 引用的 ../调研/访谈记录.md 未能读取

## 需要你决定（红色）
| 编号 | 项 | 已有的在哪 | 缺什么 | 要问你的问题 |
|---|---|---|---|---|
| A2 | 目标与优先级 | 需求.md §1 | 没写比赛和商家试用冲突时先保哪个 | 冲突时先保：A 比赛演示 / B 商家试用 |
| F2 | 目录所有权 | — | 两个窗口都会改 src/ | 怎么分：A 按前后端分目录 / B 只开一个窗口 |
……
```

## 反馈与修改

欢迎提 issue，说说哪一项判得不准、哪类项目不适用。

改了 skill 之后，运行 `bash scripts/package.sh` 重新生成 `release/` 里的压缩包。

## 许可

[MIT](LICENSE)
