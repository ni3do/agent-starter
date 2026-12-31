# Kybrain

Connects your agent to Kybrain, Simon's private notes app. It only works with an account from him. Your notes are separate from everyone else's, but Simon runs the server and could read them. Keep passwords and confidential material out.

**ChatGPT desktop app and Codex:** run `codex plugin add kybrain@marketplace`, restart, then sign in when asked.

**Claude Code:** run `claude plugin install kybrain@marketplace`, start a new session, run `/mcp`, choose kybrain and sign in.

**Hermes:** its plugins cannot carry this sign-in, so paste this into your chat:

```text
Add an MCP server called kybrain to my config.yaml, keeping everything else:
url: https://kybrain.kyburz.dev/mcp
auth: oauth
oauth:
  client_id: kybrain-mcp
  flow: device
  scope: "openid profile offline_access brain:read brain:write"
timeout: 60
Then run `hermes mcp login kybrain` and give me the link and code right away, while it keeps waiting. Once I've approved it, run `hermes mcp test kybrain`.
```

Then try: "Save in Kybrain that I like my raclette with pickles."

There is no `plugin.json` next to this file on purpose: with one, Codex ignores `.mcp.json` and the sign-in breaks.
