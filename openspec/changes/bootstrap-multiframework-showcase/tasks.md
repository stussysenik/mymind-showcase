# Tasks — Multi-Framework Showcase Bootstrap

## 1. Coordinator & Repo Isolation
- [x] 1.1 Create `mymind-showcase` coordinator repo with OpenSpec (this repo)
- [x] 1.2 Rename Laravel folder `redwood-mymind-clone-web` → `laravel-mymind-clone-web` (preserve history)
- [x] 1.3 Repoint Laravel `origin` → new private `laravel-mymind-clone-web`; keep old remote as `legacy`
- [x] 1.4 Scaffold real RedwoodSDK app at `redwood-mymind-clone-web` (git init, main)
- [x] 1.5 Create private GitHub remotes for nuxt, laravel, redwood (as `redwoodjs-*`), showcase
- [x] 1.6 Verify Next.js canonical remains untouched (remote + history intact)

## 2. Env Propagation & Schema
- [x] 2.1 Define canonical secret set from Next.js `.env.local` (names only)
- [x] 2.2 Generate `.env`/`.env.local` + `.env.example` per variant with correct prefixes
- [x] 2.3 Copy `supabase/schema.sql` verbatim into each variant; checksum-verify
- [ ] 2.4 Confirm every variant connects to Supabase (smoke query)

## 3. Cross-Cutting UX Contract (shared reference)
- [x] 3.1 Write reference step state machine doc in coordinator (`docs/ux-step-contract.md`)
- [x] 3.2 Nuxt: GSAP composable `useStepFeedback` + visual step component
- [ ] 3.3 Redwood: GSAP `useStepFeedback` hook + step component
- [ ] 3.4 Laravel (React/Inertia): GSAP hook + step component
- [ ] 3.5 Next.js: retrofit GSAP step component onto existing mutations
- [ ] 3.6 Wire step contract into save/enrich/delete/archive/search in each variant

## 4. Nuxt variant (1 → Tier 3)
- [x] 4.1 Card detail modal with inline edit + auto-save notes
- [x] 4.2 Trash + archive lifecycle (UI + endpoints)
- [x] 4.3 Spaces (list/create/show) wired to data
- [x] 4.4 Serendipity view (random + keyboard nav)
- [x] 4.5 Settings/theme + auth (signup) + guest mode
- [x] 4.6 Graph view (d3-force; canvas2d → Pixi WebGL → three 3D)
- [x] 4.7 Canvas/WebGL ambient layer on grid
- [ ] 4.8 Semantic search/similar (pgvector) + realtime enrichment progress
- [ ] 4.9 Scrape + screenshot + platform-specific cards

## 5. Redwood variant (0 → Tier 3)
- [ ] 5.1 App shell, routing, Supabase client, types, schema
- [ ] 5.2 Save (optimistic) + masonry grid + GLM enrichment
- [ ] 5.3 Tier-1 core (detail/search/trash/archive/spaces/serendipity/settings/auth/guest)
- [ ] 5.4 Graph (canvas2d → WebGL → 3D) + canvas/WebGL layer
- [ ] 5.5 Tier-2/3 advanced (semantic, realtime, scrape/screenshot, platform cards)

## 6. Laravel variant (top-up to Tier 3)
- [ ] 6.1 Audit gaps vs parity matrix (guest mode, serendipity polish, platform cards)
- [ ] 6.2 Retrofit unified GSAP step contract
- [ ] 6.3 Add canvas/WebGL ambient layer to feed (already has graph)
- [ ] 6.4 Fill remaining Tier-1/2 gaps (guest mode, screenshots-to-UI, export)

## 7. Next.js canonical (top-up)
- [ ] 7.1 Retrofit unified GSAP step contract onto existing mutations
- [ ] 7.2 Add force-directed graph view (canonical lacks it)
- [ ] 7.3 Confirm canvas/WebGL layer parity (has WebGPU; add WebGL fallback path)

## 8. Comparison Harness
- [x] 8.1 `PARITY.md` matrix (variant × feature, live status)
- [x] 8.2 `scripts/launch-all.sh` — start every variant on its port, skip missing
- [x] 8.3 `BUILD-LOG.md` — append progress each unit for overnight resume
- [x] 8.4 Coordinator README linking all four variants + how to compare

## 9. Validation
- [ ] 9.1 Each variant: typecheck/lint/build passes
- [ ] 9.2 Each variant: boots and serves home + graph locally
- [ ] 9.3 Parity matrix reconciled; scorecard updated
- [ ] 9.4 `openspec validate bootstrap-multiframework-showcase --strict`
