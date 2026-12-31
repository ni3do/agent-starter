# Online copy on GitHub

1. Tell them what goes online and that only they can see it. Wait for a yes. Confidential material stays off, even in a private copy, unless their employer or ethics rules allow it.
2. If they have no account, they create one at github.com themselves, with two-factor login. Never ask for the password.
3. Install the GitHub command line tool if it is missing, then run `gh auth login --web`. Give them the link and the code, and wait while they approve it.
4. Run `gh auth setup-git`. If git has no name yet, use theirs, with GitHub's private `noreply` address so their email does not become visible.
5. Search the files and the whole history for passwords, keys and confidential data. A file that was saved once stays in the history even after it is deleted, so stop and sort that out first.
6. Create it with `gh repo create <name> --private --source . --push`.
7. Check with `gh repo view --json visibility,url` that it says PRIVATE, then give them the link.

After that, send every saved version online too, and say so if it fails.

Making it public is a separate question. Repeat step 5, say that anyone can then read and copy all old versions, and ask again.
