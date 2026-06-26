# UX — Step-Function Responsive Feedback

## ADDED Requirements

### Requirement: Every mutating action emits animated discrete step states
Each variant SHALL give responsive, iterative, animated feedback for every
mutating user action using a shared step state machine, animated with GSAP. No
mutating action may show only an indefinite spinner.

#### Scenario: Save action steps
- **WHEN** a user saves a card
- **THEN** the UI transitions through discrete, GSAP-animated steps
  `queued → working → settling → done` (or `→ error`)
- **AND** each transition is visually distinct (not a single spinner)

#### Scenario: Enrichment, delete, archive, search, embed all step
- **WHEN** any of enrich, delete, archive, search, or embed runs
- **THEN** the same `queued → working → settling → done/error` step contract is
  rendered with GSAP timelines

#### Scenario: Shared reference state machine
- **WHEN** a variant implements step feedback
- **THEN** it follows the coordinator's reference state machine definition
  (the canonical step names, ordering, and timing budget) so the feedback feels
  identical across variants
- **AND** the implementation is idiomatic to the stack (Vue transitions + GSAP,
  React + GSAP, etc.)

### Requirement: Timing budget
Step feedback SHALL be perceptually immediate.

#### Scenario: First step within one frame budget
- **WHEN** a user triggers an action
- **THEN** the `queued`/`working` step is visible within ~100ms
- **AND** GSAP eases between steps rather than snapping
