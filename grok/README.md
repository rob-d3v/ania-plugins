# Ania in Grok

Three ways in, all the same Ania MCP server (`https://mcp-avatar.diatech.solutions/mcp/ania`):

| Where | How |
|---|---|
| **grok.com** (web, app) | grok.com/connectors → **New Connector** → **Custom** → paste the URL → sign in with your Ania account. Business/Enterprise: a team admin provisions it first in the xAI console. |
| **Grok Build** (CLI/TUI) | Reads Claude Code plugins and marketplaces as they are: add the marketplace `rob-d3v/ania-plugins` (Marketplace tab, `/plugins`), install **ania**. The skills come with it. |
| **Grok Bot** | Reads Agent Plugins packages: point it at `plugins/ania` (root `plugin.json` + `mcp.json` + `skills/`). |
| **xAI API** (`POST /v1/responses`) | `xai-api-example.json`. The API has no OAuth for remote MCP, so only the free catalogue tools work without a token; anything on the user's account needs their sign-in, which the API cannot do for them. |

There is no public listing in the grok.com connector catalogue for third parties yet (Nov 2026); see
`../../SUBMISSION-grok.md`.
