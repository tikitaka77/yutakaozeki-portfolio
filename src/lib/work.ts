import { getCollection, type CollectionEntry } from 'astro:content';

/** Published case studies, sorted. Drafts are visible in `npm run dev` only. */
export async function getWork(): Promise<CollectionEntry<'work'>[]> {
  const all = await getCollection('work', ({ data }) => import.meta.env.DEV || !data.draft);
  return all.sort((a, b) => a.data.order - b.data.order || b.data.year.localeCompare(a.data.year));
}
