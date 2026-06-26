# Parity — Core (Tier 1)

## ADDED Requirements

### Requirement: Every variant implements the core MyMind feature set
Each variant SHALL implement the Tier-1 feature set so the product feels
identical across stacks.

#### Scenario: Optimistic save with background enrichment
- **WHEN** a user saves a URL or note in any variant
- **THEN** the card appears in the grid in <200ms (optimistic)
- **AND** AI enrichment (title, tags, summary via GLM/Zhipu) completes in the
  background and updates the card in place

#### Scenario: Masonry grid with type/tag filtering
- **WHEN** the home screen renders
- **THEN** cards display in a responsive masonry grid
- **AND** the user can filter by card type and by tag

#### Scenario: Card detail with inline edit and notes
- **WHEN** a user opens a card
- **THEN** they can view full detail, edit title/tags, and add a note that
  auto-saves

#### Scenario: Trash and archive lifecycle
- **WHEN** a user deletes or archives a card
- **THEN** it moves to trash (`deleted_at`) or archive (`archived_at`)
  respectively
- **AND** can be restored

#### Scenario: Spaces, serendipity, search, settings, auth, guest
- **WHEN** the variant is complete
- **THEN** it provides tag-based Spaces, a Serendipity random-resurfacing view,
  full-text search, a Settings/theme screen, email auth (login/signup), and a
  read-only guest mode
