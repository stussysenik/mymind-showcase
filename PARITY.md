# Parity Matrix

Live status of each variant against the parity contract.
Legend: ✅ complete · 🟡 partial · ⬜ missing · 🔵 N/A for stack

| Feature | Next.js | Laravel | Redwood | Nuxt |
|---|:--:|:--:|:--:|:--:|
| **Isolation: repo + private remote + main** | ✅ | ✅ | ✅ | ✅ |
| **Env propagated + schema identical** | ✅ | ✅ | ✅ | ✅ |
| Save + optimistic UI | ✅ | ✅ | ✅ | ✅ |
| AI enrichment (GLM/Zhipu) | ✅ | ✅ | ✅ | ✅ |
| Masonry grid + type/tag filter | ✅ | ✅ | ✅ | ✅ |
| Card detail / edit / notes | ✅ | ✅ | ⬜ | ✅ |
| Full-text search | ✅ | ✅ | ✅ | ✅ |
| Trash + Archive lifecycle | ✅ | ✅ | 🟡² | ✅ |
| Spaces | ✅ | ✅ | ⬜ | 🟡 |
| Serendipity | ✅ | ✅ | ⬜ | ✅ |
| Settings / theme | ✅ | ✅ | ⬜ | ✅ |
| Auth + guest mode | ✅ | 🟡 | 🟡 | 🟡 |
| **UX: GSAP step-feedback (every action)** | 🔄 | ✅¹ | ✅ | ✅ |
| **2D canvas engine** | 🔄 | ✅ | ✅ | ✅ |
| **WebGL layer** | 🔄 | ✅ | ⬜³ | ✅ |
| **Force-directed knowledge graph** | 🔄 | ✅ | ✅² | ✅ |
| Semantic search / similar (pgvector) | ✅ | ✅ | ⬜ | ⬜ |
| Real-time enrichment progress | 🟡 | ✅ | ⬜ | ⬜ |
| Scrape + screenshot | ✅ | ✅ | ⬜ | ⬜ |
| Platform-specific cards | ✅ | ✅ | ⬜ | ⬜ |

> 🔄 = in progress this session (background agents: Redwood full build,
> Next.js graph+step, Laravel step contract). Nuxt is the completed reference.

## Ports
Next.js `3737` · Nuxt `3838` · Laravel `8000` (Vite 5173) · Redwood `5173`

## Repos
- Next.js → `stussysenik/mymind-clone-web` (canonical, untouched)
- Laravel → `stussysenik/laravel-mymind-clone-web` (legacy: `redwood-mymind-clone-web`)
- Redwood → `stussysenik/redwoodjs-mymind-clone-web`
- Nuxt → `stussysenik/nuxt-mymind-clone-web`
- Coordinator → `stussysenik/mymind-showcase`

¹ Laravel step-feedback on branch `feat/gsap-step-feedback` (5 mutations wired:
save, inline-edit, archive, delete, restore). Build verified. Merge after review.

² Redwood: graph implemented with canvas2d renderer; soft-delete wired
client-side. Card detail/archive/trash-view handlers exist server-side, not yet
wired in the UI. Build + dev boot verified against shared Supabase.
³ Redwood: pixi.js/three.js deps installed; only canvas2d renderer wired so far.
