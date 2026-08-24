# Public competitor UI research protocol

## Evidence ladder

Use the strongest available class and retain a source-specific locator.

| Level | Evidence | Typical locator | Safe claim |
| --- | --- | --- | --- |
| A | Current official continuous UI, public demo, tutorial, or help flow | URL plus step, anchor, or timecode | This interface and observed sequence are publicly shown |
| A- | Current official edited product or case video | URL plus exact timecode | These states are shown; continuity may be edited |
| B+ | Official marketing visual, paper figure, or isolated screenshot | URL plus section/page | This state or visual model is shown, not a complete workflow |
| B | Official open-source UI run locally | repo URL plus commit and run notes | This commit renders this interface locally, not necessarily the hosted product |
| C | Credible third-party photo, review, or conference recording | URL, publisher, date, timecode | A secondary source shows this screen; current status is unverified |
| H | Historical official UI | URL/archive date and retirement evidence | This was once official; it is not asserted as current |

Grades describe interface evidence, not model quality or business outcomes.

## Search sequence

1. Resolve legal entity, product names, previous names, feature terms, and official domains.
2. Search the official site, docs/help, sitemap, changelog, case studies, PDFs, media endpoints, and public demos.
3. Search official video channels and embedded media. Watch past loading states; capture finished states when they appear.
4. Search public repositories, releases, screenshots, example apps, and commit history.
5. Search credible conference, customer, and press sources only for gaps.
6. Search appropriate non-English terms and historical names.
7. Stop at source saturation or when remaining routes require access evasion. Record searches attempted and the gap.

## Capture ledger

Record these fields for each asset:

```text
asset_id
company_id
product_name
page_name
local_original
local_thumbnail
source_url
source_locator
captured_at
checksum
evidence_class
current_status
distribution_status
visible_task
visible_inputs
visible_state
visible_outputs
workflow_role
proves
does_not_prove
decision_impact
notes
```

Preserve aspect ratio. Prefer direct media or original help-center images over screenshots of scaled browser pages. For video, capture native frames when permitted and record timecodes. Do not use AI upscaling to imply missing detail.

Maintain a company/product selection and exclusion log. Do not select competitors merely because they publish more screenshots. A row with fewer than three useful public screens stays only when strategically required and is marked as an evidence gap rather than padded with irrelevant images.

## Claim discipline

- `Fact`: directly visible or stated in a cited source.
- `Inference`: analyst interpretation linked to facts.
- `Assumption`: unverified premise that could change the result.

Maintain:

- `Gaps`: required screens, flows, or facts not found publicly.
- `Do not invent`: page continuity, current availability, customers, integrations, data access, accuracy, runtime, pricing, deployment, and outcomes.

Vendor claims remain vendor claims. A polished report, animated agent count, or confidence number is not independent validation.

## Flow reconstruction

Assign each node and edge one status:

- `observed`: shown as a continuous sequence in official material;
- `reconstructed`: ordered from isolated screens, information architecture, or domain logic;
- `historical`: supported by retired official UI;
- `gap`: expected transition with no public screen.

The flow caption states its dominant status and confidence. A reconstructed flow is a navigation aid, not proof of a backend pipeline.

## Safety and source handling

Use public, lawful routes only. Do not bypass authentication or payment, defeat technical restrictions, scrape personal data, use leaked credentials, impersonate a customer, or misrepresent research intent. Respect source terms and quotation limits. Store only what is needed for internal interface analysis and keep sources beside assets.

Before capture or distribution, check screens for names, email addresses, account identifiers, customer data, secrets, and licensing restrictions. Mark assets `internal-only`, `redacted`, or `distributable`. Run official public repositories only in disposable credential-free directories after inspecting license, package scripts, and network behavior.
