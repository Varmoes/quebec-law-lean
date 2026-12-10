# Regulation respecting phased retirement

[Chapter coverage](README.md) · [Regulation inventory](regulations.md) · [Lean models](../../QuebecLaw/QuebecPensionPlan/PhasedRetirement.lean) · [Checked examples](../../QuebecLaw/QuebecPensionPlan/PhasedRetirementExamples.lean)

The official regulation export contains five numbered entries in each edition, both dated September 1, 2012. Four provisions have partial Lean models, and section 5 is omitted in both editions. The models require verification of applicability to the facts and relevant date. [French regulation](https://www.legisquebec.gouv.qc.ca/fr/document/rc/R-9,%20r.%203) · [English regulation](https://www.legisquebec.gouv.qc.ca/en/document/cr/R-9,%20r.%203)

The editions differ on section 1(2). The French archive allows a change of employer with the new employer’s consent and cites D. 1680-97. The English archive states the same-employer requirement without that exception and also cites O.C. 1104-99, s. 1. The Lean model requires the user to establish the applicable employer rule before applying either alternative. Original order and current consolidation reconciliation remain open.

| Provision | Status | Modeled scope or archival disposition | Publisher date FR / EN | XML identifiers FR / EN | Remaining work |
|---|---|---|---|---|---|
| R-9, r. 3, s. 1 | Partial | Québec residence, annual tax return filing, employer continuity with edition-specific consent rule, 40% of aggregate remuneration floor and section 42 Basic Exemption floor. | `20120901` / `20120901` | `158021` / `158015` | Independently verify applicable employer criterion, tax residency, earnings period and section 195.1 requirements. |
| R-9, r. 3, s. 2 | Partial | Presence of the required employee and employer particulars, pay period, four per-period details and agreement start and end dates. | `20120901` / `20120901` | `158022` / `158016` | Dating, completeness across actual payroll records and validity of details remain external. |
| R-9, r. 3, s. 3 | Partial | Notice duty for a change to section 1 conditions or section 2 information. Either employee or employer may notify the Régie as named in the archived text. | `20120901` / `20120901` | `158023` / `158017` | Actual recipient in the applicable edition, delivery, evidence and administrative procedure remain external. |
| R-9, r. 3, s. 4 | Partial | Automatic cessation in the pay period immediately after failure of any section 1 condition, a change in deemed remuneration or acquisition of a Québec Pension Plan disability or retirement pension. | `20120901` / `20120901` | `158024` / `158018` | Determine the first applicable event, pension entitlement and actual pay-period boundaries from verified facts. |
| R-9, r. 3, s. 5 | Omitted | Both editions index an omission marker for O.C. 1680-97, s. 5. | `20120901` / `20120901` | `158025` / `158019` | The original order is needed to establish the omitted text and its effect. |
