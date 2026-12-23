// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

// https://astro.build/config
export default defineConfig({
  integrations: [
    starlight({
      title: 'Notes',
      lastUpdated: true,
      social: [{ icon: 'github', label: 'GitHub', href: 'https://github.com/minhtaile2712/notes' }],
      sidebar: [
        {
          label: 'Guides',
          items: [{ autogenerate: { directory: 'guides' } }],
        },
        {
          label: 'Reference',
          items: [{ autogenerate: { directory: 'reference' } }],
        },
        {
          label: 'Old',
          items: [{ autogenerate: { directory: 'old' } }],
        },
      ],
    }),
  ],
});
