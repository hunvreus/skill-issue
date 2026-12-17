# Codex

Check `codex exec --help` and `codex features list`. Use [non-interactive mode](https://developers.openai.com/codex/noninteractive/) in the temporary directory. Read-only mode still permits file reads. Before running, verify that the environment blocks access to other workspaces and personal files and that no external tools or MCP servers are active. If you cannot verify both, skip Codex.

```sh
codex exec --ephemeral --sandbox read-only --skip-git-repo-check \
  --ignore-user-config -c 'web_search="disabled"' \
  -c features.shell_tool=false -c features.unified_exec=false \
  -c features.apps=false -c features.multi_agent=false \
  - < proposal.md > feedback.md
```

The final dash reads stdin. Ignoring user configuration also skips custom model defaults and MCP servers. Skip if this would bypass required controls.
