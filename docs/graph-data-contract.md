# Knowledge Graph Data Contract (shared reference)

Every variant exposes graph data in this exact shape and renders it with three
selectable renderers. Layout: `d3-force`. Renderers: Canvas2D, WebGL (Pixi),
3D (three.js).

## Endpoint
Idiomatic per stack, same response:
- Next.js / Nuxt: `GET /api/graph`
- Laravel: `GET /api/graph/nodes` (+ `/stats`)
- Redwood: server function `getGraph()`

## Response shape
```ts
interface GraphData {
  nodes: Array<{
    id: string;        // card id
    label: string;     // card title (truncated)
    type: CardType;    // drives node color
    tags: string[];
    size: number;      // degree-based radius hint
  }>;
  edges: Array<{
    source: string;    // card id
    target: string;    // card id
    weight: number;    // shared-tag count
  }>;
  stats: {
    total: number;
    byType: Record<string, number>;
    topTags: Array<{ tag: string; count: number }>;
  };
}
```

## Edge rule
Two cards are connected when they share ≥1 tag. `weight` = number of shared tags.
To keep graphs legible, default `minWeight=1` and cap to the top N nodes by
degree (configurable).

## Renderer contract
| Renderer | Lib | Dimension | Fallback |
|----------|-----|-----------|----------|
| canvas2d | raw Canvas2D | 2D | always available |
| webgl | Pixi.js | 2D (GPU) | → canvas2d |
| three | three.js | 3D | → webgl → canvas2d |

Node click → open that card's detail. The renderer toggle is a Settings/graph
preference, mirroring the Laravel variant's `graph_renderer` preference.
