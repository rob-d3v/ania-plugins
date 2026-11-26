plugin-catalog: add ania

Adds `plugin-catalog/ania.yaml`: **Ania**, an Agent Plugins v1 package (`plugin.json` + `mcp.json` + three skills) pinned at `rob-d3v/ania-plugins@f4e7d3e`, subdir `plugins/ania`. Submitted by the repository owner.

**What it does:** connects Hermes to Ania's hosted MCP server (`https://mcp-avatar.diatech.solutions/mcp/ania`), which provides talking avatars, cloning the user's own voice, narrated videos (Ania Studio), Ania Player control, wake words and an avatar marketplace. The skills explain the flows and the spending rules.

**Hermes surfaces used:** portable Agent Plugin only. It brings skills and one `streamable-http` MCP server, and declares `extensions.com.nousresearch.hermes.servers.ania.trust: untrusted`. It contains no Python, hooks, middleware or desktop code.

**Disclosure (rule 13):**
- Network: every tool call goes to Ania's own server (first party). Nothing else is contacted.
- Credentials: free catalogue tools need no sign-in. Account tools need the user's OAuth sign-in through Hermes (`hermes mcp add ania --url … --auth oauth`, then `hermes mcp login ania`). The plugin never reads or stores tokens.
- Spending: paid tools (avatar creation, voice training, video rendering) return the exact price and require the user's explicit confirmation. Each connection has a monthly cap the user chooses. Because the server is marked untrusted, Hermes also asks before writes and refuses them in unattended runs.
- No telemetry, no background processes, no shell commands, no self-updating.

**Validation:** `hermes plugins validate` passes at the pinned commit (security scan: safe; portable, no Python).
