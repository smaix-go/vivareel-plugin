# VivaReel Plugin (`vivareel-plugin`)

通过标准 MCP Streamable HTTP（`https://mcp.vivareel.ai/mcp`）+ OAuth 2.1 接入 VivaReel，直接在客户端中使用站内积分生图、生视频、视频换人与生音频，成片自动下载到本地工作区并实时同步至 VivaReel 在线画布。

## 1. SevenGo

在 SevenGo 插件管理中通过 **Git 仓库地址**、**本地目录** 或 **ZIP 压缩包** 安装本目录即可，无需额外安装 Node 或 Python。

安装后首次调用工具会自动打开浏览器完成 VivaReel OAuth 2.1 授权；内置 `/vivareel-image`、`/vivareel-video`、`/vivareel-face-swap`、`/vivareel-canvas` 命令与 `vivareel-canvas` Skill。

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

连接后在 Codex 会话内可执行 `/mcp` 检查工具列表，并将 `skills/vivareel-canvas/SKILL.md` 放入 Codex Skills 目录以获得本地文件直传、分段轮询与成片落盘引导。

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

本目录已包含 `.qoder-plugin/plugin.json`、`.mcp.json` 与 `skills/vivareel-canvas/SKILL.md`，可直接作为 Qoder Plugin 导入或打包分发。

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

执行以下命令即可生成可分发压缩包（用于 GitHub Releases 或 CDN 分发）：

```bash
bash scripts/package.sh
```

输出产物位于 `dist/vivareel-plugin-v<version>.zip`。
