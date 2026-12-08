# yutakaozeki.com

My portfolio, built with [Astro](https://astro.build) and hosted free on GitHub Pages.
Adding a case study = adding one Markdown file.

## First-time setup (≈30 min)

**Install (once):** [Node.js LTS](https://nodejs.org), [Git](https://git-scm.com), [VS Code](https://code.visualstudio.com) and the Claude Code extension, plus a [GitHub](https://github.com) account.

```bash
# 1. Unzip this folder somewhere permanent, e.g. ~/Projects/yutakaozeki-portfolio
cd ~/Projects/yutakaozeki-portfolio
npm install
npm run dev                 # open http://localhost:4321

# 2. Save your old images BEFORE you cancel WordPress
bash scripts/pull-wordpress-images.sh

# 3. Put it on GitHub
git init && git add . && git commit -m "Initial portfolio"
git branch -M main
git remote add origin https://github.com/<your-username>/yutakaozeki-portfolio.git
git push -u origin main
```

4. On GitHub, go to the repo → **Settings → Pages → Source: GitHub Actions**. The first deploy runs automatically (Actions tab).
5. Still in Settings → Pages, set **Custom domain** to `yutakaozeki.com`, then save.

## Moving the domain (Porkbun) — do this LAST

Only after the site looks right at `https://<username>.github.io/yutakaozeki-portfolio/`. (That preview may show broken styling because it's in a subfolder. That's expected, and it's fine on the real domain.)

0. **Nameservers first.** As of Dec 2026 the domain uses WordPress.com's nameservers (`ns1.wordpress.com`…), so Porkbun's DNS records are ignored. Porkbun → Domain Management → yutakaozeki.com → **Authoritative Nameservers** → switch back to Porkbun's defaults. (The domain has no email records, so nothing else breaks.)
1. Porkbun → Domain Management → yutakaozeki.com → **DNS**.
2. **Delete** any existing default records for `@` and `www` (A / CNAME / ALIAS).
3. Add:

| Type | Host | Answer |
|---|---|---|
| A | (blank / @) | 185.199.108.153 |
| A | (blank / @) | 185.199.109.153 |
| A | (blank / @) | 185.199.110.153 |
| A | (blank / @) | 185.199.111.153 |
| CNAME | www | `<your-username>.github.io` |

4. Wait 10 min to a few hours. Then GitHub → Settings → Pages → tick **Enforce HTTPS**.
5. Check: `dig yutakaozeki.com +short` shows the 4 IPs.
6. **Then** cancel the WordPress.com plan. If WordPress.com is also your domain *registrar*, transfer the domain to Porkbun first.

## Day-to-day (in VS Code with Claude Code)

| I want to… | Do this |
|---|---|
| Quick edit from any browser | [app.pagescms.org](https://app.pagescms.org) → your repo (text, images, gallery, designs) |
| Add a project | `/new-case-study On-call scheduler` (or copy `src/content/work/_template.md`) |
| Improve one | `/improve-case-study prevent` |
| Preview | `npm run dev` |
| Publish | `/publish` (builds, commits, pushes; live in ~2 min) |

Drafts (`draft: true`) show up locally with a red "Draft" badge but are hidden on the live site.
