# Canvas, WebGL & Knowledge Graph

## ADDED Requirements

### Requirement: 2D canvas engine in every variant
Each variant SHALL include a 2D canvas-based visual layer for the card grid or an
ambient effect.

#### Scenario: Canvas layer present
- **WHEN** the home or graph screen renders
- **THEN** a 2D canvas engine (Pixi.js or raw Canvas2D) drives physics-based card
  motion or an ambient particle field
- **AND** it degrades gracefully when canvas is unavailable

### Requirement: WebGL layer in every variant
Each variant SHALL include a GPU-accelerated WebGL layer.

#### Scenario: WebGL effect or renderer present
- **WHEN** the variant runs on a WebGL-capable device
- **THEN** a WebGL layer renders (an effects shader and/or the 3D graph)
- **AND** falls back to the 2D canvas when WebGL is unavailable

### Requirement: Force-directed knowledge graph in every variant
Each variant SHALL provide a force-directed knowledge graph of cards linked by
shared tags, with selectable renderers.

#### Scenario: Tag-edge graph with multiple renderers
- **WHEN** a user opens the graph view
- **THEN** cards are nodes and shared tags create weighted edges
- **AND** the user can switch between a 2D-canvas renderer, a WebGL renderer, and
  a 3D renderer (where the stack supports it)
- **AND** clicking a node opens that card's detail

#### Scenario: Graph data endpoint
- **WHEN** the graph requests data
- **THEN** the variant exposes nodes (cards), edges (tag co-occurrence weights),
  and stats (counts by type, top tags) via an idiomatic endpoint
