# Agent starter

Skills that teach your AI agent good habits, for people who do not write code. You talk normally; your agent does the technical part.

## Get your own copy

You do not follow this repo, you take a copy and make it yours. Your agent changes it as it learns how you work. Paste this to an agent that can work on your computer, such as Hermes, Claude Code or Codex:

```text
Set me up with my own copy of https://github.com/ni3do/agent-starter, step by step. I am not technical.
1. If there is already a folder called marketplace in my home folder, stop and tell me.
2. Ask whether I want a private online copy on GitHub. If yes, help me sign in, then create it in my home folder: gh repo create marketplace --private --template ni3do/agent-starter --clone
   If no, download it to a folder called marketplace in my home folder, remove its .git folder and start a fresh history.
3. Put my name in .claude-plugin/marketplace.json.
4. Connect it to this app as described in plugins/basics/skills/my-skills/references/marketplace.md.
5. Ask whether I want you to build apps, scripts or data analyses for me. If yes, connect the engineering plugin the same way. Ask the same about Swiss legal research and the law plugin, and follow its README.
6. Tell me to restart, and to say afterwards: "Set me up with start-here."
```

**No agent on your computer?** Download the skills you want as zip files from the [latest release](https://github.com/ni3do/agent-starter/releases/latest) and upload them. In ChatGPT: Plugins, Skills, Add, Upload from your computer. In the Claude app: Customize, Skills. Start with `research`, `show-me` and `memory`. To make your own, ask: **"Make a skill out of how we did this."**

## What is inside

- **basics:** saves your work, remembers, looks things up, explains and fixes.
- **engineering**, optional: builds small apps, scripts and analyses, and proves that they work. Say **"Build me ..."**.
- **[law](plugins/law)**, optional: researches Swiss law and checks every citation. Keep real cases out of it.
- **kybrain**, optional: see below.

Friends of Simon with an account can also connect [kybrain](plugins/kybrain), a shared place for notes. Everyone else can delete that folder.

## What you can say

- **"Save this."** Your agent keeps a version you can return to.
- **"Go back to how it was yesterday."** It brings the old version back without losing today's.
- **"Remember to do it like this next time."** It writes a skill of your own and keeps it in your `marketplace` folder.
- **"Look this up properly."** It goes to the original source and says what it could not find.
- **"Show me."** You get a picture instead of a wall of text.
- **"It's broken."** It finds the cause and proves the fix works.

## Where it remembers things

Think of the AI model as a full kitchen. These three are your recipes and ingredients, and you can take them to any other app.

- **Project guide**, read every time in that project: "In this cookbook we use grams, not cups."
- **Skill**, read when the task fits: "This is how I plan a dinner for guests."
- **Memory**, searched when needed: "I don't like black pepper."

Your agent picks the right place. All three are plain text you can read and change.

## New ideas from here

Your copy does not update by itself. If you are curious, ask: **"Look at ni3do/agent-starter and tell me what is new and worth taking."** You decide what goes in.

## What it will not do

Publish, delete, spend money or message someone without asking you first. These are instructions, not a lock: a skill cannot physically stop an agent, so keep your agent's own approval prompts on.

Your work stays on your computer unless you agree to a private online copy.

## Good to know

A skill is a short text file your agent reads when it needs it. Read any of them in [plugins](plugins). Some ideas come from [Matt Pocock's skills](https://github.com/mattpocock/skills) and [Lauren Tan's pstack](https://github.com/cursor/plugins/tree/main/pstack), rewritten in our own words.
