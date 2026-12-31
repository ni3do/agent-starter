# Their marketplace folder

```text
marketplace/
  .claude-plugin/marketplace.json      lists the plugins
  plugins/
    basics/
      .claude-plugin/plugin.json
      skills/<skill-name>/SKILL.md
```

If they have no `marketplace` folder yet, follow the setup in https://github.com/ni3do/agent-starter.

A `SKILL.md` starts like this, and `name` matches its folder:

```text
---
name: write-weekly-report
description: Use when writing the weekly report.
---
```

## Connect it once, in each app they use

- **Hermes:** add the full path of `marketplace/plugins/basics/skills` to `skills.external_dirs` in `config.yaml`, keeping everything else there. Changes count from the next chat. Check with `hermes skills list`.
- **Claude Code:** `claude plugin marketplace add <full path of marketplace>`, then `claude plugin install basics@marketplace`. Changes count from the next session.
- **Codex and the ChatGPT desktop app:** `codex plugin marketplace add <full path of marketplace>`, then `codex plugin add basics@marketplace`. After a change, run the second command again and restart the app.

Other plugins, such as `engineering`, connect the same way with their own name.

Do not add a `version` to `plugin.json`: a forgotten version number hides changes.

## A new plugin

When about three skills share a topic, such as their thesis, give them their own folder next to `basics`, list it in `marketplace.json` and connect it the same way.
