# MyMind Multi-Framework Showcase

The **same product** — MyMind, a privacy-first visual knowledge manager — built
four times, each in a different full-stack framework, idiomatically. An A/B to
*feel* each stack under identical requirements and pick the best-working version.

This repo is the **coordinator**: master spec, shared contracts, parity matrix,
and the launch harness. It is not a fifth product.

## The four variants

| Variant | Local repo | Stack | Port | Remote |
|---------|-----------|-------|------|--------|
| **Next.js** | `../mymind-clone-web` | Next.js 16 + React 19 | 3737 | `stussysenik/mymind-clone-web` (canonical) |
| **Laravel** | `../laravel-mymind-clone-web` | Laravel 11 + Inertia + React | 8000 | `stussysenik/laravel-mymind-clone-web` |
| **RedwoodJS** | `../redwood-mymind-clone-web` | RedwoodSDK (React/Vite/RSC) | 5173 | `stussysenik/redwoodjs-mymind-clone-web` |
| **Nuxt** | `../nuxt-mymind-clone-web` | Nuxt 3 + Vue 3 (Nitro) | 3838 | `stussysenik/nuxt-mymind-clone-web` |

All four share one Supabase Postgres + pgvector schema (`supabase/schema.sql`,
byte-identical across repos) and one secret set (propagated per-framework by
`scripts/propagate-env.sh`).

## What makes the comparison fair
Component frameworks stay idiomatic, but three **contracts are identical**:

1. **Data model** — same `cards`/`spaces` schema, same Supabase.
2. **UX step contract** (`docs/ux-step-contract.md`) — every mutating action
   runs the same GSAP-animated state machine
   `idle → queued → working → settling → done/error`. No silent spinners.
3. **Graph data contract** (`docs/graph-data-contract.md`) — `{nodes, edges,
   stats}` rendered by three swappable renderers (2D Canvas, WebGL, 3D).

Plus a 2D-canvas engine and a WebGL layer in every variant.

## Compare them side by side
```bash
./scripts/launch-all.sh        # starts each installed variant on its port
```
Then open 3737 / 3838 / 8000 / 5173. The script skips variants whose deps
aren't installed.

## Status
See `PARITY.md` for the live feature matrix and `BUILD-LOG.md` for the
resumable build journal. Master plan: `openspec/changes/bootstrap-multiframework-showcase/`.

## Provisioning a fresh variant
```bash
./scripts/propagate-env.sh     # writes per-framework env from the canonical
# cp supabase/schema.sql into the variant; run it in Supabase SQL editor
```
