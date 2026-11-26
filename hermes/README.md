# Ania in Hermes Agent

Hermes installs `plugins/ania` as a portable **Agent Plugins v1** package: the three skills
(`get-started`, `make-video`, `avatar-on-screen`) plus the Ania MCP server. The plugin's server entry has no
sign-in (the portable format cannot carry one), so the installer also adds the native entry with
`auth: oauth`; Hermes prefers the native entry when names clash.

```bash
bash install.sh                 # or by hand:
hermes plugins install rob-d3v/ania-plugins/plugins/ania --enable
hermes mcp add ania --url "https://mcp-avatar.diatech.solutions/mcp/ania?oauth=1" --auth oauth
hermes mcp login ania           # browser sign-in to the Ania account, choose the monthly cap
```

Profiles (rob-, app-, cli-, bobo on one VPS): run it once per profile (`HERMES=<profile alias> bash install.sh`); sign-in is per
profile, so each one gets its own connection and cap.

Listing: Hermes has no central plugin store; the curated catalogue (`hermes plugins search`) admits plugins
by pull request after `hermes plugins validate` passes. See `../../SUBMISSION-hermes.md`.
