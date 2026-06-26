# UX Step-Feedback Contract (shared reference)

Every mutating action in every variant implements this **same** state machine,
animated with **GSAP**. The component framework differs per variant; the *feel*
must not.

## State machine

```
idle ──trigger──▶ queued ──▶ working ──▶ settling ──▶ done ──(1.2s)──▶ idle
                                  │
                                  └────────────────▶ error ──(dismiss)──▶ idle
```

| State | Meaning | Visual | Timing budget |
|-------|---------|--------|---------------|
| `idle` | nothing happening | neutral | — |
| `queued` | action accepted, optimistic update applied | subtle pulse in | ≤100ms to appear |
| `working` | real backend call in flight | progress shimmer / indeterminate bar that *moves* | duration = real work |
| `settling` | response received, reconciling | GSAP ease-out, color shift toward success | 250–400ms |
| `done` | success | green pulse + checkmark, then fade | hold 1.2s → idle |
| `error` | failure | red shake (GSAP), message persists | until dismissed |

## Sub-steps (when real-time progress is available)
During `working`, long actions (enrichment) may emit ordered sub-steps that the
bar advances through discretely:

```
scraping → classifying → embedding → screenshotting → complete
```

Each sub-step is a discrete GSAP tween of the progress indicator (a *step
function*, not a smooth indeterminate spinner).

## Canonical timings (GSAP)
```js
const STEP = {
  queuedIn:   { duration: 0.12, ease: 'power2.out' },
  working:    { /* driven by real progress; shimmer loop 0.9s linear */ },
  settling:   { duration: 0.35, ease: 'power3.out' },
  donePulse:  { duration: 0.25, ease: 'back.out(2)' },
  doneHold:   1200, // ms before returning to idle
  errorShake: { duration: 0.4, ease: 'elastic.out(1,0.4)', keyframes: { x: [0,-6,6,-4,4,0] } },
};
```

## Actions that MUST use this contract
`save`, `enrich`, `delete`, `archive`, `unarchive`, `restore`, `search`,
`embed/similar`, `create-space`, `move-to-space`.

## Per-variant implementation surface
- **Nuxt**: composable `useStepFeedback()` returning reactive `state` +
  `run(promise, {subSteps})`; `<StepBadge>` component animates via `gsap`.
- **Redwood / Next.js / Laravel (React)**: hook `useStepFeedback()` +
  `<StepBadge>` using `gsap` (via `@gsap/react useGSAP`).

All four expose the **same** function signature:
`run(asyncFn, { optimistic?, subSteps? }) => Promise<Result>` so wiring reads
identically across repos.
