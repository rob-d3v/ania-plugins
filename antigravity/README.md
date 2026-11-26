# Ania in Google Antigravity

`antigravity/ania` is the Antigravity plugin (kept in sync with `plugins/ania` by `sync.sh`): `.antigravity-plugin/plugin.json` (manifest, logo,
suggested prompts), `mcp_config.json` (the Ania server as `serverUrl`) and `skills/`.

```bash
agy plugin install https://github.com/rob-d3v/ania-plugins/tree/main/antigravity/ania
```

or in the app: **Customizations → Marketplace → Add**. Only the MCP server, without the skills:
`npx ania-mcp install antigravity` (writes `~/.gemini/antigravity/mcp_config.json`).
Sign-in: Antigravity does OAuth with dynamic client registration on the first call; Ania accepts its
`https://antigravity.google/oauth-callback` redirect.

Check before submitting: `agy plugin validate --strict antigravity/ania` (passes).
