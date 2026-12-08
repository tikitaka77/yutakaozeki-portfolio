---
description: Build, check, commit and push to deploy the site
---
1. Run `npm run build`. Stop and fix if it fails.
2. Run `git status` and summarize what changed in plain words.
3. Grep src/content/work for case studies with `draft: false` that still contain `TODO(Taka)` and warn me.
4. Propose a commit message and ask me to confirm before committing and pushing to `main`.
5. After pushing, remind me the deploy takes ~1–2 minutes (GitHub → Actions tab).
