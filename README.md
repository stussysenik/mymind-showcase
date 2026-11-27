# mymind-showcase

Four framework builds of one app, held to the same three contracts.

**Reviewed 2026-11-27** · 2026-06-26 → 2026-06-26 · 8 commits

- **What it is** — Coordinator repo: master spec, shared contracts, parity matrix and launch harness
- **Focus** — Framework comparisons that drift because a variant quietly changes the product
- **Learning outcome** — Launch all four builds on their own ports and feel each stack under identical requirements
- **Innovation** — Frozen schema, GSAP step machine and `{nodes, edges, stats}` graph shape make the A/B measure frameworks, not features
- **Build** — one-day build, 8 commits

## Screenshots / evidence

No captured visual surface — this repo coordinates sibling builds; no app capture lives here

## Run

```bash
./scripts/launch-all.sh
./scripts/propagate-env.sh
```

## Details

Variants: Next.js on 3737, Nuxt on 3838, Laravel on 8000, RedwoodSDK on 5173. The launcher skips variants without installed dependencies.
