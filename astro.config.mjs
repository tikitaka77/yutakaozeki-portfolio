// @ts-check
import { defineConfig } from 'astro/config';
import mdx from '@astrojs/mdx';
import sitemap from '@astrojs/sitemap';

// Custom domain (yutakaozeki.com) → no `base` needed.
// public/CNAME tells GitHub Pages which domain to serve.
export default defineConfig({
  site: 'https://yutakaozeki.com',
  integrations: [mdx(), sitemap()],
  // Keep old WordPress links (LinkedIn, resume, etc.) working.
  redirects: {
    '/projects': '/work/',
    '/projects/equity-app': '/work/prevent/',
    '/projects/li-re': '/work/li-re/',
    '/buzzly': '/work/buzzly/',
    '/school-website': '/work/grand-ridge/',
    '/about-me': '/about/',
  },
});
