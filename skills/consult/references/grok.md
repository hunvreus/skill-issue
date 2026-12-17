# Grok

Check `grok --help` for single-turn file input and tool restrictions. Confirm this version accepts an empty tool allowlist and no external tools are active.

```sh
grok --prompt-file proposal.md --verbatim --max-turns 1 \
  --tools "" --permission-mode dontAsk --no-subagents \
  --disable-web-search --no-memory > feedback.md
```

`--prompt-file` runs a single turn. Disabling cross-session memory can still leave local session history.
