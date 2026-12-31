# Law

Researches Swiss law in statutes and court decisions, and checks every citation. It uses [OpenCaseLaw](https://opencaselaw.ch), a free open-data project that needs no account.

**Keep real cases out.** Your question goes to your AI provider and the searches go to OpenCaseLaw. Ask about the legal question, never with names, case numbers or files, and follow your employer's rules on AI.

- **ChatGPT desktop app and Codex:** `codex plugin add law@marketplace`, then restart.
- **Claude Code:** `claude plugin install law@marketplace`, then start a new session.
- **Hermes:** add the full path of `marketplace/plugins/law/skills` to `skills.external_dirs`, and under `mcp_servers` add `opencaselaw` with `url: https://mcp.opencaselaw.ch`. Then restart.

Then try: "Bis wann muss ich im summarischen Verfahren Berufung erheben?"
