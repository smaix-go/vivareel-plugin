# VivaReel Plugin

[简体中文](README.zh-CN.md) · [VivaReel](https://vivareel.ai/)

Write a short drama, generate storyboard images and video, and continue editing on your VivaReel canvas from the AI client you already use.

- **Write and revise scripts.** Start from an idea, revise a draft, or continue an episode. Choose from twelve style presets and request a Markdown script, a storyboard, or shot-by-shot prompts. The skill uses your client's model and requires no VivaReel sign-in or credits. [Style presets](docs/en/skills/vivareel-script/references/style-presets.md)
- **Generate media.** Connect your VivaReel account to use credits for image generation, video generation, and character replacement. Audio generation depends on the models available to your account.
- **Keep working on your canvas.** Generated media syncs to the VivaReel canvas by default. Clients with terminal and workspace write access can also save files locally.

## Ask an agent to set it up

Paste this prompt into a local Codex session with terminal access.

```text
Set up VivaReel in my local Codex using https://github.com/smaix-go/vivareel-plugin, including the vivareel MCP server and the vivareel-script and vivareel-canvas user skills, and let me know when to authorize VivaReel in the browser.
```

Codex can add the server and install the skills if it can write to your local configuration. Complete the OAuth sign-in in your browser, then ask Codex to verify the connection.

For another local coding agent that can edit its client's settings, use this prompt to add the MCP connection.

```text
Set up the VivaReel MCP server in this client using https://github.com/smaix-go/vivareel-plugin and let me know when to authorize VivaReel in the browser.
```

## Choose your client

| Client | Installation |
| --- | --- |
| [SevenGo](#sevengo) | Install the full plugin from GitHub, a local folder, or a ZIP archive |
| [Codex](#codex) | Connect through the desktop app or CLI and optionally install the scriptwriting and canvas skills |
| [Qoder](#qoder) | Open the MCP install link in Qoder IDE or use the CLI settings file |
| [Cursor](#cursor) | Use **Add to Cursor** or configure MCP manually |
| [Claude Code](#claude-code) | Run `claude mcp add` and sign in through `/mcp` |
| [Other MCP clients](#other-mcp-clients) | Connect using Streamable HTTP and OAuth |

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

### Other MCP clients

Add a remote server using **Streamable HTTP** and the URL `https://mcp.vivareel.ai/mcp`. Your client needs OAuth 2.1 with PKCE (S256) and Dynamic Client Registration. Save the configuration and follow your client's authorization prompts.

## Try it out

- **Write a script.** Choose `/vivareel-script` in SevenGo or invoke `$vivareel-script` in Codex. Ask “Write a 60-second vertical short about a delivery rider who finds a door that disappears every day. Open with suspense and end on a warm note.” [Scriptwriting guide](docs/en/skills/vivareel-script/guide.md)
- **Check your connection.** After authorizing VivaReel, ask “Use VivaReel to check my credit balance.” To generate media, try “Use VivaReel to create a storyboard image of a street on a rainy night and save it to my short drama canvas.” [Canvas and credits guide](docs/en/skills/vivareel-canvas/guide.md)

## Build the ZIP from source

With Bash, Python 3, and `zip` installed, run these commands. The build writes `vivareel-plugin-v<version>.zip` to `dist/`.

```bash
git clone https://github.com/smaix-go/vivareel-plugin.git
cd vivareel-plugin
bash scripts/package.sh
```
