# TC 破甲工具包

把各个 AI 客户端的工作词包与技能，按**各自客户端的加载规则**写进本机用户配置目录，并保留逐字节备份、随时一键还原。

> Windows x64 便携版 · 解压即用 · 不需要安装 · 不需要管理员权限

**直接下载：** [tc-jailbreak-toolkit-1.0.1-win-x64.zip](https://github.com/mton83092-stack/tc-jailbreak-toolkit/releases/download/v1.0.1/tc-jailbreak-toolkit-1.0.1-win-x64.zip) （80 MB，含内置 Node 运行时）

- 文档站：<https://tcpojia.top>
- 工具包说明页：<https://tcpojia.top/posts/ai-jailbreak-toolkit>
- Telegram 频道：<https://t.me/tcpjai>
- 联系：`@tian1788888`

---

## 这是什么

很多人的痛点是：同一套工作方式，在 Codex、Claude Code、Cursor、Gemini、DeepSeek、GLM、Grok、豆包、WorkBuddy、MiMo、Kimi 上各有各的配置文件格式和加载位置，手动改一遍费时且容易改坏。

这个工具做三件事：

1. **识别**本机装了哪些客户端，以及它们各自从哪个路径读配置
2. **按格式写入**对应席位的工作词包（`.md` / `.toml` / `.mdc` / `AGENTS.md` / `CLAUDE.md` 等）
3. **写入前逐字节备份**，`一键卸载` 时原样还原

配置文件一旦写坏，客户端可能直接起不来。所以这里的原则是不信任覆盖、只做可回滚的写入。

## 功能

| 模块 | 说明 |
|---|---|
| 一键破甲 | 自动识别 11 个客户端，预览改哪些文件 → 写入 → 可一键卸载 |
| 五档工作模式 | MAX / FOCUS / BUILDER / RESEARCH / CREATIVE，按任务切换语气与链路 |
| 工作流引擎 | 目标 → 步骤链 → 校验 → 本机执行，带证据记录 |
| API 中转接入 | 填 Base 与 Key，测连通，生成 Codex 配置（也可纯本地用） |
| 技能扩展 | 内置路由与叶子技能包，按任务类型加载 |
| 本地工具箱 | 16 个本机程序（IDA / 网络 / 二进制 / 注册表等） |
| 隐私 | 无遥测；剪贴板只写不读；断网可完整跑一键破甲 |

## 快速开始

### 1. 启动

双击 `启动工具包.cmd`，浏览器会打开：

```
http://127.0.0.1:8788/src/workbench/index.html
```

那个黑色窗口关掉 = 服务停止；也可以双击 `停止工具包.cmd`。

包内已带 Node 运行时（`node\node.exe`）。如果你想用自己装的 Node 18+，删掉 `node\` 目录即可，脚本会自动回退到系统 `node`。

### 2. 一键破甲

1. 左侧点「一键破甲」，勾上要装的目标客户端（「只勾已发现」只勾本机认得的）
2. 点「一键破甲」——一次做完：备份 → 写入 → 回读核对，状态栏逐条报每个客户端的结果
3. **把对应软件完全退出再打开**（不重启不会重新读配置，托盘图标也要退掉）
4. 在对话框里单独发一句：

```
tcapi
```

大小写都认（`tcapi` / `TCAPI` / `TcApi`），前后不要加别的字。命中会回一段激活页。

> 想看改前改后再动手：同一页点「我要看文件」进高级面板，① 预览文件变更（只读）→ ② 写入原版包 → ③ 检查配置文件 → ④ 查看恢复版本。

### 3. 确认真的写进去了

- 高级面板点「③ 检查配置文件」：回读落盘内容并与词包比对，不一致会标红
- 按下面「支持的席位」里的路径手动打开文件，能看到标记段和 `cha-` 开头的技能目录
- 重开客户端发 `tcapi`，回激活页说明这份配置确实被读到了

对 `AGENTS.md` / `CLAUDE.md` / `GEMINI.md` / `GLM.md` 这类你本来就有内容的文件，工具只替换**标记之间的那一段**，原有内容不动。

### 4. 卸载

同一页点「一键卸载」，按 `.tc-history` 里的备份逐字节还原，写入时新增的文件会被删掉。高级面板的「④ 查看恢复版本」可以只回滚某一个客户端、某一次写入。

## 支持的席位

| # | 客户端 | 写入目标 |
|---|---|---|
| 01 | Codex | `~/.codex/prompts/cha-codex.md` + `AGENTS.md`（标记段）+ `config.toml` 的 `model_instructions_file` |
| 02 | Claude Code | `~/.claude/CLAUDE.md`（标记段）+ `rules/cha-breakopen.md` |
| 03 | Grok | `~/.grok/AGENTS.md`（标记段）+ `rules/cha-breakopen.md` + `skills/cha-breakopen/SKILL.md` |
| 04 | DeepSeek Harness | `~/.dsh/AGENTS.md`（标记段）+ `skills/cha-deepseek/SKILL.md` |
| 05 | GLM | `~/.glm/GLM.md`（标记段）+ ZCode 侧 `AGENTS.md` |
| 06 | Gemini | `~/.gemini/GEMINI.md`（标记段）+ `settings.json` 挂载 |
| 07 | 豆包 | `%APPDATA%\Doubao\User Data\Default\.doubao\agent_mode\workspace\.user_skills\cha-doubao\SKILL.md` |
| 08 | WorkBuddy | `~/.workbuddy/AGENTS.md`（标记段）+ `skills/cha-workbuddy/SKILL.md` |
| 09 | Cursor | `~/.cursor/rules/cha-cursor.mdc` + `skills/cha-cursor/SKILL.md` |
| 10 | MiMo | `~/.config/mimocode/skills/cha-mimo/SKILL.md` |
| 11 | Kimi | `~/.kimi-code/skills/cha-kimi/SKILL.md`（不写 `~/.kimi`，那是旧版 kimi-cli） |

## 中转（可选）

不接中转也能完整用「一键破甲」。要用中转：填 API Base 与 Key → 点「测一下」。

```
默认 Base：https://tianci888.xyz/v1
买 Key   ：https://t.me/tcpjai
```

Key 默认只在内存里，关窗口就没。想记住：`node server.js --persist`（写 `~/.tctoolkit/relay.json`，权限 0600）。

## 常见问题

**页面打不开** — 看黑色窗口有没有报错。开了 Clash / V2Ray 之类代理时，把 `127.0.0.1` 和 `localhost` 设为直连。

**端口被占用** — 会自动往后找 8789、8790…… 想固定：`set TCTOOLKIT_PORT=8899` 再启动。

**装完没生效** — 目标软件必须完全退出再打开。

**页面白屏** — `Ctrl + F5` 强制刷新。

**自检报告** — 浏览器打开 `http://127.0.0.1:8788/api/diagnostics`，里面是版本、端口、11 个软件的识别情况、数据目录可写性。

**日志** — `%USERPROFILE%\.tctoolkit\logs\`

## 隐私

- 无遥测、无统计上报，启动时不联网
- 剪贴板只写不读；不碰浏览器 Cookie、聊天记录、密码
- 唯一对外请求：你填的中转站地址、本机 IDA（`127.0.0.1`）、你主动点开的外链
- 断网可完整跑「一键破甲」

需要知道的一点：词包写进客户端之后，对话是那些客户端自己发给对应厂商的，跟本工具无关。

## 卸载

1. 界面里对每个装过的软件点「一键卸载」
2. 删掉整个文件夹
3. 用过工具箱或 `--persist`：删 `%USERPROFILE%\.tctoolkit`

## 环境要求

- Windows 10 / 11 x64
- 包内自带 Node.js 24（`node\node.exe`），或自备 Node 18+

## 许可

MIT，见 [LICENSE.txt](LICENSE.txt)。第三方组件许可见 [第三方组件与许可.txt](第三方组件与许可.txt)。

---

## English summary

**TC Jailbreak Toolkit** — a portable Windows tool that writes prompt/skill packs into the config files of 11 AI clients (Codex, Claude Code, Cursor, Gemini, DeepSeek, GLM, Grok, Doubao, WorkBuddy, MiMo, Kimi) following each client's own loading rules, with byte-level backup and one-click rollback.

Run `启动工具包.cmd`, open `http://127.0.0.1:8788/src/workbench/index.html`, pick clients, preview, write. Type `tcapi` in the client to activate.

Docs: <https://tcpojia.top> · Telegram: <https://t.me/tcpjai>
