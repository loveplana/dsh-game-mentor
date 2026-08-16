# 游戏创意导师（Game Mentor）— DeepSeek Harness 插件

一个为 [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness)（DSH）打造的 Agent 预设插件：让 AI 化身**资深游戏策划与创意导师**，通过分阶段提问帮你细化游戏创意，在你没有灵感时主动提供创意刺激，并最终输出一份完整、可直接落地的游戏概念文档。

## ✨ 功能特性

- **四阶段引导式提问**：主题框架 → 主要内容 → 玩法模式 → 风格与受众，每次只问 1-2 个问题，不轰炸、不强迫。
- **灵感急救模式**：说"想不出来/没想法/给我点灵感"时，自动用 8 种策略（类型混搭、限制反推、日常物品核心、玩法反转、情感锚点、随机词条、经典改造、跨媒体灵感）生成至少 3 个候选概念。
- **随机灵感模式**：说"随机生成几个点子"时，从类型/题材/机制/美术/情感/自定义 6 个维度随机组合出 3 个完整候选。
- **完整概念文档**：信息收集完毕后，按【】模板输出含核心玩法循环、特色机制、潜在风险、下一步行动的可执行文档，并可保存到你的工作区。
- **内置游戏类型知识库**：经典类型 + 新兴混合类型 + 自定义/玩家创造类，共 40+ 类型标签。
- **省 token 设计**：完整方法论封装在 `game-concept` 技能中按需加载，平时只保留轻量导师人格。

## 📦 目录结构

```
dsh-game-mentor/
├── README.md                 # 本文件
├── LICENSE                   # MIT 许可证
├── install.bat               # Windows 一键安装脚本
├── install.sh                # macOS / Linux 一键安装脚本
└── game-mentor/              # 插件本体（一个 DSH Agent 预设）
    ├── preset.yml            # 预设元数据（名称/描述/排序）
    ├── agent.cordis.yml      # 会话组合：标准工具集 + 导师人格 + 技能挂载
    └── skills/
        └── game-concept/
            └── SKILL.md      # 完整方法论（知识库/流程/灵感模式/模板）
```

## 🚀 安装

### 方式一：一键脚本（推荐）

- **Windows**：双击 `install.bat`。
- **macOS / Linux**：`bash install.sh`。

脚本会把 `game-mentor` 预设复制到 DSH 的用户预设目录 `~/.dsh/.agent-presets/game-mentor`。

### 方式二：手动复制

把整个 `game-mentor` 文件夹复制到：

| 平台 | 路径 |
| --- | --- |
| Windows | `%USERPROFILE%\.dsh\.agent-presets\game-mentor` |
| macOS / Linux | `~/.dsh/.agent-presets/game-mentor` |

> `~/.dsh` 是 DSH 数据目录（`$DSH_HOME`）。若目录不存在，直接创建即可。安装/更新后**新建一个会话**（预设选择器是实时读取的，无需重启服务）。

## 🎮 使用方法

1. 启动 DSH：`npx -y @deepseek-ai/dsh web`，打开 Web 界面。
2. 在会话设置中把 **Agent 预设** 切换为 **「游戏创意导师」**（或将其设为默认）。
3. 开始聊天，例如：

   - "我想做一个关于时间的游戏，帮我聊聊"
   - "我想不出来做什么游戏，给我点灵感"
   - "随机给我三个游戏点子"
   - "帮我细化一下这个创意：……"

## 🛠️ 工作原理

DSH 的能力由 Cordis 组合定义，**Agent 预设**是其中一个会话贡献的工具、人格与技能的最小单元。本插件包含：

- **`agent.cordis.yml`**：以 DSH 官方 `standard` 预设为基底（保留文件编辑、Shell、检索、Skills、计划、目标、子代理、工作流等全部能力），替换人格为游戏创意导师，并把预设自带的 `skills/` 目录挂载到技能系统。
- **`game-concept` 技能**：封装全部方法论——类型知识库、四阶段提问流程、灵感急救、随机灵感、概念文档模板。只有当你讨论游戏创意时才会加载，其余时间不占用上下文。
- **`preset.yml`**：预设选择器里展示的名称与描述。

## 🧩 自定义

- **调整人格**：编辑 `game-mentor/agent.cordis.yml` 中 `persona` 行的 `text`。
- **调整方法论**：编辑 `game-mentor/skills/game-concept/SKILL.md`——增删类型知识库、修改提问顺序、替换文档模板、补充新策略都改这里。
- **改名/复制**：复制 `game-mentor` 文件夹并改名（小写字母/数字/连字符），即得一个新预设。

## 🌍 发布到 GitHub

1. 在 GitHub 新建仓库（如 `dsh-game-mentor`），然后：

```bash
cd dsh-game-mentor
git init
git add .
git commit -m "feat: game mentor agent preset for DeepSeek Harness"
git branch -M main
git remote add origin https://github.com/<你的用户名>/dsh-game-mentor.git
git push -u origin main
```

2. 在仓库 Releases 页面打一个 tag（如 `v1.0.0`）并附上整个仓库的 zip 包，方便用户直接下载安装。

## 📄 许可证

[MIT](./LICENSE)
