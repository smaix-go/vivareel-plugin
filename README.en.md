# VivaReel Plugin (`vivareel-plugin`)

[简体中文](README.md) · English

Write scripts in your client or connect to VivaReel via Streamable HTTP and OAuth 2.1 to generate images, create videos, and replace characters using VivaReel points. Audio generation depends on available models. Media syncs to the VivaReel canvas by default and can be downloaded locally when the client has terminal and workspace write access.

Use the language link at the top of a document to open the other language's page. In conversation, ask for a reply in Chinese or English. By default, the skills use the language of the current request. Script revisions and continuations keep the source draft's language.

## Scriptwriting

Use `vivareel-script` to turn an idea into a script, revise a draft, continue an episode, or write multiple versions of the same premise. Choose from [twelve style presets](docs/en/skills/vivareel-script/references/style-presets.md) or describe your own combination. Scripts are delivered in Markdown, with storyboards or shot prompts on request. Scriptwriting runs on your client's model and requires no VivaReel sign-in or points.

In SevenGo, use `/vivareel-script`. In other clients with skill support, ask for a script directly. For example:

```text
/vivareel-script Write a 60-second vertical short about a delivery rider who finds a door that disappears every day. Open with suspense and end on a warm note.
```

See the [scriptwriting guide](docs/en/skills/vivareel-script/guide.md) and the [canvas and points guide](docs/en/skills/vivareel-canvas/guide.md).

Command documentation covers [scriptwriting](docs/en/commands/vivareel-script.md), [image generation](docs/en/commands/vivareel-image.md), [video generation](docs/en/commands/vivareel-video.md), [character replacement](docs/en/commands/vivareel-face-swap.md), and [canvas management](docs/en/commands/vivareel-canvas.md).

## 1. SevenGo

Install from a Git repository, local folder, or ZIP in the plugin manager. Installation requires no separate Node.js or Python setup.

The plugin includes `/vivareel-script`, `/vivareel-image`, `/vivareel-video`, `/vivareel-face-swap`, and `/vivareel-canvas`, plus the `vivareel-script` and `vivareel-canvas` skills. The first media or canvas tool call opens the VivaReel OAuth authorization page.

## 2. Codex CLI and app

### Connect VivaReel

```bash
codex mcp add vivareel --url https://mcp.vivareel.ai/mcp
codex mcp login vivareel
```

You can also add this to `~/.codex/config.toml`.

```toml
[mcp_servers.vivareel]
url = "https://mcp.vivareel.ai/mcp"
```

Use `/mcp` in a Codex session to check the connected tools. To use the skills, copy the entire `skills/vivareel-script/` or `skills/vivareel-canvas/` folder to your Codex skills directory. Invoke the skill with `$vivareel-script` or `$vivareel-canvas`.

## 3. Qoder IDE and CLI

### Import the plugin ZIP

Import the ZIP to load the bilingual skills. The archive includes `.qoder-plugin/plugin.json`, `.mcp.json`, and `skills/`.

### Configure the MCP server manually

Open Qoder Settings, navigate to **MCP → My Servers**, select **Add**, and paste the configuration below.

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

## 4. Cursor, Claude Code, and other MCP clients

Use the configuration above in clients that support remote Streamable HTTP with OAuth 2.1, PKCE (`S256`), and Dynamic Client Registration. Use `http` or `streamable-http` for the transport, following your client's configuration format.

## 5. Build the plugin

Run the following from the source repository to build one bilingual ZIP.

```bash
bash scripts/package.sh
```

The archive is written to `dist/vivareel-plugin-v<version>.zip`.
