# VivaReel Plugin

[简体中文](README.zh-CN.md) · [Plugin Guide](https://vivareel.ai/dev/plugin) · [VivaReel](https://vivareel.ai/) · [Releases](https://github.com/smaix-go/vivareel-plugin/releases)

Write a short drama, generate storyboard images and video, and continue editing on your VivaReel canvas from the AI client you already use.

- **Write and revise scripts.** Start from an idea, revise a draft, or continue an episode. Choose from twelve style presets and request a Markdown script, a storyboard, or shot-by-shot prompts. The skill uses your client's model and requires no VivaReel sign-in or credits. [Style presets](docs/en/skills/vivareel-script/references/style-presets.md)
- **Generate media.** Connect your VivaReel account via OAuth 2.1 to spend platform credits on image generation, video generation, and character replacement. Audio generation depends on the models available to your account.
- **Keep working on your canvas.** Generated media syncs to the VivaReel canvas by default. Clients with terminal and workspace write access can also save files locally to `./outputs/`.

## Ask an agent to set it up

Paste this prompt into Antigravity, Claude Code, Cursor, Codex, Qoder, or any AI agent with terminal or client configuration access:

```text
Please follow https://github.com/smaix-go/vivareel-plugin to set up VivaReel in this client (remote MCP URL: https://mcp.vivareel.ai/mcp) using the method this client supports, and let me know when to complete browser OAuth authorization.
```

Once the agent configures the MCP connection (and installs the bundled skills where supported), complete the OAuth sign-in in your browser, then ask the agent to verify the connection.

## Choose your client

| Client | Installation |
| --- | --- |
| [SevenGo](#sevengo) | Install the full plugin from GitHub, a local folder, or a ZIP archive |
| [Antigravity](#antigravity) | Install the full plugin bundle (Skills + MCP) or add the remote MCP server |
| [Cursor](#cursor) | Use **Add to Cursor** or configure MCP manually |
| [Claude Code](#claude-code) | Run `claude mcp add` and sign in through `/mcp` |
| [Codex](#codex) | Connect through the desktop app or CLI and optionally install the scriptwriting and canvas skills |
| [Qoder](#qoder) | Open the MCP install link in Qoder IDE or use the CLI settings file |
| [Other MCP clients](#other-mcp-clients) | Connect using Streamable HTTP and OAuth 2.1 |

### SevenGo

1. Open **Plugins & Skills → Plugins → Install plugin** and choose **Git repository**.
2. Paste the repository URL. Select **Inspect package**, then **Install plugin**.

   ```text
   https://github.com/smaix-go/vivareel-plugin.git
   ```

3. Make sure the plugin is enabled. Type `/` in the chat composer to select a VivaReel command. The first time you use a media or canvas tool, follow the prompts to sign in and authorize VivaReel.

You can also choose **Local folder** or **ZIP archive** if you already have the source or an installation package. [Build the ZIP from source](#build-the-zip-from-source)

| Command | What it does |
| --- | --- |
| [`/vivareel-script`](docs/en/commands/vivareel-script.md) | Write, revise, or continue a script |
| [`/vivareel-image`](docs/en/commands/vivareel-image.md) | Generate an image from a description or reference image |
| [`/vivareel-video`](docs/en/commands/vivareel-video.md) | Generate video from text, keyframes, or reference media |
| [`/vivareel-face-swap`](docs/en/commands/vivareel-face-swap.md) | Replace a character using a source video and a reference face image |
| [`/vivareel-canvas`](docs/en/commands/vivareel-canvas.md) | Check your credit balance, find a canvas, or review generation history |

### Antigravity

**Option 1: Install full plugin bundle (recommended, Skills + MCP).** Clone the repository into Antigravity's global plugins directory (or run `agy plugin install` on a local checkout), then enable the plugin in Customizations / Plugin Manager and complete VivaReel OAuth sign-in.

```bash
git clone https://github.com/smaix-go/vivareel-plugin.git ~/.gemini/config/plugins/vivareel-plugin
```

**Option 2: Remote MCP only.** Merge this configuration into `~/.gemini/config/mcp_config.json`, then open **Additional Options (...) → MCP Servers** or type `/mcp` to verify the connection and authorize in your browser.

```json
{
  "mcpServers": {
    "vivareel": {
      "url": "https://mcp.vivareel.ai/mcp"
    }
  }
}
```

[Antigravity Plugins documentation](https://antigravity.google/docs/plugins) · [Antigravity MCP documentation](https://antigravity.google/docs/mcp)

### Cursor

Open the install link, confirm the VivaReel MCP server in Cursor, and follow the sign-in prompts. [Add to Cursor](https://cursor.com/install-mcp?name=vivareel&config=eyJ1cmwiOiJodHRwczovL21jcC52aXZhcmVlbC5haS9tY3AifQ%3D%3D)

To configure it manually, save this configuration to `.cursor/mcp.json` in your project or `~/.cursor/mcp.json` for your user account. If the file already contains servers, add `vivareel` to the existing `mcpServers` object. In Cursor's MCP settings, enable `vivareel` and follow the sign-in prompts. [Cursor MCP documentation](https://cursor.com/guides/coding-agent-mcp)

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

Run this command in the project where you want to use VivaReel.

```bash
claude mcp add --transport http vivareel https://mcp.vivareel.ai/mcp
```

Open Claude Code, type `/mcp`, and select `vivareel` to authorize it in your browser. [Claude Code MCP documentation](https://code.claude.com/docs/en/mcp)

### Codex

**Desktop app.** Open **Settings → MCP servers → Add server**. Name the server `vivareel`, select **Streamable HTTP**, and enter `https://mcp.vivareel.ai/mcp`. Save and restart the app, then select **Authenticate**.

**CLI.** Run these commands in your terminal and follow the browser prompts to authorize VivaReel.

```bash
codex mcp add vivareel --url https://mcp.vivareel.ai/mcp
codex mcp login vivareel
```

In a Codex conversation, type `/mcp` to see the connected VivaReel tools. [Codex MCP documentation](https://learn.chatgpt.com/docs/extend/mcp?surface=cli)

To install a skill, copy the entire [`vivareel-script`](skills/vivareel-script/) or [`vivareel-canvas`](skills/vivareel-canvas/) folder to `~/.agents/skills/` for your user account or `.agents/skills/` in your project. Then invoke it in a conversation with `$vivareel-script` or `$vivareel-canvas`. [Codex skills documentation](https://learn.chatgpt.com/docs/build-skills)

### Qoder

With Qoder IDE installed, paste this link into your browser's address bar. Open Qoder, confirm the VivaReel MCP configuration, and authorize your account. [Qoder deeplink documentation](https://docs.qoder.com/user-guide/deeplink)

```text
qoder://aicoding.aicoding-deeplink/mcp/add?name=vivareel&config=JTdCJTIydHlwZSUyMiUzQSUyMmh0dHAlMjIlMkMlMjJ1cmwlMjIlM0ElMjJodHRwcyUzQSUyRiUyRm1jcC52aXZhcmVlbC5haSUyRm1jcCUyMiU3RA%3D%3D
```

To add the connector manually, follow these steps.

1. Open **Extensions → Connectors → Add Connector** and select **Add custom MCP**. In versions with an **MCP → My Servers** page, select **Add** there.
2. Select **Streamable HTTP**, name the connector `vivareel`, and enter `https://mcp.vivareel.ai/mcp`. You can also paste the configuration below in JSON mode.
3. Save and enable the connector, then follow the prompts to authorize VivaReel.

For Qoder CLI, merge the same configuration into `~/.qoder/settings.json`. Type `/mcp` in a session to check the connection. [Qoder connector documentation](https://docs.qoder.com/qoder/connectors) · [Qoder CLI configuration reference](https://docs.qoder.com/cli/mcp-reference)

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

### Other MCP clients

Add a remote server using **Streamable HTTP** and the URL `https://mcp.vivareel.ai/mcp`. Your client needs OAuth 2.1 with PKCE (S256) and Dynamic Client Registration. Save the configuration and follow your client's authorization prompts.

## How to update

- **Cursor / Claude Code / Qoder / Codex (Remote MCP).** Remote MCP tools update automatically on the server with no reconfiguration needed. Run `/mcp` in your client to refresh newly added tools.
- **SevenGo (Full plugin).** Open **Plugins & Skills → Plugins** to pull the latest Git repository update or import the newest release ZIP.
- **Antigravity / Local plugin folder.** Pull the latest commits in your terminal (and sync `~/.agents/skills/` or `.agents/skills/` if you copied skills for Codex):

  ```bash
  git -C ~/.gemini/config/plugins/vivareel-plugin pull
  ```

## Available MCP tools

Once authorized, your AI client can invoke these 12 remote tools from `https://mcp.vivareel.ai/mcp`:

| Group | Tools |
| --- | --- |
| Account, models & estimation | `list_models`, `get_points_balance`, `estimate_points` |
| Canvas projects & direct upload | `list_canvas_projects`, `get_canvas_project`, `create_canvas_project`, `create_upload_url` |
| Media generation & task status | `generate_image`, `generate_video`, `replace_character`, `generate_audio`, `get_task` |

## Try it out

- **Write a script.** Choose `/vivareel-script` in SevenGo / Antigravity or invoke `$vivareel-script` in Codex. Ask “Write a 60-second vertical short about a delivery rider who finds a door that disappears every day. Open with suspense and end on a warm note.” [Scriptwriting guide](docs/en/skills/vivareel-script/guide.md)
- **Check your connection.** After authorizing VivaReel, ask “Use VivaReel to check my credit balance.” To generate media, try “Use VivaReel to create a storyboard image of a street on a rainy night and save it to my short drama canvas.” [Canvas and credits guide](docs/en/skills/vivareel-canvas/guide.md)

## Plugin (MCP) vs. Developer REST API

- **VivaReel Plugin (OAuth 2.1 · Platform Credits).** Built for interactive AI clients (SevenGo, Antigravity, Cursor, Claude Code, Codex, and Qoder). Authenticates via browser OAuth, spends VivaReel platform credits (scriptwriting runs on your client's LLM with 0 credits spent), and syncs media directly into your web canvas.
- **Developer REST API (API Key · USD Wallet).** Built for custom backends and automated pipelines. Authenticates with API keys and bills against a separate Developer USD wallet. [Developer REST API docs](https://vivareel.ai/dev/docs)

## Build the ZIP from source

With Bash, Python 3, and `zip` installed, run these commands. The build writes `vivareel-plugin-v<version>.zip` to `dist/`.

```bash
git clone https://github.com/smaix-go/vivareel-plugin.git
cd vivareel-plugin
bash scripts/package.sh
```

## Release notes & changelog

Release history is tracked in [`changelog.json`](changelog.json) and published on [GitHub Releases](https://github.com/smaix-go/vivareel-plugin/releases). The VivaReel website [Plugin Guide](https://vivareel.ai/dev/plugin) automatically syncs its release timeline and cover images from `changelog.json`, so update `changelog.json` whenever a new version is released.
