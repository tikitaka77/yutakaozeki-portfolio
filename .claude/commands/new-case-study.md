---
description: Interview me and draft a new portfolio case study
argument-hint: [project name or folder with materials]
---
Create a new case study for: $ARGUMENTS

1. Read CLAUDE.md and `src/content/work/_template.md`. Read one finished case study (e.g. `prevent.md`) for tone.
2. If I pointed at a folder or files, read them first (code, notes, images) and summarize what you learned in 5 bullets.
3. Interview me: ask **at most 6 questions at once**, the ones whose answers matter most: the problem, my specific role, the key decision, the result (numbers?), audience, and what I'd change. Wait for my answers.
4. Write `src/content/work/<slug>.md` with `draft: true`. Leave `<!-- TODO(Taka): … -->` for anything I didn't answer. Never invent facts.
5. List the images the page needs (filename + what it should show) and create the `public/work/<slug>/` folder.
6. If it's employer work, set `confidential: true` and flag anything that might be sensitive.
7. Run `npm run build` and fix errors. Tell me how to preview: `npm run dev` → http://localhost:4321/work/<slug>/
