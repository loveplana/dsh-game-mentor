# 游戏创意导师 · Game Mentor

[![dsh.so risk](https://cdn.dsh.so/badge/dsh-game-mentor.svg)](https://www.dsh.so/artifact/dsh-game-mentor/?ref=badge)

**从一句模糊的灵感，到一个周末能做出来的游戏原型方案。**

游戏创意导师是为独立开发者和 Game Jam 团队设计的 [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) 智能体预设。告诉它你有几个人、多少时间、想做什么，它会帮你比较玩法、缩小范围，写出一份带试玩标准的游戏概念文档。

[快速安装](#快速安装) · [对话示例](#对话示例) · [常见问题](#常见问题) · [dsh.so 收录页](https://www.dsh.so/zh/artifact/dsh-game-mentor/)

## 快速安装

安装前请确认终端能运行 `dsh` 命令。按你使用的版本选择下面一种方式即可。桌面版和 Web 版的插件列表相互独立。

### 桌面版

首次安装前，先启动一次 DeepSeek Harness，再从应用菜单**完全退出**。在终端运行以下命令，完成后重新打开应用。

```sh
dsh plugin --profile desktop add github:loveplana/dsh-game-mentor
```

### Web 版

关闭正在运行的 Web 实例，再执行以下命令。

```sh
dsh plugin --profile web add github:loveplana/dsh-game-mentor
dsh web
```

> **开始使用**　新建会话，点击输入框上方的「标准模式」或当前预设名称，选择「游戏创意导师」。如果你用 Windows 桌面版且找不到 `dsh` 命令，可在「应用 → 管理 dsh 命令」中配置。

## 对话示例

> **你**　一个人，周末两天，做个手机竖屏游戏。主题是雨，不想做跑酷。给我三个点子。

同一个主题，可以有三种完全不同的玩法。以下为示例，实际回答会随模型变化。

| 方向 | 怎么玩 | 玩家要做的决定 |
| --- | --- | --- |
| ① 借雨 | 用伞接雨浇花，积水越多走得越慢 | 现在出发，还是再接一滴？ |
| ② 窗上的路 | 擦开玻璃上的雾气，把水滴引向花盆 | 雾气很快会回来，先擦哪一段？ |
| ③ 听雨铺 | 听顾客敲出的雨声节奏，再凭记忆复现 | 再听一次会消耗营业时间，现在接单吗？ |

> **你**　选第一个，美术随便。直接给我最小原型和试玩标准。

### 《借雨》的周末计划

**第一天，做出一局。** 按住屏幕接水，松手后角色自动走向花盆，浇完水返回起点。每滴水能恢复一格水分，也会让去程更慢。花盆缺水就失败，坚持 60 秒获胜。先用色块、水位条和倒计时，暂时不做商店、升级和多关卡。

**第二天，验证选择有没有意义。** 请 5 位玩家各玩两局，记录他们松手时的水量。建议的通过标准是至少 3 人会根据花盆的缺水程度调整出发时机。如果每个人都等到装满，先增加满载时的行走时间，再测一次。

## 还可以这样问

| 你现在的进度 | 直接发给导师 |
| --- | --- |
| 没有灵感 | 随机给我两个只用一个按键的游戏点子，一个紧张，一个治愈。 |
| 已有玩法 | 玩家能倒转时间，但背包里的物品不会回退。帮我设计第一关，每次只问一个问题。 |
| 方案太大 | 我们只有一个程序和一个美术，48 小时内必须交付。哪些功能先砍？ |
| 准备开工 | 整理成概念文档，列出核心循环、首局示例、风险和试玩标准，保存到 docs/game-concepts/借雨.md。 |

默认在对话里给出方案。明确要求保存时，导师才会尝试写入工作区。需要编写代码或运行命令时，可以切回「标准模式」。

## 常见问题

<details>
<summary>安装后找不到「游戏创意导师」？</summary>

先确认安装时选择的 `desktop` 或 `web` 与当前应用一致，并检查是否使用了不同的 `DSH_HOME`。重启后新建会话，在 **Agent 预设** 中查找。Web 版还可以运行 `dsh web --dump-config`，搜索 `preset-game-mentor`。

</details>

<details>
<summary>如何从本地源码安装或修改导师？</summary>

在仓库根目录运行 `npm pack`，再把上方安装命令中的 `github:loveplana/dsh-game-mentor` 替换为生成的压缩包路径，例如 `./dsh-game-mentor-0.2.0.tgz`。安装后保留该文件，DSH 会记录它的路径。

修改 [提问流程和概念文档模板](game-mentor/skills/game-concept/SKILL.md) 或 [新版预设配置](cordis.patch.yml) 后，重新打包安装。验证方法见 [测试指南](tests/README.md)。

</details>

<details>
<summary>旧版 DSH 如何安装？</summary>

仅适用于仍然扫描 `.agent-presets` 的旧版，例如 `0.1.5-rc.3`。Windows 双击 `install.bat`，macOS 或 Linux 运行 `sh install.sh`。也可以手动将 `game-mentor` 目录复制到 `~/.dsh/.agent-presets/`。设置了 `DSH_HOME` 时，用它替代 `~/.dsh`。

脚本更新会备份旧目录，路径见终端中的 `Backup`。恢复时先移出新版目录，再将备份放回原位并命名为 `game-mentor`。旧版使用 [独立的预设配置](game-mentor/agent.cordis.yml)。

</details>

<details>
<summary>如何卸载？</summary>

完全退出对应应用后，只运行与你的安装方式匹配的命令，再重新启动。

```sh
# 桌面版
dsh plugin --profile desktop remove dsh-game-mentor

# Web 版
dsh plugin --profile web remove dsh-game-mentor
```

旧版脚本用户可将 `game-mentor` 文件夹移出 `.agent-presets` 目录。

</details>

---

[反馈问题或建议](https://github.com/loveplana/dsh-game-mentor/issues) · [MIT 许可证](LICENSE)
