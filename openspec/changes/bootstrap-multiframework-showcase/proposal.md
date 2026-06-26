# Bootstrap the MyMind Multi-Framework Showcase

## Why
We are building the **same product** (MyMind, a visual knowledge manager) four
times — Next.js, Laravel, RedwoodJS, Nuxt — to feel each stack under identical
requirements and pick the best-working version. Today the variants are wildly
uneven: Next.js is a ~50-feature production app, Laravel is mature (~Tier 2 +
graph), Nuxt is a fresh skeleton, and RedwoodJS does not exist. The repos are
also mislabeled: `redwood-mymind-clone-web` is actually Laravel and is
self-marked deprecated.

To run a fair A/B and to demo each variant, we need: (1) clean repo isolation
with private remotes, (2) shared env propagation, (3) a defined parity target,
and (4) a shared cross-cutting UX contract — GSAP step-function responsive
feedback on every action, a 2D canvas engine, WebGL, and a force-directed
knowledge graph in every variant.

## What Changes
This proposal covers the **program-level bootstrap and parity contract**. Each
variant repo will carry its own follow-on OpenSpec changes for deep
implementation; this coordinator defines the shared targets and sequencing.

- **repo-isolation**: Rename the Laravel folder to `laravel-mymind-clone-web`;
  stand up a real RedwoodJS repo at `redwood-mymind-clone-web`; give every
  variant its own `main` branch + private GitHub remote; keep Next.js canonical
  untouched; create this coordinator repo.
- **env-propagation**: Define the canonical secret set (Supabase, Zhipu/GLM,
  Pinecone) and propagate to each variant with correct public prefixes
  (`NEXT_PUBLIC_` → `NUXT_PUBLIC_` → Vite `VITE_` → Laravel config).
- **parity-core (Tier 1)**: Save+optimistic UI, AI enrichment, masonry, card
  detail/edit/notes, search, tags, trash+archive, spaces, serendipity, settings,
  auth+guest — in every variant.
- **parity-advanced (Tier 2/3)**: Semantic search/similar (pgvector), real-time
  enrichment progress, batch ops, screenshots/scrapers, platform-specific cards —
  in every variant where the stack supports it.
- **ux-step-feedback**: A shared contract for GSAP-driven discrete step states on
  every mutating action, with a reference state machine each variant implements
  idiomatically.
- **canvas-webgl-graph**: A 2D canvas engine, a WebGL layer, and a force-directed
  knowledge graph in every variant.
- **comparison-harness**: The coordinator's parity matrix, per-variant scorecard,
  and a script to launch all variants on distinct ports for side-by-side review.

## Impact
- **New repos**: `redwood-mymind-clone-web` (real Redwood), `mymind-showcase`
  (this coordinator), private remotes for nuxt/laravel/redwood/showcase.
- **Renamed**: `redwood-mymind-clone-web` (Laravel) → `laravel-mymind-clone-web`.
  Its old `redwood-*` remote (deprecated Laravel history) is preserved as a
  legacy remote; a new private `laravel-*` remote becomes origin.
- **Untouched**: `mymind-clone-web` (Next.js canonical, live remote).
- **Shared schema**: `supabase/schema.sql` copied verbatim into each variant.
- **Affected specs (this coordinator)**: 7 new capabilities (see `specs/`).
- **Ports**: Next.js 3737 · Nuxt 3838 · Laravel 8000 (Vite 5173) · Redwood 5173/8910.

## Non-Goals
- Not replicating exotic framework-agnostic plumbing 1:1 where it adds no
  comparison value (e.g., the iOS share extension, browser extension, DSPy
  microservice are optional per-variant, not parity-blocking).
- Not force-overwriting any existing remote history.

## Risks & Mitigations
- **Remote name collision**: GitHub `redwood-mymind-clone-web` already holds
  Laravel history. Mitigation: new Redwood pushes to `redwoodjs-mymind-clone-web`
  (or repurpose only after explicit confirm); never force-push existing history.
- **Schema drift**: variants diverging on the data model. Mitigation: single
  `schema.sql` source, copied; coordinator verifies checksums.
- **Scope**: Tier-3 across four repos is multi-session. Mitigation: tasks are
  ordered to deliver a demoable Tier-1 + UX contract per variant first, then
  layer advanced features; progress is committed frequently.
