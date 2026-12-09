# Québec law formalization coverage

Updated December 9, 2026. This register reports the work recorded in this repository. The [provincial instrument inventory](inventory/README.md) contains 1,004 statutes and 492 regulations from the December 8, 2026 Données Québec export. These are instrument counts. The provision-level counts below measure formalization progress. A province-wide completion percentage is unavailable.

## Status criteria

| Milestone | Evidence required |
|---|---|
| Indexed | Stable provision identifier and primary source link. |
| Version pinned | Official text for the applicable version is archived or reproducibly identified, with effective dates and any transition rules that affect the model. |
| Modeled | Lean definitions encode the stated scope and document inputs, assumptions, and gaps. |
| Mechanically verified | The pinned Lean toolchain compiles the model, checks theorems for the stated properties, and checks examples for applicable branches and boundaries. |
| Legally reviewed | A Québec jurist reviews the encoded interpretation, edge cases, and version applicability, with the review recorded. |
| Complete for scope | All preceding milestones are met for the declared scope. Any residual scope is tracked separately. |

## Current counts

| Measure | Count |
|---|---:|
| Provisions indexed individually | 3,524 |
| Provisions with a pinned official version | 0 |
| Provisions with a partial Lean model | 1 |
| Provisions with a mechanically verified partial model | 1 |
| Provisions with recorded legal review | 0 |
| Provisions complete for declared scope | 0 |

## Civil Code of Québec

The [article inventory](inventory/2026-12-08/ccq-1991-articles.csv) covers all ten books in the December 8, 2026 export. Indexing confirms that the article has a source identifier and link. The table below tracks the article with a Lean model.

| Provision | Scope | Index | Version | Model | Mechanical checks | Legal review | Overall |
|---|---|---|---|---|---|---|---|
| CCQ-1991, art. 1942 | Lessor's notice period for a proposed rent increase or other lease modification. Covers selection of the relative window, checking a supplied lead time, and provisional calendar-date bounds. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

### Article 1942 branch coverage

| Lease classification | Reference event | Inclusive lead time | Lean evidence |
|---|---|---|---|
| Fixed term of at least 12 months, other than a room | Lease expiry | 3–6 calendar months | Selector example |
| Fixed term under 12 months, other than a room | Lease expiry | 1–2 calendar months | Selector example |
| Indeterminate term, other than a room | Proposed modification | 1–2 calendar months | Selector example |
| Room lease with a fixed term | Lease expiry | 10–20 days | Selector examples on both sides of the 12-month cutoff |
| Room lease with an indeterminate term | Proposed modification | 10–20 days | Selector example |
| Room classification missing | Pending fact | — | Missing-fact example |
| Lease term classification missing | Pending fact | — | Missing-fact example |

The model accepts an already classified lease for which article 1942 applies. The Boolean lead-time check is proved equivalent to the inclusive interval proposition for every window. Sample checks cover 9, 10, 20, and 21 days and a negative lead time. `lake build` compiles the model, theorem, and examples with Lean 4.19.0. [Model](QuebecLaw/ResidentialLease/Notice.lean) · [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

The Tribunal administratif du logement's table confirmed the windows and reference events on December 9, 2026. The bilingual article text in the December 8 statutes archive confirms the numerical bounds in all categories and the expiry reference for fixed terms. For indeterminate leases, the model uses the Tribunal’s proposed-modification reference event. The amendment history, effective interval, and transitional applicability still need verification. [Archive provenance](inventory/README.md#civil-code-of-québec-article-inventory) · [Civil Code, art. 1942](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1942) · [Tribunal notice periods](https://www.tal.gouv.qc.ca/en/renewal-of-the-lease-and-fixing-of-rent/changing-a-condition-of-the-lease#table)

### Calendar-date calculation

The date query selects lease expiry or proposed modification from supplied
facts and reports a missing anchor when needed. It subtracts days or calendar
months from that anchor to compute inclusive bounds. The month calculation
uses the corresponding day in the target month or that month's last day
when the day number is absent. This clipping convention and the supplied
anchor date are assumptions awaiting legal review. Lean checks date inclusion
against the inclusive interval proposition and checks examples for leap and
non-leap February, year crossings, both boundary dates and their adjacent
dates, anchor selection, and missing input. [Date model](QuebecLaw/ResidentialLease/NoticeDates.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Open work in the pilot

| Item | Status | Evidence required to close |
|---|---|---|
| Official text and version | In progress | The bilingual source and archive hash are recorded. Verify the effective interval and applicable amendments or transitional provisions. |
| Applicability and lease classification | Pending | Identify governing provisions and encode when the input lease and proposed modification fall under the rule. Check the 12-month classification boundary from concrete lease dates. |
| Date calculation | Provisional implementation verified | Confirm the legal calendar-month computation, which date represents expiry, and any applicable adjustments for holidays or other deadline rules. |
| Notice delivery and validity | Pending | Inventory related provisions and identify which date counts, what constitutes delivery, and which validity questions belong to the query. |
| Historical rules | Pending | Record available versions and applicability. Add a version-sensitive example if the sourced rules differ in a way that changes the result. |
| Legal review | Pending | Record a Québec jurist's review of the statutory interpretation, applicability, and examples. |

## Remaining corpus

| Source area | Inventory status | Known coverage |
|---|---|---|
| Civil Code of Québec, residential leases | Article entries indexed | Article 1942 has a partial model. Mapping related articles to renewal, notice content, and remedies is pending. |
| Civil Code of Québec, other provisions | Article entries indexed | All 3,524 article entries in the export are indexed across the ten books, including residential leases. The preliminary provision and historical versions remain open. |
| Other Québec statutes | Export indexed | The export contains 1,004 statutes in total, including the Civil Code. Reconciliation against the full live listings and inventory of uncodified Acts are pending. |
| Québec regulations | Export indexed | The export contains 492 regulations. Reconciliation against the full live listings is pending. |
| Municipal bylaws | Pending | No municipalities or instruments recorded. |
| Applicable federal and constitutional rules | Pending | No provisions recorded. |
| Case law | Pending | No decisions or interpretive propositions recorded. |

## Maintaining this register

Update this file in the same change as an added or revised rule. Record the provision, version, modeled scope, Lean module, proof and example coverage, and review status. Record the source date and effective interval separately. Add residual work if only part of a provision is implemented, and reconcile the counts when a provision reaches a milestone.
