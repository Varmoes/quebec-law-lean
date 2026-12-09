# Plan for formalizing Québec law in Lean 4

Build a **versioned, source-linked model of Québec law**. The first release should answer a narrow legal question on a specified date, show which provisions support the answer, and identify any facts or interpretations that could change it. Use that release to measure the work before committing to a schedule for province-wide coverage.

## 1. Define what “all Québec law” covers

Build a coverage register with separate inventories for Québec statutes and regulations, municipal bylaws, applicable federal and constitutional rules, and case law. Start with current Québec statutes and regulations published by LégisQuébec. Add historical versions and other sources first where they affect the areas being modeled.

Track coverage at the provision level in the [coverage wiki](coverage/README.md). A provision can be indexed, modeled, tested, and legally reviewed. These are separate milestones. Record repeals, unproclaimed provisions, transitional rules, and known gaps in the register. For case law, start with decisions that affect the interpretation of modeled provisions. Record the court, citation, proposition, and scope of each interpretation.

## 2. Build a small shared foundation in Lean 4

| Layer | What to build |
|---|---|
| Sources | Stable provision IDs, official French and English text where available, source links, amendment history, and effective dates. Keep source snapshots separate from the Lean interpretation so an amendment can be reviewed as a diff. |
| Facts and time | Typed dates, events, parties, and jurisdictions. Represent disputed and missing facts explicitly. Keep the date of the event separate from the date used to select a version of the law. |
| Legal rules | Use ordinary Lean definitions and propositions for conditions, obligations, exceptions, and consequences. Add executable decision procedures where the required facts can be supplied and the rule is determinate. |
| Interpretation | Name and cite interpretive assumptions. Where supported interpretations differ, let the caller select an interpretation or see how the outcome changes across them. Encode priority rules only where their legal basis and scope are specified. |
| Results | Return the conclusion, applied provisions and versions, material assumptions, and missing facts. Where a rule leaves discretion to a court or official, represent the available outcomes and relevant criteria. |

Start with ordinary Lean definitions. Introduce a domain-specific language after multiple areas reveal the same patterns. Require each executable rule to have a theorem connecting it to the proposition it implements. Lean can verify that connection. Legal review establishes whether the proposition faithfully represents the source.

## 3. Pilot one complete question

Start with **which notice deadline applies to a residential lease rent increase or modification, given the lease type and relevant dates**. This is narrow enough to review end to end and exercises features that recur elsewhere. It involves date calculations, cross-references, exceptions, and facts that may be missing or disputed.

Ship the pilot with a provision inventory, source snapshots, Lean definitions, an executable query, and examples reviewed by a Québec jurist. Include cases at the deadline boundary, cases with missing facts, and a case where selecting a different version of the law changes the result. Treat the pilot as complete when a reviewer can trace each result to the source and reproduce it from a pinned repository revision.

## 4. Expand by dependencies and maintain each release

- **Inventory and pilot.** Establish a baseline date, pin the Lean toolchain, and build the residential lease query. Measure the effort separately for source ingestion, formalization, and legal review.
- **Adjacent rules.** Extend into lease renewal, repossession, and related procedures. Add the relevant regulations and decisions as dependencies arise. Use the second area to see which parts of the shared foundation are reusable.
- **Parallel subject areas.** Assign maintainers and legal reviewers by domain. Prioritize provisions by their dependencies and practical use. Publish the coverage register with each release so users can see where they can rely on a reviewed model and where work is still pending.
- **Ongoing updates.** Detect source changes, identify affected rules and examples, and route semantic changes for legal review. Keep historical releases reproducible and publish the date through which each domain was checked.

The first milestone is **one reviewed, reproducible legal query with a versioned source trail**. Starting with provincial legislation and a residential lease pilot gives the project a concrete basis for estimating the next domain and deciding where automation will save the most review time.
