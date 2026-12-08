import { defineCollection } from 'astro:content';
import { glob, file } from 'astro/loaders';
import { z } from 'astro/zod';

// Pages CMS can save an empty field as "" or null. Treat both as "not set" so the build doesn't fail.
const optStr = z.string().nullish().transform((v) => v || undefined);
const list = <T extends z.ZodTypeAny>(item: T) => z.array(item).nullish().transform((v) => v ?? []);
const flag = (d: boolean) => z.boolean().nullish().transform((v) => v ?? d);

/**
 * WORK = case studies. One Markdown/MDX file per project in src/content/work/.
 * To add a case study: copy src/content/work/_template.md, rename it, fill it in.
 * Files starting with "_" are ignored.
 */
const work = defineCollection({
  loader: glob({ pattern: ['**/*.{md,mdx}', '!**/_*'], base: './src/content/work' }),
  schema: z.object({
    title: z.string(),
    summary: z.string().max(200),          // one line shown on cards
    category: z.enum(['UX/UI', 'Branding', 'Data & Analytics', 'Internal Tools', 'Web']),
    year: z.string(),                       // "2021–2022" or "2025"
    role: z.string(),
    team: optStr,            // "Solo" or "4 designers"
    timeline: optStr,        // "10 weeks"
    context: optStr,         // "UC Davis DES 112", "DISCO HI-TEC America"
    tools: list(z.string()),
    outcomes: list(z.string()), // 2–4 headline results for the top of the page
    cover: optStr,           // path under /public, e.g. /work/prevent/cover.png
    coverAlt: optStr,
    thumb: optStr,           // image on the Projects list (falls back to cover)
    // Page color theme, like the original site: purple (PREVENT), blue (Li-Re), orange (Buzzly), green (Grand Ridge).
    theme: z.enum(['purple', 'blue', 'orange', 'green']).nullish().transform((v) => v ?? 'green'),
    eyebrow: optStr,         // small line above the title, e.g. "DES 112 App UI Case Study"
    links: list(z.object({ label: z.string(), href: z.string().url() })),
    featured: flag(false),   // show on homepage
    order: z.number().nullish().transform((v) => v ?? 100),         // lower = earlier
    draft: flag(false),      // drafts build locally but are hidden in production
    confidential: flag(false), // work project: show the sanitized-content notice
  }),
});

/** DESIGNS = smaller graphic pieces shown in a grid. Edit src/content/designs/designs.json. */
const designs = defineCollection({
  loader: file('./src/content/designs/designs.json'),
  schema: z.object({
    id: z.string(),
    title: z.string(),
    description: z.string(),
    image: z.string(),
    year: optStr,
  }),
});

export const collections = { work, designs };
