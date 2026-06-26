# Parity — Advanced (Tier 2/3)

## ADDED Requirements

### Requirement: Semantic search and similar cards
Each variant SHALL support vector-based semantic search and "similar cards" using
pgvector embeddings.

#### Scenario: Similar cards via embeddings
- **WHEN** a user requests similar cards for a given card
- **THEN** the variant generates/uses a 1536-dim embedding and returns the nearest
  cards by cosine distance via the shared `match_cards` function

### Requirement: Real-time enrichment progress
Each variant SHALL surface live enrichment progress to the client.

#### Scenario: Live progress stream
- **WHEN** a card is being enriched
- **THEN** the client receives discrete stage updates (queued → scraping →
  classifying → embedding → complete/failed) via the stack's idiomatic transport
  (Supabase Realtime, SSE, or polling)

### Requirement: Content acquisition
Each variant SHALL acquire content metadata for saved URLs.

#### Scenario: Scrape and screenshot
- **WHEN** a URL is saved
- **THEN** the variant scrapes title/image/description
- **AND** captures a screenshot when no preview image is available

#### Scenario: Platform-specific rendering
- **WHEN** a card is from a known platform (Twitter/Instagram/YouTube/Reddit/etc.)
- **THEN** the card renders a platform-specific layout with relevant metadata
