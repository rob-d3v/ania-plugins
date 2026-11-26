# Ania

Ania gives your AI assistant a small studio for talking characters, on your own Ania account:

- **Talking avatars** — from your photo (with your consent), a company mascot or a channel character.
- **Your own voice** — read short sentences on your phone or computer; Ania trains a voice that sounds like you.
- **Narrated videos (Ania Studio)** — your assistant writes the script with you; Ania renders it with your avatar
  as presenter and your voice (or a catalogue voice) as narrator, with captions, 16:9 or 9:16, 1080p.
- **Ania Player** — the free desktop app (Windows, Linux) that puts the avatar on your screen, lip-syncing to
  your assistant's voice; its virtual camera works in OBS, Discord, Zoom and Meet.
- **Wake words** and a **marketplace** of ready-made avatars, many of them free.

It is one remote MCP server, `https://mcp-avatar.diatech.solutions/mcp/ania` (Streamable HTTP, OAuth 2.1).
The first time a tool needs your account, your assistant opens the Ania sign-in page, where you also choose a
monthly spending cap for that connection.

## Install

| Host | How |
|---|---|
| Claude Code | `/plugin install ania --marketplace rob-d3v/ania-plugins` (or `/plugin marketplace add rob-d3v/ania-plugins`, then `/plugin install ania@ania`); then `/mcp` → `plugin:ania:ania` → Authenticate |
| Hermes Agent | `hermes mcp add ania --url https://mcp-avatar.diatech.solutions/mcp/ania --auth oauth` and `hermes mcp login ania`; skills: `hermes plugins install rob-d3v/ania-plugins/plugins/ania --enable` |
| Antigravity | `agy plugin install https://github.com/rob-d3v/ania-plugins/tree/main/plugins/ania` |
| Grok (grok.com) | Connectors → New Connector → Custom → `https://mcp-avatar.diatech.solutions/mcp/ania` |
| Codex, Cursor, VS Code, Copilot | install this folder as an Agent Plugin, or `npx ania-mcp install <app>` |

## Money

Ania uses prepaid credits bought on avatar.diatech.solutions. Every spend shows the exact price first and needs
your explicit yes; nothing is bought inside the assistant. Revoke a connection any time at
avatar.diatech.solutions → Connections.

## What is in this plugin

| Part | What |
|---|---|
| `.mcp.json`, `mcp.json`, `mcp_config.json` | the same Ania MCP server, in Claude Code, Agent Plugins and Antigravity format |
| `skills/get-started` | what Ania does and the rules on spending |
| `skills/make-video` | the Ania Studio video flow |
| `skills/avatar-on-screen` | Ania Player, OBS, website embed |

## Privacy Policy

https://avatar.diatech.solutions/privacy/ — Terms: https://avatar.diatech.solutions/terms/.
The plugin itself collects nothing; the MCP server receives only what your assistant sends to its tools.

## Support

https://avatar.diatech.solutions/faq/ · support@diatech.solutions
