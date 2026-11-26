# Ania plugins for AI hosts (besides ChatGPT)

One plugin, **Ania** 2.1.0 — Ania Studio (narrated videos), Ania Player, avatars, voice cloning, wake words and
the marketplace together, exactly like the ChatGPT plugin 2.0 — because all of it is one signed-in MCP server:
`https://mcp-avatar.diatech.solutions/mcp/ania`.

This folder is the source of the public repo **`rob-d3v/ania-plugins`** (`scripts/publish-plugins-repo.sh`
copies it there). `plugins/ania/` is a single directory every host can read:

| File | Read by |
|---|---|
| `.claude-plugin/plugin.json`, `.mcp.json` | Claude Code, Grok Build |
| `plugin.json`, `mcp.json` (Agent Plugins v1) | Hermes Agent, Codex, Grok Bot, Cursor, Copilot, VS Code |
| `../antigravity/ania/` (own copy, `antigravity/sync.sh`) | Google Antigravity |
| `skills/*/SKILL.md` | all of the above |
| `../.claude-plugin/marketplace.json` | Claude Code / Grok Build marketplace |

Per host: `grok/`, `hermes/`, `antigravity/`, `obs/` (Lua script for OBS Studio), `omarchy/` (points at omaania),
`claude-connector/` (listing text). ChatGPT stays in `../plugin/` (2.0.2, in OpenAI review).

## Tests

```bash
bash brand/plugins/tests/run-all.sh
```

Validators of each host (Claude Code `--profile directory --strict`, Hermes, Omarchy) + the OBS script against a
fake `obslua` + every manifest against the **live** MCP server (initialize, 72 tools, annotations, 401 with
RFC 9728 metadata, DCR, PKCE S256). Needs no account and spends nothing.
