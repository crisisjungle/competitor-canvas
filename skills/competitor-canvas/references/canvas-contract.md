# Zoomable competitor UI canvas contract

## Artifact shape

The default deliverable is one offline-capable HTML file, a local asset directory, and a Markdown evidence ledger. One row represents one clearly named company-product scope. Split materially different products into separate rows. The board is a research navigator, not a competitor-product recreation.

## Suggested data model

```js
{
  id,
  name,
  companySummary,
  categories,
  relevantProduct,
  targetUsers,
  researchRelevance,
  grade,
  status,
  note,
  boundary,
  flowConfidence,
  flowNote,
  flow: {
    nodes: [
      { id, label, pageSlug, evidence: "observed" | "reconstructed" | "historical" | "gap" }
    ],
    edges: [
      { from, to, evidence: "observed" | "reconstructed" | "historical" | "gap", sourceKeys }
    ]
  },
  sources: { sourceKey: url },
  primarySourceKey,
  pages: [
    { file, title, sourceKey, evidenceType, sourceLocator, task, proves, doesNotProve }
  ]
}
```

Keep product, node, edge, and page IDs stable across refreshes so deep links survive incremental research. A strictly linear flow may derive edges from adjacent nodes only when the edge status and basis are explicit; branching and loops require an edge list.

## Visual hierarchy

Default to a quiet, canvas-first composition:

- no persistent top bar;
- no generic search, filters, zoom buttons, scale percentage, or numbered process chips;
- product directory, canvas, minimap, and one reusable detail drawer;
- collapsible directory and inspector columns that return their full width to the canvas;
- natural-language explanations with only a few meaningful product-category labels.

Add navigation or filters only when the user asks or the content scale makes them necessary, and derive semantics from the current research rather than a previous project's workflow.

## Image-quality contract

- Keep originals untouched.
- Create thumbnails for overview performance; do not overwrite originals.
- Render thumbnails only while on-screen demand is near thumbnail resolution.
- Swap selected or visibly enlarged cards to originals.
- Never upscale or sharpen a small public original and present it as recovered detail. State when the source itself is low resolution.
- Detail drawer and lightbox use originals by default.

```js
const demandedPixels = cardCssWidth * canvasScale * window.devicePixelRatio;
const needsOriginal = selected || demandedPixels > thumbnailPixelWidth * 0.9;
```

Only upgrade visible or near-visible cards. Once upgraded, keep the original during the session to avoid flicker.

## Company profile behavior

Clicking a company name in the directory or row label opens the right drawer in `company` mode. Show:

1. what the company and relevant product do;
2. target users or use cases supported by public sources;
3. why it is relevant to this research;
4. evidence grade, current/historical status, and boundary;
5. compact flow;
6. exactly one inline link to the most relevant product source.

Do not add a homepage link, source list, copy-link, locate-row, or other bottom action cluster. The selected product source should be specific enough to support the company profile and flow shown.

## Page detail behavior

Clicking a screenshot opens `page` mode. Show its title, original preview, task, workflow position, evidence type, source locator, and boundary. Put exactly one inline `查看来源` link immediately below the preview image. The image itself opens the high-resolution lightbox.

Do not add a bottom action cluster or duplicate links for original, homepage, evidence ledger, card location, or deep-link copy. The lightbox also keeps only one source link; previous, next, and close remain viewing controls rather than research links.

Use a single `×` close glyph or a sufficiently wide label. It must never wrap vertically.

## Panel-state contract

- On desktop, the left directory has an icon-only collapse control. Once collapsed, remove its grid column and show a 44 px hamburger/sidebar icon on the canvas to restore it.
- Closing the right inspector removes the entire inspector column. Never leave a blank panel shell or fixed-width gutter after the close action.
- When CSS Grid powers the shell, explicitly pin the canvas viewport to the middle column. Hiding a sibling must not let grid auto-placement move the viewport into a zero-width collapsed column. Override that placement to column 1 in the single-column narrow layout.
- Opening a company or page restores the inspector automatically. The selected object and deep link remain valid only while the inspector content is active.
- On narrow screens, keep both panels as overlays. The scrim and Escape close the active overlay; they must not strand an invisible panel above the canvas.
- Keep desktop collapsed state and narrow overlay state separate, for example `sidebar-collapsed` / `inspector-collapsed` versus `nav-open` / `inspector-open`.
- After every transition, update `aria-hidden` and `aria-expanded`, and verify that the canvas viewport's computed width changes on desktop.

Each screenshot card uses an icon-only four-corner fullscreen control with a specific accessible label such as `全屏查看 <product>, <page>`. Do not render a visible `放大` text button.

## Flow diagram behavior

- Show a compact strip above each screenshot row.
- Use semantic buttons for nodes and visible connectors.
- Clicking a supported node focuses its screenshot and opens page details.
- A gap node is disabled or distinct.
- Provide an expanded dialog for long labels and confidence notes.
- Distinguish observed, reconstructed, and historical states in text and styling.

## Interaction and accessibility

- Mouse or touch drag pans.
- Ctrl/Command-wheel and pinch zoom around the pointer midpoint.
- Double-click a card to focus; double-click empty canvas may fit all.
- Buttons have accessible names; dialogs have titles; focus stays visible.
- Mobile drawers use 44 px touch targets.
- Honor reduced motion and keep `file://` console clean.
- Escape all source-derived text before HTML insertion and add `rel="noopener noreferrer"` to new-tab external links.

## Acceptance checklist

- Counts match the ledger and IDs are unique.
- Every card has an original, thumbnail, and source.
- At 200% zoom, visible cards load original assets.
- Company and page drawer modes are distinct and reachable.
- Every supported flow node reaches the intended page.
- Hash links restore intended page or company.
- Desktop and narrow controls remain usable.
- Desktop left and right panels each close and reopen correctly; closing either panel increases the canvas viewport width and leaves no empty rail.
- Screenshot cards use the fullscreen icon, have an accessible name, and contain no visible `放大` action text.
- Each page drawer has exactly one source link below the image; each company drawer has exactly one primary product-source link and no homepage/source list.
- Sources, status, and inference boundaries remain visible.
- Internal-only, redacted, and distributable assets are distinguishable; no personal or customer data leaks into the board.
