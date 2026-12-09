# Integrated amendments and transitional benefit elections

[Industrial accidents](README.md) · [Coverage home](../README.md)

Twenty-one provisions have partial Lean models and compiler-checked examples.
Nine provisions are integrated amendments and two are omitted. Legal review
is pending for the modeled provisions. Dates are publisher XML metadata.

| Provision | Modeled scope or status | Publisher date FR / EN |
|---|---|---|
| A-3.001, s. 541 | Omitted. | `19990401` / `19990401` |
| A-3.001, s. 542 | Amendment integrated into S-2.1, s. 172. | `19990401` / `19990401` |
| A-3.001, s. 543 | Amendment integrated into S-2.1, Chapter IX.1, ss. 176.1–176.20. | `19990401` / `19990401` |
| A-3.001, s. 544 | Amendment integrated into S-2.1, ss. 177 and 178. | `19990401` / `19990401` |
| A-3.001, s. 545 | Amendment integrated into S-2.1, ss. 191–193. | `19990401` / `19990401` |
| A-3.001, s. 546 | Amendment integrated into S-2.1, s. 210. | `19990401` / `19990401` |
| A-3.001, s. 547 | Amendment integrated into S-2.1, s. 223. | `19990401` / `19990401` |
| A-3.001, s. 548 | Amendment integrated into S-2.1, ss. 224–226 and Chapter XIII, ss. 227–233. | `19990401` / `19990401` |
| A-3.001, s. 549 | Amendment integrated into S-2.1, ss. 242–244. | `19990401` / `19990401` |
| A-3.001, s. 550 | Omitted. | `19990401` / `19990401` |
| A-3.001, s. 551 | Amendment integrated into S-3.2, s. 4. | `19990401` / `19990401` |
| A-3.001, s. 552 | Continuation of consistent former-act regulations until replaced or repealed. | `19990401` / `19990401` |
| A-3.001, s. 553 | Transitional application through accident, death, disease claim, assessment year and imputation. | `19990401` / `19990401` |
| A-3.001, s. 554 | Permanent disability benefits continue unless election made. | `19990401` / `19990401` |
| A-3.001, s. 555 | New-act application for recurrence, relapse or aggravation and income replacement exclusions. | `19990401` / `19990401` |
| A-3.001, s. 556 | Gross income from current employment or the prior 12 months if no current employment. | `19990401` / `19990401` |
| A-3.001, s. 557 | Adapted section 89 calculation for recognized permanent disability from same underlying injury. | `19991022` / `19991022` |
| A-3.001, s. 558 | Continuation of prior death benefits subject to qualifying election and specified exceptions. | `19990401` / `19990401` |
| A-3.001, s. 559 | Under-65 surviving spouse election, deemed death date and revalorized gross income inputs. | `19991022` / `19990401` |
| A-3.001, s. 560 | Minor child switches to section 102 indemnity upon qualifying spouse election. | `19990401` / `19990401` |
| A-3.001, s. 561 | Adult dependant's monthly share and percentage formula for qualifying post-1978 death. | `19990401` / `19990401` |
| A-3.001, s. 562 | Written under-65 election to redistribute or smooth monthly benefits. | `19990401` / `19990401` |
| A-3.001, s. 563 | Redistribution using supplied Schedule VIII factor, cap and post-65 formula in capped cases. | `19990401` / `19990401` |
| A-3.001, s. 564 | Smoothing reference pension and before- and after-65 amounts using supplied Schedule IX factor. | `19990401` / `19990401` |
| A-3.001, s. 565 | Spouse's 55% revalorized basis for relevant elections. | `19990401` / `19990401` |
| A-3.001, s. 566 | Qualifying dependants and equal shares after redistribution or smoothing through shared formula. | `19990401` / `19990401` |
| A-3.001, s. 567 | Revalorization under former Act section 41. | `19990401` / `19990401` |
| A-3.001, s. 568 | Dependants' entitlement following death of spouse who exercised election. | `19990401` / `19990401` |
| A-3.001, s. 569 | Commission's assistance and information duty. | `19990401` / `19990401` |
| A-3.001, s. 570 | Transitional stabilization and rehabilitation eligibility, legislative validation and replacement authority. | `19990401` / `19990401` |
| A-3.001, s. 570.1 | Review and contestation of program decisions and distinct interim-effect decision makers in each language text. | `20160101` / `20160101` |
| A-3.001, s. 570.2 | Offset of stabilization overpayment against permanent disability benefit. | `19990401` / `19990401` |

## Remaining work

Resolve section 570.1's interim-effect clause. The French text names the
Commission's decision and the English names the Administrative Labour
Tribunal's decision. The model records both. Implement statutory schedules,
factor selection, benefits indexation, date and dependency changes, and
actual program eligibility and review procedure. Formulas retain rational
amounts where applicable. Verify rounding, treatment of negative formula
results, and any collection after offset. Review original amendment
texts when historical operation matters.

[Act respecting industrial accidents and occupational diseases, French, sections 541–570.2](https://www.legisquebec.gouv.qc.ca/fr/document/lc/A-3.001#se:541)
· [Act respecting industrial accidents and occupational diseases, English, sections 541–570.2](https://www.legisquebec.gouv.qc.ca/en/document/cs/A-3.001#se:541)
· [Model](../../QuebecLaw/IndustrialAccidents/LegacyBenefitsAndElections.lean)
· [Examples](../../QuebecLaw/IndustrialAccidents/LegacyBenefitsAndElectionsExamples.lean)

The [compensation schedules](compensation-schedules.md) provide the Schedule VIII and IX factors used in sections 563 and 564. The models take the applicable factors as inputs.
