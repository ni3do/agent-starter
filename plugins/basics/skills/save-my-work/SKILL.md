---
name: save-my-work
description: Use to save, undo, compare or back up files and projects.
---

# Save my work

Use git for the person without making them learn it. Say "saved version", "undo" and "online copy", not commit, revert and remote. Explain git only if they ask.

## Save

1. If the folder has no history yet, start one there. Choose the project's own folder, never the whole home, Documents or a synced cloud folder.
2. Before the first save, look at what is inside. Leave out passwords, keys, confidential data and very large files with a `.gitignore`, and tell them what you left out.
3. Save after each finished piece of work and before every big change, with a message they would recognise later, such as "Shorter introduction, new figure 2".
4. Check that it really saved, then tell them in one line: "Saved: shorter introduction. You can undo this."

## Undo

- "What changed?": describe it in their terms, such as which section or number.
- "Go back": save the current state first, then bring the old version back as a new version. Nothing gets lost that way.
- Never use commands that throw away unsaved work or rewrite history. If one seems needed, explain what would be lost and ask.

## Try something out

For a risky idea, work on a separate copy (a branch). Show them the difference in plain words, then ask: keep it or drop it?

## Online copy

Offer it when losing the computer would hurt. It needs a free GitHub account and their yes. Read `references/online-copy.md` first.

If saving fails, say so and fix it. Never call something saved without checking.
