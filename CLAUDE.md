# CLAUDE.md: Yutaka Ozeki portfolio

Personal portfolio for **Yutaka "Taka" Ozeki**, deployed to **https://yutakaozeki.com** via GitHub Pages.
Replaces an old WordPress.com site. Domain registered at Porkbun.

## Who Taka is (for writing and positioning)
- UC Davis Design BA (minor: Technology Management) → IT/internal tools at DISCO HI-TEC America → MS Business Analytics at Fordham Gabelli (grad Dec 2027).
- **Narrative: design → data.** "I design tools people actually use, and measure whether they work."
- Bilingual Japanese/English. Native language is Japanese, so keep wording natural and plain and avoid idioms he wouldn't use.
- Writing style: **concise, conversational, no fluff.** Honest skill claims. Never invent metrics, dates, teammates, or results.

## Stack
- **Astro 7**, static output. `@astrojs/mdx`, `@astrojs/sitemap`. No UI framework, no Tailwind: plain CSS with tokens in `src/styles/global.css`.
- **Visual design follows the original WordPress site** (Taka's choice, Dec 2026): dark green `#102624` background, lime `#cbfba0` pill buttons, Asap Condensed headings, Urbanist body text, case studies on a white rounded panel colored by `theme`. Don't restyle without asking.
- Editing: **Pages CMS** (app.pagescms.org) edits content in the GitHub repo; each save is a commit to `main`. Optional fields may be saved as `""`/`null`, which the schema accepts on purpose.
- Deploy: `.github/workflows/deploy.yml` (withastro/action) on every push to `main`. `public/CNAME` = yutakaozeki.com.
- Commands: `npm run dev` (localhost:4321, drafts visible) · `npm run build` (drafts hidden) · `npm run preview`.

## Where things live
| What | Where |
|---|---|
| Case studies | `src/content/work/<slug>.md` (filename = URL `/work/<slug>/`) |
| Case study schema | `src/content.config.ts` (the build fails if frontmatter is wrong; read the error) |
| Template | `src/content/work/_template.md` (underscore files are ignored) |
| Case study images | `public/work/<slug>/…`, referenced as `/work/<slug>/file.png` |
| Graphic design grid | `src/content/designs/designs.json` + `public/work/designs/` |
| Photo gallery | `src/data/gallery.json` (list of photos) + `public/gallery/` |
| Homepage / site images | `src/pages/index.astro` + `public/images/` |
| Name and links (no email on the site, by choice) | `src/site.ts` |
| Page layout for a case study | `src/layouts/CaseStudy.astro` |
| Old WordPress URL redirects | `astro.config.mjs` → `redirects` |
| Pages CMS config | `.pages.yml` (keep fields in sync with `src/content.config.ts`) |

## Rules for case studies
1. Structure: **Problem → My role → Process (research, explore, design/build) → Outcome → What I'd do differently.**
2. `summary` is one sentence: what, for whom, result. ≤200 chars.
3. `outcomes`: 2–4 concrete items. Only real numbers Taka gave. If unknown, leave a `TODO(Taka)` instead of guessing.
4. Every image needs meaningful alt text. Prefer tables for "feedback → change" and "before → after".
5. Short paragraphs (≤3 sentences). Bold the one key phrase per section, not more.
6. `draft: true` until Taka approves. Unresolved gaps are `<!-- TODO(Taka): question -->` comments, so they never render.
7. **Employer work** (`confidential: true`): no real names, screenshots of real data, internal URLs, or proprietary code. Recreate UI with fake data. Describe architecture at a high level.
8. Optimize images before adding: max ~2000px wide, JPG for photos, PNG/WebP for UI. On macOS, `sips -Z 2000 file.png`.

## Privacy (the GitHub repo is PUBLIC)
- Everything committed is readable by anyone, including history. `draft: true` hides a page on the site, **not** in the repo.
- Unfinished employer drafts, notes with real names/data, raw screenshots → `private/` (gitignored, local only). Move into `src/content/work/` only once sanitized.
- Never commit secrets, tokens, or login info. No email address on the site (Taka's choice).

## Workflow
- To add a project, use `/new-case-study`. To improve one, use `/improve-case-study <slug>`.
- Before committing, run `npm run build` and make sure it passes.
- Commit messages: short, imperative ("Add on-call scheduler case study").

## Open work
See `docs/ROADMAP.md`.
