# Gemini CLI

Check `gemini --help` for [headless mode](https://geminicli.com/docs/cli/headless/) and [policy support](https://geminicli.com/docs/reference/policy-engine/). Keep the temporary tool policy beside the proposal.

```sh
cat > deny.toml <<'TOML'
[[rule]]
toolName = "*"
decision = "deny"
priority = 999
TOML
gemini -p 'Critique the supplied proposal using only its text.' \
  -e none --policy ./deny.toml --output-format text < proposal.md > feedback.md
```

The prompt supplements stdin. Skip if the policy fails to load. Avoid `--allowed-tools`, which can grant automatic approval.
