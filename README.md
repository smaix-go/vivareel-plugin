# VivaReel Plugin (`vivareel-plugin`)

简体中文 · [English](README.en.md)

在客户端中创作多风格剧本，或通过标准 MCP Streamable HTTP（`https://mcp.vivareel.ai/mcp`）+ OAuth 2.1 接入 VivaReel，使用站内积分生图、生视频和视频换人。音频生成取决于 `list_models(kind="audio")` 返回的可用模型。成片默认同步至 VivaReel 在线画布，客户端具备终端和工作区写入权限时也可下载到本地。

文档顶部的「English」会打开对应的英文页面。在会话中说「用中文」或「用英文」即可指定技能的回复语言。未指定时，通常沿用当前请求的语言。改写或续写剧本时，正文沿用原稿语言。

## 剧本创作

`vivareel-script` 支持从一句创意写剧本、改写原稿、续写和同题多版本。可选[十二种风格预设](skills/vivareel-script/references/style-presets.md)，也可以自然描述混搭风格。正稿以 Markdown 交付，分镜和逐镜提示词按需生成。剧本写作使用客户端模型，无需登录 VivaReel 或消耗 VivaReel 积分。

在 SevenGo 使用 `/vivareel-script`，在支持技能的客户端也可直接提出剧本需求。例如：

```text
/vivareel-script 写一条 60 秒竖屏短剧。外卖员送到一扇每天都会消失的门，悬疑开场，温情收尾。
```

技能说明见[剧本创作](skills/vivareel-script/SKILL.md)与[画布与积分](skills/vivareel-canvas/SKILL.md)。

命令文档包括[写剧本](commands/vivareel-script.md)、[生图](commands/vivareel-image.md)、[生视频](commands/vivareel-video.md)、[视频换人](commands/vivareel-face-swap.md)与[画布管理](commands/vivareel-canvas.md)。

## 1. SevenGo

在 SevenGo 插件管理中通过 **Git 仓库地址**、**本地目录** 或 **ZIP 压缩包** 安装插件，无需额外安装 Node 或 Python。

插件内置 `/vivareel-script`、`/vivareel-image`、`/vivareel-video`、`/vivareel-face-swap`、`/vivareel-canvas`，以及 `vivareel-script` 和 `vivareel-canvas` 技能。首次调用媒体或画布工具时，浏览器会打开 VivaReel OAuth 2.1 授权页。

## 2. Codex (CLI / App)

### 命令行一键接入

```bash
codex mcp add vivareel --url https://mcp.vivareel.ai/mcp
codex mcp login vivareel
```

### 或手动写入 `~/.codex/config.toml`

```toml
[mcp_servers.vivareel]
url = "https://mcp.vivareel.ai/mcp"
```

连接后在 Codex 会话内可执行 `/mcp` 检查媒体与画布工具。将 `skills/vivareel-script/` 或 `skills/vivareel-canvas/` 整个目录复制到 Codex 的技能目录，即可在会话中调用 `$vivareel-script` 或 `$vivareel-canvas`。

## 3. Qoder (IDE / CLI)

### 方式一：Settings 手动添加

1. 打开 Qoder 设置（macOS: `⌘ ⇧ ,`，Windows/Linux: `Ctrl + Shift + ,`）
2. 进入左侧 **MCP** → **My Servers** → 点击 **+ Add**
3. 粘贴以下配置：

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

### 方式二：插件包导入

本目录已包含 `.qoder-plugin/plugin.json`、`.mcp.json` 与两项技能所在的 `skills/` 目录，可直接作为 Qoder Plugin 导入或打包分发。

## 4. Cursor / Claude Code / 其他标准 MCP 客户端

所有支持远程 Streamable HTTP 与 OAuth 2.1（PKCE + DCR）的 MCP 客户端均可直接使用：

- **Server URL**: `https://mcp.vivareel.ai/mcp`
- **Transport**: `http` / `streamable-http`
- **Auth**: OAuth 2.1 (PKCE `S256` + Dynamic Client Registration)

标准 `.mcp.json` 示例：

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

## 5. 打包与发布

执行以下命令生成同一个中英双语安装包。

```bash
bash scripts/package.sh
```

输出产物位于 `dist/vivareel-plugin-v<version>.zip`。
