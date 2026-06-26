# Build Log (overnight, resumable)

Newest first. Each entry: what changed, per variant, what remains.

---

## Session 1 — bootstrap (2026-06-26, overnight)

### Done
- **Coordinator** `mymind-showcase` created + OpenSpec master proposal
  `bootstrap-multiframework-showcase` (validates `--strict`, 7 capabilities).
- **Repo isolation (Phase 1):**
  - Laravel folder `redwood-mymind-clone-web` → `laravel-mymind-clone-web`
    (history preserved; old remote kept as `legacy`; new private origin
    `stussysenik/laravel-mymind-clone-web`; `main` pushed).
  - Real **RedwoodSDK v1.4.1** app scaffolded at `redwood-mymind-clone-web`
    (private origin `stussysenik/redwoodjs-mymind-clone-web`; `main` pushed).
  - Nuxt + coordinator private remotes created and pushed.
  - Next.js canonical untouched (remote + history intact).
- **Env + schema (Phase 2):**
  - `scripts/propagate-env.sh` writes per-framework env (Nuxt/Redwood/Laravel)
    from canonical `.env.local`; no secrets printed; `.env` gitignored.
  - `supabase/schema.sql` copied verbatim into all variants — MD5 identical
    (`407fa8aaa7c3787b5a06b39cbd82b8af`).
- **Coordinator harness:** `PARITY.md`, `docs/ux-step-contract.md`,
  `docs/graph-data-contract.md`, `scripts/launch-all.sh`.

### Next (critical path)
1. Nuxt: `useStepFeedback` (GSAP) + wire into mutations; finish Tier-1
   (detail/edit, trash/archive, spaces, serendipity, settings, guest).
2. Nuxt: graph view (d3-force → canvas2d/Pixi/three) + canvas/WebGL layer.
3. Redwood: Supabase wiring → save + grid + enrichment → Tier-1 → graph.
4. Laravel + Next.js: retrofit GSAP step contract; Next.js add graph.
5. Advanced: semantic/similar, realtime progress, scrape/screenshot.

### Resume point
Start at Nuxt `useStepFeedback` composable + StepBadge, then Nuxt Tier-1 gaps.

---

## Session 1 — update 2 (Nuxt reference complete; 3 agents parallel)

### Done
- **Nuxt variant = completed reference** (build verified, booted against real
  Supabase): GSAP step contract on every mutation (`useStepFeedback` + StepBadge
  with enrichment sub-steps); 3-renderer knowledge graph (canvas2d/Pixi-WebGL/
  three-3D) off `/api/graph`; ambient 2D-canvas particle layer on grid; Tier-1
  (card detail+edit+notes, serendipity w/ keyboard, settings, trash restore,
  spaces, search, save+optimistic, trash/archive). Pushed to origin/main.
- **Coordinator**: README, PARITY matrix (Nuxt complete), launch-all, contracts.

### In flight (background agents)
- **Redwood** (on `main`): full Tier-1 build — Supabase wiring, save+grid+GLM,
  step contract (React port), canvas2d graph. Verify build/boot.
- **Next.js** (branch `feat/graph-and-step-feedback`): add force-directed graph
  (3 renderers) + GSAP step badge retrofit on save/delete. Branch-only, additive.
- **Laravel** (branch `feat/gsap-step-feedback`): retrofit GSAP step contract +
  global StepBadge, wired into save/delete. (Already has graph + SSE.)

### Next after agents report
1. Reconcile each agent's verification; update PARITY.
2. Nuxt Tier-2 (blocked on embedding key for semantic; realtime progress doable).
3. Merge Next.js/Laravel branches after review (do NOT auto-merge to main).

---

## Session 1 — FINAL (all four variants carry the showcase trifecta)

### Delivered & build-verified
- **Foundation 100%**: 4 isolated repos + private remotes, byte-identical schema,
  env propagated, OpenSpec master proposal (validates --strict).
- **Nuxt** (`main`): full reference — step feedback, 3-renderer graph, ambient
  canvas, Tier-1. ✅ build + live Supabase boot.
- **Redwood** (`main`): Tier-1 from zero — save/grid/GLM/search, step feedback,
  canvas2d graph. ✅ build + dev boot + API round-trip. RedwoodSDK env via
  `.dev.vars` + `cloudflare:workers` binding; CSP relaxed for thumbnails.
- **Laravel** (branch `feat/gsap-step-feedback`): GSAP step contract on 5
  mutations + global StepBadge. ✅ vite build. (Already had graph + SSE.)
- **Next.js** (branch `feat/graph-and-step-feedback`): force-directed graph
  (canvas2d/WebGL/three) + GSAP step contract. ✅ tsc/eslint/build. `main` untouched.

### Open work (next session)
- Merge the two review branches into their mains after human review.
- Redwood: wire pixi/three graph renderers, card detail/archive/trash UI.
- Nuxt/all: Tier-2 — semantic/similar (needs a 1536-dim embedding key; current
  ZHIPU embedding dims don't match the schema), realtime enrichment sub-steps,
  scrape/screenshot, platform-specific cards.
- Nuxt: real auth wired to per-user data (currently server scopes to 'demo-user').

### Working-dir note
`mymind-clone-web` and `laravel-mymind-clone-web` are checked out on their feature
branches (work is pushed + safe). `git checkout main` to return either to mainline.
