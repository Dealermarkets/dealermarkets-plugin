# DealerMarkets plugin (source)

The DealerMarkets plugin for Claude and ChatGPT. What it does and how to use it: [dealermarkets/README.md](dealermarkets/README.md).

## Layout

| Path | What it is |
| --- | --- |
| `dealermarkets/` | The Claude plugin, submitted to Claude's directory with this folder as its plugin path. Only plugin files go here: the directory blocks scripts and extra settings files |
| `dealermarkets/.claude-plugin/plugin.json` | Claude plugin manifest. `name` is permanent once listed |
| `dealermarkets/.claude-plugin/icon.png` | The plugin icon, also used as the ChatGPT icon |
| `dealermarkets/.mcp.json` | The connector, for Claude |
| `dealermarkets/skills/` | The two skills, shared by Claude and ChatGPT |
| `chatgpt/plugin.json`, `chatgpt/mcp.json` | ChatGPT (Agent Plugins) manifest and connector |
| `scripts/package-chatgpt.sh` | Builds the ChatGPT upload ZIP into `dist/` from `chatgpt/` and the skills, licence and icon in `dealermarkets/` |

- Check the Claude plugin: `claude plugin validate ./dealermarkets --profile directory`
- Build the ChatGPT package: `scripts/package-chatgpt.sh`, then upload `dist/dealermarkets-<version>.zip` in OpenAI's Plugins dashboard
- Releases: raise `version` in both manifests. Claude's directory picks up a push to the tracked branch; ChatGPT needs the new ZIP uploaded. New or changed tools ship with a connector deploy and need no plugin release
- This repo is the source of truth for the skills. Edit them here, not in the MCP server's repo

## Licence

Proprietary. Copyright DealerMarkets, LLC, all rights reserved; see [dealermarkets/LICENSE](dealermarkets/LICENSE).
