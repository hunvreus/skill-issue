# Grok

Check `grok --help` for single-turn file input and tool restrictions. Verify that an empty allowlist disables every built-in tool and no MCP servers or plugins are active. Skip Grok if uncertain. Permission mode alone cannot guarantee isolation.

```sh
grok --prompt-file proposal.md --verbatim --max-turns 1 \
  --tools "" --permission-mode dontAsk --no-subagents \
  --disable-web-search --no-memory > feedback.md
```

`--prompt-file` runs a single turn. Disabling cross-session memory can still leave local session history.
