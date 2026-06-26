# Design — Multi-Framework Showcase Bootstrap

## Context
Four variants, one product. The hard problems are not the features (the Next.js
canonical already proves them) but: (a) clean repo isolation without destroying
history, (b) making four different stacks express one identical UX contract, and
(c) sequencing Tier-3 across four repos so each becomes demoable early.

## Repo & Remote Decisions
- **Next.js** `mymind-clone-web`: untouched. Live remote stays.
- **Laravel**: folder renamed `redwood-mymind-clone-web` → `laravel-mymind-clone-web`
  (history preserved). New private remote `stussysenik/laravel-mymind-clone-web`
  becomes `origin`; the old `redwood-*` remote is retained as `legacy`.
- **RedwoodJS**: new RedwoodSDK app at `redwood-mymind-clone-web` (name freed by
  the rename). Remote name collision with the existing deprecated `redwood-*`
  GitHub repo is avoided by pushing the new Redwood to
  `stussysenik/redwoodjs-mymind-clone-web` (no force-push of existing history).
- **Coordinator** `mymind-showcase`: private remote `stussysenik/mymind-showcase`.

Rationale: never rewrite published history. Folder names should tell the truth.
RedwoodSDK (React/Vite/RSC, pnpm) is chosen over Redwood "classic" because no
`yarn` is installed and RedwoodSDK is the current direction of the project.

## The UX Step Contract (the heart of the showcase)
A single reference state machine, implemented idiomatically per stack:

```
states: idle → queued → working → settling → done
                              ↘ error
timing budget:
  - idle→queued/working visible ≤100ms (optimistic)
  - working: real async work
  - settling: GSAP ease-out, ~250-400ms
  - done: success pulse, auto-return to idle after ~1.2s
  - error: shake + persistent until dismissed
```

- **Animation**: GSAP timelines everywhere (`gsap`, `@gsap/react` for React
  variants; direct `gsap` calls in Vue via a composable). This guarantees the
  *feel* is identical even though the component frameworks differ.
- **Transport**: the `working` phase maps to the variant's real backend call.
  Real-time enrichment progress (Tier 2) feeds intermediate sub-steps when
  available (Supabase Realtime for Next.js/Nuxt, SSE for Laravel/Redwood).

## Canvas / WebGL / Graph Strategy
Reuse proven libraries to keep variants comparable:
- **2D canvas**: Pixi.js (Laravel already uses it) for the graph's 2D renderer
  and an optional ambient particle layer on the grid.
- **WebGL**: Pixi's WebGL backend for effects; `three.js` for the 3D graph.
- **Graph**: `d3-force` for layout; render via canvas2d / Pixi(WebGL) / three(3D).
  Data contract identical across variants: `{nodes, edges, stats}`.

This means each variant ships the same three-renderer graph the Laravel app
already has, plus a canvas/WebGL ambient layer on the grid.

## Sequencing (per variant: demoable early, then deepen)
1. Isolation + env + schema + skeleton (repo runs, talks to Supabase).
2. Tier-1 core (save/grid/detail/search/trash/spaces/serendipity/auth).
3. UX step contract wired into every mutation (the differentiator).
4. Graph (2D→WebGL→3D) + canvas/WebGL ambient layer.
5. Tier-2/3 advanced (semantic, realtime, scrape/screenshot, platform cards).

Next.js is already at 4–5; Laravel at ~4 (has graph); Nuxt at 1; Redwood at 0.
So the critical path is **Redwood from 0** and **Nuxt 1→5**, while Laravel and
Next.js get the unified UX step contract retrofitted.

## Trade-offs
- **Idiomatic vs. identical**: we keep component frameworks idiomatic but force
  the *contracts* (data model, UX steps, graph data shape) identical. This is
  what makes the A/B meaningful.
- **RedwoodSDK risk**: newest, least battle-tested. Accepted because it is the
  genuine "Redwood" the showcase needs and aligns with current project direction.
- **Overnight realism**: full Tier-3 ×4 is multi-session. The sequencing
  guarantees that whenever work stops, each touched variant is in a demoable
  state and `BUILD-LOG.md` records the resume point.
