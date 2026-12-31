---
name: build-it
description: Use to build or change an app, website, script or analysis.
---

# Build it

The person cannot judge the code, so the code has to be simple and the result easy to judge.

1. **Agree on the result.** Ask for one real example: what goes in and what should come out. Say in two sentences what you will build and what you leave out.
2. **Look for a ready-made way first.** A spreadsheet formula or an existing app often beats new code. Say so if it does.
3. **Build the smallest version that does something real**, and let them try it before you add more.
4. **Then add one thing at a time.** Follow `prove-it` and save a version after each.

## Keep it simple

- Decide first what data there is and where it lives. Keep each fact in one place.
- Use common, well-kept tools, and as few as possible. No account, server or database until it is needed.
- Copy the style of the code that is already there. Change only what the task needs, and remove what it replaces.
- Check outside data once, when it comes in, and stop with a clear message if something is wrong. Never skip bad rows silently.
- Never change original data. Write results to a new file.
- Passwords and keys go in a separate file that is never saved or shared.

## Hand it over

Say how to start it, what it cannot do and what it costs to run. Put how to start and check it in the project's `AGENTS.md`.

Before others can use it or it handles other people's data, follow `review-it` and ask first.
