# Kybrain

Connects your agent to Kybrain, Simon's private notes app, and teaches it to file and link what it saves. It only works with an account from him. Your notes are separate from everyone else's, but Simon runs the server and could read them. Keep passwords and confidential material out.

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

Hermes also needs the skill: add the full path of `marketplace/plugins/kybrain/skills` to `skills.external_dirs`, then restart.

**ChatGPT in the browser or on the phone:** connect Kybrain there first. Then download `kybrain.zip` from the [latest release](https://github.com/ni3do/agent-starter/releases/latest) and upload it under Plugins, Skills, Add, Upload from your computer.

Then try: "Save in Kybrain that I like my raclette with pickles." Or, once you have some notes: "Tidy up my Kybrain notes."

There is no `plugin.json` next to this file on purpose: with one, Codex ignores `.mcp.json` and the sign-in breaks.
