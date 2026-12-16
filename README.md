# 游戏创意导师 · Game Mentor

一个面向独立开发者和 Game Jam 团队的 [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) Agent 预设。说出时间、人手和一个模糊的点子，导师会帮你找出玩家值得反复做的选择，再设计一次能验证它的试玩。

[在 dsh.so 查看收录](https://dsh.so/zh/artifact/dsh-game-mentor/) · [安装](#安装) · [测试](tests/README.md) · [MIT](LICENSE)

## 从一句话开始

> 一个人，周末两天，做个手机竖屏游戏。主题是雨，不想做跑酷。给我三个点子。

下面是对话示例，实际输出随模型而变化。

| 方向 | 玩家反复做的决定 |
| --- | --- |
| 1 · 借雨 | 撑伞接雨，积水越多，移动越慢。现在去浇花，还是再等一滴？ |
| 2 · 窗上的路 | 擦掉雾气，引导水滴流向花盆。路径会重新起雾，先连通哪一段？ |
| 3 · 听雨铺 | 记住顾客敲出的雨声节奏。继续听一遍会消耗营业时间，现在接单吗？ |

> 选第一个，美术随便。直接给我最小原型和试玩标准。

**《借雨》原型示例**　按住接水，松手自动走向花盆。每滴水能恢复一格水分，也会延长行走时间。花盆缺水就结束，撑过 60 秒获胜。先用矩形、水位条和倒计时，暂时砍掉商店、升级和多关卡。

**第一次试玩**　请 5 位玩家各玩两局，记录每次松手时的水量。建议目标是至少 3 人会根据花盆剩余水分调整出发时机。如果大家都等到装满，先增加满载时的行走时间，再测一次。以上是测试计划，尚无实测数据。

## 安装

### DSH Web（已验证 0.2.2-rc.5 和 0.3.0-rc.2）

先准备好能运行的 DSH Web 和 pnpm。从包含 `package.json` 和 `cordis.patch.yml` 的仓库根目录执行：

```sh
npm pack
dsh plugin --profile web add ./dsh-game-mentor-0.2.0.tgz
dsh web
```

如果平常使用 npx，把命令开头的 `dsh` 换成 `npx -y @deepseek-ai/dsh@0.3.0-rc.2`。已有 Web 实例请先关闭再启动。新建会话，选择 Agent 预设「游戏创意导师」，粘贴上面的第一句话。

- 已拿到压缩包可跳过打包。安装时保留本地 tgz 文件，profile 会记录其路径。
- 从 GitHub 安装前，确认默认分支已包含上述两个文件，再用 `dsh plugin --profile web add github:loveplana/dsh-game-mentor` 替代打包和本地安装两步。
- 找不到预设时，运行 `dsh web --dump-config`，搜索 `preset-game-mentor`。若没有，检查安装与启动时的 profile 和 `DSH_HOME` 是否一致。
- 卸载用 `dsh plugin --profile web remove dsh-game-mentor`，然后重启 Web。

### 旧版 DSH（已验证 0.1.5-rc.3）

仅适用于扫描 `.agent-presets` 的版本。如果旧安装报 `$.prefix missing required value`，请用此版本更新预设。

Windows 双击 `install.bat`，macOS / Linux 运行 `sh install.sh`。也可手动把 `game-mentor` 目录复制到 `~/.dsh/.agent-presets/`。设置了 `DSH_HOME` 时以它替代 `~/.dsh`。这条安装路径与新版二选一。

脚本更新会将旧目录整体移到终端显示的 `Backup` 路径。需要恢复时，先把新目录移出预设目录，再把备份目录复制回原位并命名为 `game-mentor`。

## 自定义

- [提问策略和概念模板](game-mentor/skills/game-concept/SKILL.md) 两个版本共用。默认给三个候选，可以指定数量，也可以直接要求出文档。
- [新版预设](cordis.patch.yml) 提供技能加载、文件读写和上下文压缩。默认在对话里交付，明确要求保存时才写入工作区。需要编程和终端工具时可切换回标准预设。
- [旧版预设](game-mentor/agent.cordis.yml) 保留原有编程工具。修改源码后按对应方式重新安装。
