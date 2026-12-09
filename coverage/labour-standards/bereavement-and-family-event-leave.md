# Bereavement, marriage and early family event leave

[Labour standards](README.md) · [Coverage home](../README.md)

Eight provisions have partial Lean models and compiler-checked examples.
Dates are publisher XML metadata. Legal review is pending.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| N-1.1, s. 80 | Two paid days and three additional unpaid days following the death or funeral of a qualifying family member. | `20230608` / `20230608` |
| N-1.1, s. 80.1 | One unpaid day for death or funeral of specified relatives or relatives of the employee's spouse. | `20230608` / `20230608` |
| N-1.1, s. 80.2 | Notify employer as soon as possible for either bereavement leave. | `20230608` / `20230608` |
| N-1.1, s. 81 | One paid day for employee's own wedding or civil union, one unpaid day for a qualifying relative's event, and one week's notice. | `20230608` / `20230608` |
| N-1.1, s. 81.1 | Five-day birth, adoption, surrogacy or qualifying pregnancy termination leave, first two days paid, division on request, notice and event-specific 15-day limit. | `20230606` / `20230606` |
| N-1.1, s. 81.2 | Up to five consecutive unpaid weeks for non-birthing parent or adopter, earliest start and 78-week ending limit, including travel route. | `20230606` / `20230606` |
| N-1.1, s. 81.2.1 | Written start and return notice at least three weeks ahead or shorter after earlier-than-expected birth or entrustment. | `20230606` / `20230606` |
| N-1.1, s. 81.3 | Unpaid pregnancy-related examination leave and prompt notice of absence time. | `20230608` / `20230608` |

## Remaining work

Verify relationship definitions, event dates, and counting rules for
working days and calendar periods. The short-leave check takes a qualifying
occasion as a supplied fact and applies the statutory last day. The
extended-leave check takes consecutive duration and start and end week
indices for the same absence. It does not derive duration from those
indices. Connect notice, wage calculation, leave division or suspension,
and additional employment and remedy protections to the rest of the Act.

[Act respecting labour standards, French, sections 80–81.3](https://www.legisquebec.gouv.qc.ca/fr/document/lc/N-1.1#se:80)
· [Act respecting labour standards, English, sections 80–81.3](https://www.legisquebec.gouv.qc.ca/en/document/cs/N-1.1#se:80)
· [Model](../../QuebecLaw/LabourStandards/BereavementAndFamilyEventLeave.lean)
· [Examples](../../QuebecLaw/LabourStandards/BereavementAndFamilyEventLeaveExamples.lean)
