# Bodily injury and death benefits

[Act respecting industrial accidents and occupational diseases](README.md) · [Coverage home](../README.md)

Twenty-one provisions have mechanically checked partial Lean models. The calculations use exact rational inputs for nonnegative amounts and percentages. Schedule lookup, statutory revalorization and monetary rounding remain open. Dates are publisher markers from the official bilingual XML export.

| Provision | Modeled scope | Publisher date FR / EN | Remaining work |
| --- | --- | --- | --- |
| A-3.001, s. 83 | Per-claimed-accident or disease entitlement for permanent impairment. | `19991022` / `19990401` | Establish impairment and damage components. |
| A-3.001, s. 84 | Add prescribed impairments and apply the 100% cap to the Schedule II amount. | `19991022` / `19990401` | Resolve age, schedule version and analogy for unlisted injury. |
| A-3.001, s. 85 | Additional percentage trigger for symmetrical organs. | `19991022` / `19991022` | Apply the prescribed table and determine organ and deficit characteristics. |
| A-3.001, s. 86 | $500 minimum for an anatomicophysiological deficit. | `19991022` / `19990401` | Determine any applicable adjustment and monetary rounding. |
| A-3.001, s. 87 | Supplement equal to one quarter of compensation based on the portion above 100%. | `19990401` / `19990401` | Identify all impairments from the same accident or disease. |
| A-3.001, s. 88 | Medical determination or minimum estimate at the two-year anniversary. | `19991022` / `19990401` | Determine sequelae and implement subsequent upward adjustment. |
| A-3.001, s. 89 | New impairment award and supplement for recurrence, relapse or aggravation. | `19991022` / `19990401` | Apply the date-specific Schedule II table and verify the treatment of cases where the prior percentage already exceeded 100%. The branch uses the stated total excess and treats remaining capacity under 100% as zero. |
| A-3.001, s. 90 | Daily capitalization from prescribed daily rates and claim-date period. | `19991022` / `19990401` | Determine the prescribed rates, days included and payment rounding. |
| A-3.001, s. 91 | Unrelated-death exception, spouse share and equal per-child allocation. | `19991022` / `19991022` | Establish cause of death, medically determinable sequelae and eligible dependants. |
| A-3.001, s. 91.1 | Seven-year death benefit prescription period. | `20220406` / `20220406` | Implement calendar-law rules and suspension or interruption. |
| A-3.001, s. 92 | Parent or child includes relationships where a person stood in place of a parent at death. | `20220608` / `20220608` | Establish relationship facts. |
| A-3.001, s. 93 | Severe and prolonged disability test. | `19990401` / `19991022` | Establish capacity and prognosis. |
| A-3.001, s. 94 | Proportional provision for a parent through work in the family enterprise. | `20220608` / `20220608` | Determine the applicable contribution to each parent. |
| A-3.001, s. 95 | Presumption for a potentially fatal occupational disease, with autopsy opportunity. | `19990401` / `19990401` | Establish receipt of the indemnity and the opportunity to arrange an autopsy. |
| A-3.001, s. 96 | Discretionary use of the work-event date for a missing worker’s death. | `19990401` / `19990401` | Establish the circumstances and Commission determination. |
| A-3.001, s. 97 | Death due to employment injury triggers the division’s benefits. | `19990401` / `19990401` | Establish causation and claimant-specific entitlement. |
| A-3.001, s. 98 | Lump sum based on adjusted gross annual employment income and spouse-age Schedule III factor. | `19990401` / `19990401` | Determine adjusted income and date-specific factor. |
| A-3.001, s. 99 | Invalid spouse receives the greater of the income-based amount and twice the spouse-age Schedule II amount. | `19990401` / `19990401` | Apply invalidity and schedule rules as of death. |
| A-3.001, s. 100 | Applicable minimum for spouse lump sum. The source amount is $94,569. | `20090618` / `20090618` | Apply statutory revalorization and monetary rounding. |
| A-3.001, s. 101 | Pension rate of 55% of actual or hypothetical income replacement indemnity. | `19990401` / `19990401` | Determine monthly conversion and Schedule IV duration. |
| A-3.001, s. 101.1 | No-spouse child categories, worker-age factor, minimum and equal shares. | `20090618` / `20090618` | Determine eligible children, dependency or schooling, schedule factor and revalorized floor. |

- [Lean models](../../QuebecLaw/IndustrialAccidents/BodilyInjuryAndDeathBenefits.lean)
- [Checked examples](../../QuebecLaw/IndustrialAccidents/BodilyInjuryAndDeathBenefitsExamples.lean)

Version applicability and legal review remain open.

The [compensation schedules](compensation-schedules.md) model the published Schedule II and III values and Schedule IV duration. Selecting values for a case and applying revalorization remain separate steps.
