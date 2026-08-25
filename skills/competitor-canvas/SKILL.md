---
name: competitor-canvas
description: Research public competitor product screens, reconstruct evidence-bounded product flows, and create or update a source-traceable zoomable HTML canvas with one row per competitor. Use for competitor UI galleries, Figma-like research boards, screen inventories, video-frame capture, company/page detail drawers, flow diagrams, or visual benchmark boards.
---

# Build Competitor UI Canvas

Create a research artifact that lets a product team inspect real public interfaces, understand each product's workflow, and trace every screen to its source. Preserve the distinction between visible interface evidence, vendor claims, and analyst reconstruction.

## Establish the contract

1. Inspect the repository, prior research, assets, and any existing canvas before proposing a rebuild.
2. Identify the decision this research must change, target workflow or page categories, known competitors, output location, and deadline.
3. Ask no more than three decision-changing questions. Discover locally or proceed with safe, scope-preserving assumptions when possible.
4. Before browsing, send a three-bullet search plan covering sources, evidence capture, and presentation/QA.

Default one row to one company-product scope. If one company exposes multiple products with materially different workflows, either split them into named rows or ask which product is in scope. Do not mix unrelated product screens under a company name.

Read [research-protocol.md](references/research-protocol.md) before collecting evidence. Read [canvas-contract.md](references/canvas-contract.md) before implementing or changing a board.

## Research public interfaces exhaustively

Follow the evidence ladder, search sequence, capture ledger, safety rules, and claim discipline in [research-protocol.md](references/research-protocol.md). Search first-party routes before secondary material, retain the highest-resolution lawful original, and attach a source-specific locator to every screen.

Treat "exhaustive" as exhausting legitimate public routes and documenting gaps, never evading access controls. Before storing or publishing a screen, check personal data and redistribution constraints. Label key claims `Fact`, `Inference`, or `Assumption`; keep explicit `Gaps` and `Do not invent` lists.

## Reconstruct product flows carefully

Build a compact flow for every competitor from captured screens.

- Mark a node or link `observed` only when a public continuous demo, tutorial, or documentation sequence shows it.
- Mark ordering across disconnected screens `reconstructed`; explain its basis and confidence.
- Mark retired product paths `historical` and separate them from current products.
- Leave unsupported transitions as gaps. Do not turn a collection into a falsely continuous workflow.
- Connect each supported flow node to its strongest screenshot.

Summarize what the company does, relevant product, target user, why it belongs in the board, its evidence boundary, and one most relevant public product source. Clicking a company name opens this profile.

## Build a quiet research canvas

Prefer one offline-capable HTML artifact that runs from `file://` without a server or third-party runtime. Reuse an existing board when its visual language and interaction model fit.

The default canvas is intentionally quieter than a dashboard:

- no persistent top bar;
- no generic search, workflow filters, zoom buttons, percentage readout, or numbered process badges unless the user explicitly asks for them;
- one horizontal row per competitor with stable product/page deep links;
- drag or ordinary wheel to pan, pointer-centered Ctrl/Command-wheel or pinch zoom, double-click to focus, and a minimap;
- adaptive images: thumbnails for overview and originals for selected or visibly enlarged cards;
- a page detail drawer with title, original preview, one inline source link immediately below the image, purpose, flow position, evidence, and limits;
- a company profile drawer with description, relevant product/users, research relevance, boundary, flow entry, and one primary product-source link;
- genuinely collapsible left directory and right inspector: closing either panel releases its layout width, while a clear icon restores the directory;
- a visible per-product flow strip plus expanded flow diagram with nodes that jump to screenshots;
- an icon-only fullscreen action on each screenshot card with an accessible label; do not use a visible `放大` text button;
- a high-resolution lightbox and disclosure when the public original is low resolution;
- keyboard, narrow-screen, touch-target, reduced-motion, and accessible-name support.

Use only a few meaningful company-level category labels, such as `synthetic respondents`, `concept testing`, or `conjoint`. Explain the product in natural language; do not encode the research as a wall of chips.

Generate thumbnails with [make_thumbnails.sh](scripts/make_thumbnails.sh) for large asset sets. Never upscale originals and never replace evidence with generated redraws.

Escape all source-derived text before inserting it into HTML. External links use `https`, `target="_blank"`, and `rel="noopener noreferrer"`. Run public source repositories only in a disposable, credential-free directory after inspecting their license and install scripts; local execution never proves hosted-product behavior.

## Validate before handoff

1. Validate counts, unique IDs, paths, source links, current/historical labels, and broken images.
2. Parse JavaScript and inspect the browser console.
3. Test pan, wheel/pinch zoom, minimap, company profile, page details, flow nodes, deep links, lightbox, and both panel collapse/reopen paths.
4. At 100%, 200%, and maximum zoom, confirm visible cards switch to original assets instead of scaling thumbnails.
5. Check desktop and narrow viewports. Closing a desktop panel must expand the canvas instead of leaving an empty rail; close controls must not wrap, the directory must be recoverable, and the single source link must remain reachable.
6. Update the repository module document with capabilities, evidence rules, asset locations, validation, and limitations.

For more than 20 screens, maintain a machine-readable manifest or deterministic embedded data block and validate it against assets and the evidence ledger. Do not silently overwrite dated originals; record source locators, capture dates, and checksums when reproducibility matters.

Do not call the board "complete evidence" because it looks polished. Report separately what is captured, reconstructed, historical, and unavailable.

## Return a stable handoff

Lead with artifact links and concrete changes. Then report coverage, evidence mix, verification, gaps, and next research priorities.
