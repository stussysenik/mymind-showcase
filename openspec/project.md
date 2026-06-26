# Project: MyMind Multi-Framework Showcase

## Purpose
A controlled A/B showcase: build the **same product** — MyMind, a privacy-first
visual knowledge manager — four times, each in a different full-stack framework,
idiomatically. The goal is to *feel* each stack building identical features so we
can pick the best-working version.

## The Four Variants (one git repo each)
| Variant | Repo (local) | Stack | Role |
|---------|--------------|-------|------|
| **Next.js** | `~/Desktop/mymind-clone-web` | Next.js 16 + React 19 (App Router) | Canonical reference (production, live remote) |
| **Laravel** | `~/Desktop/laravel-mymind-clone-web` | Laravel 11 + Inertia + React | Mature backend variant |
| **RedwoodJS** | `~/Desktop/redwood-mymind-clone-web` | RedwoodSDK (React on Vite/RSC) | New build |
| **Nuxt** | `~/Desktop/nuxt-mymind-clone-web` | Nuxt 3 + Vue 3 (Nitro) | New build |

This repo (`mymind-showcase`) is the **coordinator**: it owns the master OpenSpec
program, the feature-parity matrix, env propagation, and the comparison harness.
It is NOT a fifth product variant.

## Canonical Product Definition
- **Visual primacy**: masonry grid, no list-only views.
- **Anti-tool**: zero config, no folder hierarchy.
- **Speed first**: <200ms optimistic save; AI enrichment happens in the background.
- **Privacy default**: Supabase (Postgres + pgvector) with row-level security.

## Shared Data Model (identical across variants)
Postgres + pgvector. `cards` (id, user_id, type, title, content, url, image_url,
embedding vector(1536), metadata jsonb, tags text[], created_at, updated_at,
deleted_at, archived_at) and `spaces` (id, user_id, name, query, is_smart).
Functions: `match_cards`, `store_card_embedding`. Single source of truth:
`mymind-clone-web/supabase/schema.sql`.

## Cross-Cutting UX Contract (every variant MUST implement)
1. **Step-function responsive feedback** — every user action (save, enrich,
   delete, archive, search, embed) emits discrete, animated step states via
   **GSAP** (queued → working → settling → done/error). No silent spinners.
2. **2D canvas engine** — a canvas-based masonry/particle layer (Pixi.js or
   raw canvas) for physics-based card motion.
3. **WebGL** — GPU-accelerated visual layer (effects and/or 3D graph).
4. **Force-directed knowledge graph** — tag-edge graph with 2D-canvas / WebGL
   / 3D renderers, mirroring the Laravel variant's graph.

## Conventions
- AI key: GLM / Zhipu (`ZHIPU_API_KEY`, `ZHIPU_API_BASE`). Supabase + Pinecone
  for vectors. Env propagated per-framework with correct public prefixes.
- Each variant: its own git repo, `main` branch, private remote on
  `github.com/stussysenik/<variant>-mymind-clone-web`.
- Spec-driven: OpenSpec proposal → apply → archive in each repo for its own work;
  this coordinator holds the master program plan.

## Tech Stack (coordinator)
Markdown specs + shell/JS orchestration scripts. No application runtime.
