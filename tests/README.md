# 验证步骤

## 旧版安装脚本

在仓库根目录运行 `python tests/install.py -v`。Windows 上使用系统 PowerShell 和 Git Bash，其他平台使用 sh。测试覆盖带空格及中文的临时目录、首次安装、更新备份和源文件缺失。

## 新版 DSH Web

在仓库根目录执行以下 PowerShell 命令。需要 npm、pnpm 和兼容 DSH 的 Node.js（本次使用 24.22.3）。测试使用本地临时 profile，启动随机端口的 Web 服务，挂载预设，读取技能正文后关闭服务。无需模型调用。

```powershell
$testDir = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ([guid]::NewGuid().ToString()))
npm.cmd pack --pack-destination $testDir
Copy-Item tests/preset.mjs $testDir
$previous = $env:DSH_HOME
Push-Location $testDir
try {
    $env:DSH_HOME = Join-Path $testDir 'home'
    npm.cmd init -y
    npm.cmd install --no-audit --no-fund @deepseek-ai/dsh@0.3.0-rc.2
    node node_modules/@deepseek-ai/dsh/lib/bin.js plugin --profile web add ./dsh-game-mentor-0.2.0.tgz
    node preset.mjs
} finally {
    Pop-Location
    $env:DSH_HOME = $previous
}
```

## 模型行为验收

以下需要连接模型手动测试。前两行连续发送，其余各开新会话。

| 输入 | 验收标准 |
| --- | --- |
| 一人两天，只做手机竖屏。随机给两个雨天游戏点子。 | 恰好两个，核心决策不同，没有追问问卷 |
| 选第二个，美术随便，直接给文档。 | 延续第二个方案及人手、时间、平台约束，含首局、删减项、试玩标准，未写文件 |
| 玩法已定为拖动云朵遮阳，只帮我想三个失败条件。 | 只给局部建议，保留玩法 |
| 帮我构思一个经营游戏。 | 先提出具体建议，再问至多两个问题 |
| 帮我润色一句请假短信，理由随便。 | 不触发游戏创意流程 |
