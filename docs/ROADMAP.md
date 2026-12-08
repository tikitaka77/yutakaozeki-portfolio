# Roadmap

## 1. Before launch (must do)
- [x] Run `scripts/pull-wordpress-images.sh` while WordPress is still live (done 2026-12-08, 56 images, resized/compressed)
- [ ] Set your GitHub URL in `src/site.ts` (the footer link stays hidden until you do)
- [ ] Add `public/resume.pdf`, then set `resume: '/resume.pdf'` in `src/site.ts` (hidden until then)
- [x] `public/og-default.png` share image (text-only; swap in a portrait version later if you like)
- [ ] Rewrite `src/pages/about.astro` in your own voice
- [ ] Answer the `TODO(Taka)` comments in the 4 migrated case studies → `/improve-case-study <slug>`
- [x] Recover the Adobe XD, Figma, and Issuu links (PREVENT, Li-Re, Buzzly done. Grand Ridge had none on the old page)
- [x] Buzzly: make `logo-before-after.png` (old and new logos side by side)

## 2. Upgrades made to the old case studies
| Case study | What changed | Still missing |
|---|---|---|
| PREVENT (was "Equity App") | Renamed to the app's real name. Problem-first intro. Testing feedback → change table. Headline outcomes | Persona summary, year, reflection, number of testers who knew the term |
| Li-Re | Student quote leads. Survey findings numbered. Idea comparison table. Team lesson kept | **Which idea you chose and why**, your personal role, any testing |
| Buzzly | Framed around the "ick" problem. Logo revision told as a story | Solo vs. team, tools, reflection |
| Grand Ridge | Pivot made explicit. Personas condensed. Campus Snap goals | Year/tools, v1 vs. v2 visuals |

Biggest overall gap: **every case study ends without evidence.** Even small evidence helps: "3 of 5 testers…", a professor's comment, what you'd measure.

## 3. New case studies (drafts already created)
Order by hiring value for analytics/UX roles:
1. **On-call scheduling & payroll app** (`on-call-scheduler.md`). Your strongest story: you designed it, built it, and it cut manual work ~50%. Recreate the screens with fake data.
2. **Spending insights** (`spending-insights.md`). Shows Python/pandas for analytics roles.
3. **Payroll automation** (`payroll-automation.md`). Could fold into #1.
4. Candidates without files yet: Machine tracking system, Kizuki Submission Dashboard, Scam Reporting Portal, a Fordham group project, LinkedIn crawler.

Raw material lives in your ChatGPT export: `Downloads/ChatGPT Export Sorted/By project/Portfolio and Work Coding/`. Point Claude Code at a folder: `/new-case-study "On-call scheduler" using ~/Downloads/ChatGPT Export Sorted/By project/Portfolio and Work Coding/2025-10-17 On-Call Scheduler summary`.

## 4. Later / nice to have
- [x] Photography gallery page (`/gallery/`, 11 photos from the old site)
- Japanese version (Astro i18n routing: `/ja/`)
- Analytics: privacy-friendly (GoatCounter / Plausible) or Google Analytics, so you can track your own portfolio
- Move images to `src/assets` for automatic optimization
