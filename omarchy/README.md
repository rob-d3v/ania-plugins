# Ania on Omarchy (robOS)

The Omarchy package is **omaania** (public repo `rob-d3v/omaania`, Apache-2.0): a bar widget that installs and
drives Ania Player, wake word / `ctrl+shift+space` to talk, answers with the Omarchy default agent, and on setup
connects that agent to the Ania MCP server (`npx -y ania-mcp@0.1.4 install <agent>`), which brings Ania Studio,
voice cloning, avatars and the marketplace into the same agent.

```bash
omarchy plugin add https://github.com/rob-d3v/omaania --enable
```

Claude Code as the default agent also gets the skills: `claude plugin marketplace add rob-d3v/ania-plugins`
then `claude plugin install ania@ania`.

Validation: `omarchy plugin validate ~/work/omaania` passes; `PYTHONPATH=src python3 -m unittest discover -s tests`
22 OK (2026-11-26, with the ania-mcp 0.1.4 pin).
