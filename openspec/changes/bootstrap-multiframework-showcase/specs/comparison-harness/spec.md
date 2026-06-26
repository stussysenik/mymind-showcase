# Comparison Harness

## ADDED Requirements

### Requirement: Parity matrix and per-variant scorecard
The coordinator SHALL maintain a living feature-parity matrix and a scorecard
tracking each variant's completion against the parity contract.

#### Scenario: Parity matrix kept current
- **WHEN** a variant gains or loses a parity feature
- **THEN** the coordinator's `PARITY.md` matrix reflects it
- **AND** each variant has a status of complete / partial / missing per feature

### Requirement: One-command side-by-side launch
The coordinator SHALL provide a script to launch every variant on distinct ports
for side-by-side review.

#### Scenario: Launch all variants
- **WHEN** the launch script runs
- **THEN** each available variant starts on its assigned port
  (Next.js 3737, Nuxt 3838, Laravel 8000, Redwood 5173/8910)
- **AND** the script prints the URLs and skips variants whose deps are not
  installed rather than failing the whole run

### Requirement: Overnight build log
The coordinator SHALL record progress so the next session can resume.

#### Scenario: Progress is journaled
- **WHEN** autonomous work completes a unit
- **THEN** an entry is appended to `BUILD-LOG.md` with what changed, per variant,
  and what remains
