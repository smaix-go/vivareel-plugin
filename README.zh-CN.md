# VivaReel 插件

[English](README.md) · [VivaReel 官网](https://vivareel.ai/zh)

在你常用的 AI 客户端里，从一个灵感写出短剧剧本，生成分镜图或视频，再把素材同步到 VivaReel 画布继续创作。

- **写剧本**。从一句创意起稿，或改写、续写已有剧本。支持[十二种风格预设](skills/vivareel-script/references/style-presets.md)，按需交付 Markdown 正稿、分镜和逐镜提示词。剧本技能使用客户端的模型，无需登录 VivaReel，且不消耗 VivaReel 积分。
- **生成素材**。登录并连接 VivaReel 后，可使用站内积分生图、生视频和视频换人。音频功能取决于当前账号可用的模型。
- **接着在画布创作**。生成结果默认同步至 VivaReel 画布。客户端具备终端和工作区写入权限时，也可以保存到本地。

## 让 Agent 帮你安装

把下面这句话发给能使用本机终端的 Codex。

```text
请按 https://github.com/smaix-go/vivareel-plugin 的说明，在我本机的 Codex 添加 vivareel MCP 并安装 vivareel-script 和 vivareel-canvas 两个用户技能，需要浏览器授权时提醒我。
```

Codex 有本地配置的写入权限时，可以完成接入和技能安装。你在浏览器里完成 OAuth 授权后，可以让 Codex 验证连接。

如果你使用其他能修改本地客户端配置的 Agent，可以用下面这句话接入 MCP。

```text
请按 https://github.com/smaix-go/vivareel-plugin 的说明，在当前客户端添加 VivaReel MCP，需要浏览器授权时提醒我。
```

## 选择你的客户端

| 客户端 | 安装方式 |
| --- | --- |
| [SevenGo](#sevengo) | 从 GitHub 安装完整插件，也可导入本地目录或 ZIP |
| [Codex](#codex) | 在桌面端或 CLI 添加 MCP，按需安装剧本和画布技能 |
| [Qoder](#qoder) | 通过安装链接在 Qoder IDE 添加 MCP，CLI 可使用配置文件 |
| [Cursor](#cursor) | 通过 **Add to Cursor** 添加 MCP，也可手动配置 |
| [Claude Code](#claude-code) | 运行 `claude mcp add`，再通过 `/mcp` 登录 |
| [其他 MCP 客户端](#其他-mcp-客户端) | 使用 Streamable HTTP 和 OAuth 连接 |

### SevenGo

1. 打开 **插件与技能 → 插件 → 安装插件**，选择 **Git 仓库**。
2. 粘贴仓库地址，点击 **解析预览 → 确认安装**。

   ```text
   https://github.com/smaix-go/vivareel-plugin.git
   ```

3. 确认插件已启用，在对话框输入 `/`，选择 VivaReel 命令。首次使用媒体或画布工具时，按提示登录 VivaReel 并授权。

已有源码或安装包时，也可以选择 **本地目录** 或 **ZIP 压缩包**。[从源码打包 ZIP](#从源码打包-zip)

| 命令 | 用途 |
| --- | --- |
| [`/vivareel-script`](commands/vivareel-script.md) | 写剧本、改写或续写 |
| [`/vivareel-image`](commands/vivareel-image.md) | 从描述或参考图生成图片 |
| [`/vivareel-video`](commands/vivareel-video.md) | 从文字、首尾帧或参考素材生成视频 |
| [`/vivareel-face-swap`](commands/vivareel-face-swap.md) | 用一段源视频和一张参考人脸图替换人物 |
| [`/vivareel-canvas`](commands/vivareel-canvas.md) | 查积分、找画布或查看生成历史 |

### Codex

**桌面端**。打开 **Settings → MCP servers → Add server**，名称填 `vivareel`，类型选 **Streamable HTTP**，地址填 `https://mcp.vivareel.ai/mcp`。保存并重启，随后选择 **Authenticate**。

**CLI**。在终端运行以下命令，按浏览器提示完成授权。

```bash
codex mcp add vivareel --url https://mcp.vivareel.ai/mcp
codex mcp login vivareel
```

连接后，在 Codex 对话中输入 `/mcp` 查看 VivaReel 工具。[Codex MCP 文档](https://learn.chatgpt.com/docs/extend/mcp?surface=cli)

要使用剧本或画布技能，把仓库中的 [`vivareel-script`](skills/vivareel-script/) 或 [`vivareel-canvas`](skills/vivareel-canvas/) 整个目录复制到用户的 `~/.agents/skills/`，或目标项目的 `.agents/skills/`。在对话中用 `$vivareel-script` 或 `$vivareel-canvas` 调用。[Codex 技能文档](https://learn.chatgpt.com/docs/build-skills)

### Qoder

已安装 Qoder IDE 时，将下面的链接粘贴到浏览器地址栏。打开 Qoder，确认 VivaReel MCP 配置并完成账号授权。[Qoder 安装链接文档](https://docs.qoder.com/user-guide/deeplink)

```text
qoder://aicoding.aicoding-deeplink/mcp/add?name=vivareel&config=JTdCJTIydHlwZSUyMiUzQSUyMmh0dHAlMjIlMkMlMjJ1cmwlMjIlM0ElMjJodHRwcyUzQSUyRiUyRm1jcC52aXZhcmVlbC5haSUyRm1jcCUyMiU3RA%3D%3D
```

如果需要手动配置，可以按下面的步骤操作。

1. 打开 **Extensions → Connectors → Add Connector**，选择 **Add custom MCP**。在使用 **MCP → My Servers** 的版本中，从该页面点击 **Add**。
2. 选择 **Streamable HTTP**，名称填 `vivareel`，地址填 `https://mcp.vivareel.ai/mcp`。也可以在 JSON 模式粘贴下面的配置。
3. 保存并启用连接器，按提示完成 VivaReel 授权。

Qoder CLI 可将同一配置合并到 `~/.qoder/settings.json`，然后在会话中输入 `/mcp` 查看连接状态。[Qoder 连接器文档](https://docs.qoder.com/qoder/connectors) · [Qoder CLI 配置参考](https://docs.qoder.com/cli/mcp-reference)

```json
{
  "mcpServers": {
    "vivareel": {
      "type": "http",
      "url": "https://mcp.vivareel.ai/mcp"
    }
  }
}
```

### Cursor

打开安装链接，在 Cursor 中确认添加 VivaReel MCP，再按提示登录授权。[Add to Cursor](https://cursor.com/install-mcp?name=vivareel&config=eyJ1cmwiOiJodHRwczovL21jcC52aXZhcmVlbC5haS9tY3AifQ%3D%3D)

也可以把下面的配置保存到项目的 `.cursor/mcp.json`，或用户级的 `~/.cursor/mcp.json`。文件中已有其他服务时，把 `vivareel` 加入现有的 `mcpServers`。保存后在 Cursor 的 MCP 设置中启用 `vivareel`，并按提示登录授权。[Cursor MCP 文档](https://cursor.com/guides/coding-agent-mcp)

```json
{
  "mcpServers": {
    "vivareel": {
      "url": "https://mcp.vivareel.ai/mcp"
    }
  }
}
```

### Claude Code

在要使用 VivaReel 的项目目录运行以下命令。

```bash
claude mcp add --transport http vivareel https://mcp.vivareel.ai/mcp
```

打开 Claude Code，在会话中输入 `/mcp`，选择 `vivareel` 并完成浏览器授权。[Claude Code MCP 文档](https://code.claude.com/docs/en/mcp)

### 其他 MCP 客户端

添加远程 MCP 服务，传输方式选择 **Streamable HTTP**，服务器地址填 `https://mcp.vivareel.ai/mcp`。客户端需支持 OAuth 2.1、PKCE（S256）和动态客户端注册。保存后按客户端提示授权。

## 第一次使用

- **试写剧本**。在 SevenGo 选 `/vivareel-script`，或在 Codex 调用 `$vivareel-script`，输入「写一条 60 秒竖屏短剧。外卖员送到一扇每天都会消失的门，悬疑开场，温情收尾」。[剧本技能说明](skills/vivareel-script/SKILL.md)
- **验证 MCP 连接**。授权后，在对话中输入「用 VivaReel 查看我的积分余额」。接着可以输入「用 VivaReel 生成一张雨夜街景分镜图，保存到我的短剧画布」。[画布与积分说明](skills/vivareel-canvas/SKILL.md)

## 从源码打包 ZIP

准备好 Bash、Python 3 和 `zip`，然后在终端运行以下命令。打包完成后，在 `dist/` 下找到 `vivareel-plugin-v<version>.zip`。

```bash
git clone https://github.com/smaix-go/vivareel-plugin.git
cd vivareel-plugin
bash scripts/package.sh
```
