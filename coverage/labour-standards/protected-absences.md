# Protected personal and family absences

[Act respecting labour standards](README.md) · [Coverage home](../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata. Legal review remains open.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| N-1.1, s. 79.1 | Personal absence reasons and 26-week limit, crime-related injury and 104-week dates, and employment injury exclusion. | `20230608` / `20230608` |
| N-1.1, s. 79.1.1 | Probable crime connection and employee participation and gross fault exclusions. | `20230608` / `20071218` |
| N-1.1, s. 79.1.2 | Specified lawful arrest, prevention and peace-officer assistance contexts. | `20230608` / `20071218` |
| N-1.1, s. 79.2 | Prompt notice with reasons, protection against document requests for initial short absences, and consent-based partial return. | `20250101` / `20250101` |
| N-1.1, s. 79.3 | Insurance and pension participation and employer contributions, and regulation for other advantages. | `20230608` / `20071218` |
| N-1.1, s. 79.4 | Reinstatement or recognition of rights if position ceased, and action on good and sufficient cause. | `20230608` / `20180612` |
| N-1.1, s. 79.5 | Preservation of return rights when dismissal or layoff would have applied. | `20230608` / `20030501` |
| N-1.1, s. 79.6 | No new benefits solely from leave beyond those available while working. | `20230608` / `20030501` |
| N-1.1, s. 79.6.1 | Listed family relationships, foster care, representation and statutory care-benefit relationships. | `20230608` / `20230608` |
| N-1.1, s. 79.7 | Annual family and caregiver days, division, documentation, mitigation and remuneration eligibility. | `20250101` / `20250101` |
| N-1.1, s. 79.8 | Serious illness and accident leave with 16- and 36-week limits and extension for the employee’s minor child. | `20230608` / `20230608` |
| N-1.1, s. 79.8.1 | Twenty-seven-week serious potentially fatal illness leave for covered family and caregiver cases. | `20230608` / `20230608` |
| N-1.1, s. 79.9 | Extension due to a minor child’s serious crime-related bodily injury. | `20230608` / `20230608` |
| N-1.1, s. 79.10 | Minor child’s disappearance leave and end date after discovery. | `20230608` / `20180612` |
| N-1.1, s. 79.10.1 | Minor child’s death leave up to 104 weeks. | `20230608` / `20180612` |
| N-1.1, s. 79.11 | Bereavement leave for suicide of spouse, adult child or parent. | `20230608` / `20230608` |
| N-1.1, s. 79.12 | Bereavement leave for crime-related death of spouse or adult child. | `20230608` / `20180612` |
| N-1.1, s. 79.13 | Circumstantial probability and person-specific participation and gross fault exclusions. | `20230608` / `20180612` |
| N-1.1, s. 79.14 | Additional application for injury or death in the listed intervention contexts. | `20071218` / `20071218` |
| N-1.1, s. 79.15 | Event-based dates, partial or intermittent return and combined cap for repeat events affecting same child. | `20230608` / `20180612` |
| N-1.1, s. 79.16 | Adapted protections, remuneration of qualifying personal leave and two-day annual combined limit. | `20250101` / `20250101` |

## Remaining work

Determine proof, leave duration and overlap, the financial formula in section 62 and fractional days. The model uses the existing cap if the eleventh day after a missing child is found falls after the ordinary maximum, which leaves the interaction of the two section 79.10 rules for review. For section 79.6.1 the model includes curators and persons under curatorship as listed in French, and leaves reconciliation with the English tutorship language open. Assess the protections associated with section 79.5 in light of the French wording, and apply the cross-references and regulation to individual cases. Examples check notice-document exceptions, the different durations and the combined remuneration cap.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/N-1.1#se:79_1)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/N-1.1#se:79_1)
· [Model](../../QuebecLaw/LabourStandards/ProtectedAbsences.lean)
· [Examples](../../QuebecLaw/LabourStandards/ProtectedAbsencesExamples.lean)
