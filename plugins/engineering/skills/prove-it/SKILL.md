---
name: prove-it
description: Use to test code or a calculation before calling it done.
---

# Prove it

"It should work" is not done. Run it, look at the result and show it.

- **Use the real thing:** their file, their phone size, their longest and emptiest example.
- **Get the right answer from somewhere else:** worked out by hand on a few rows, from the request, or from a second method. Never from the code you are testing.
- **Try to break it:** missing values, a wrong file, special letters such as ü, the same action twice, stopping halfway.
- **For numbers:** count the rows before and after each step, and check units, ranges and totals. Look at a plot.

## Keep a check

For anything they will use again, leave one automatic check that runs with a single command. Test it with two changes: break the result, and it must fail; tidy the code, and it must still pass.

When something breaks later, first add a check that shows the problem, then fix it.

## Report

Show the result itself, such as a picture or the first lines. Then say what you tested, with the numbers, and what you did not. If a test failed, say so first.
