# Claude Code

Check `claude --help` for [print mode and tool controls](https://code.claude.com/docs/en/cli-reference). Preserve the empty argument that disables built-in tools.

```sh
claude --print --tools "" --strict-mcp-config --disable-slash-commands \
  --no-chrome --no-session-persistence < proposal.md > feedback.md
```

Strict MCP configuration excludes configured servers. Local session settings do not control provider retention.
