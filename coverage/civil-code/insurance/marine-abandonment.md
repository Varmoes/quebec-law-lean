# Marine insurance abandonment

[Insurance](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are
publisher metadata from the bilingual XML export. Exact version applicability
and legal review remain pending.

| Provision | Modeled scope | Publisher date FR / EN | Remaining work |
|---|---|---|---|
| CCQ-1991, art. 2587 | Ordinary notice upon election to abandon unless actual total loss. Failure to give required notice limits the insured to a partial-loss action after accounting for exceptions or waiver. | `19990401` / `19990401` | Classify loss and election, verify valid notice, and combine statutory exceptions and waiver in an integrated claim. |
| CCQ-1991, art. 2588 | Notice must manifest unconditional abandonment, without a prescribed form or substance. | `19990401` / `19990401` | Assess what the insured communicated and whether the intent was unconditional. |
| CCQ-1991, art. 2589 | Distinguishes diligent notice after reliable information from reasonable time for inquiry when information is doubtful. | `19990401` / `19990401` | Determine reliability, receipt, diligence and reasonableness of inquiry time. |
| CCQ-1991, art. 2590 | Notice excused if, when the insured received information of the loss, notice could not have benefited the insurer. | `19990401` / `19990401` | Determine when knowledge arose and any possible benefit at that time. |
| CCQ-1991, art. 2591 | Insurer need not notify the reinsurer of abandonment under this provision. | `19990401` / `19990401` | Assess any separate policy obligations. |
| CCQ-1991, art. 2592 | Acceptance or refusal of a valid tender, possible waiver of notice, and express or conduct-based acceptance distinct from silence. | `19990401` / `19990401` | Determine tender validity, effective waiver and conduct showing acceptance. |
| CCQ-1991, art. 2593 | Acceptance admits sufficiency, makes abandonment irrevocable, and conclusively admits the obligation to indemnify. | `19990401` / `20140501` | Establish valid acceptance; determine indemnity quantum and procedure separately. |
| CCQ-1991, art. 2594 | Accepted abandonment transfers remaining interest and incidental rights and obligations from loss. For ship abandonment, calculates nonnegative net post-loss freight and identifies entitlement to reasonable remuneration for post-loss carriage of owner’s goods. | `19990401` / `19990401` | Determine remaining interest, incidents and loss date, verify earnings and expenses, and value carriage remuneration. Freight deficit consequences are open. |
| CCQ-1991, art. 2595 | Proper notice preserves rights despite refusal, including a qualifying constructive total-loss claim; residual interest and incidents stay with the insured despite indemnity. | `19990401` / `20140501` | Establish proper notice, refusal, loss qualification, claims and property incidents. Check interaction with other subrogation rules. |

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:2587)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2587)
· [Model](../../../QuebecLaw/Obligations/MarineInsuranceAbandonment.lean)
· [Examples](../../../QuebecLaw/Obligations/MarineInsuranceAbandonmentExamples.lean)
