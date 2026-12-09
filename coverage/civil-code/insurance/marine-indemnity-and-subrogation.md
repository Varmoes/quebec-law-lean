# Marine insurance indemnity and subrogation

[Insurance](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 2611 | Proportional apportionment across kinds of property and parts within a kind, with net arrived sound value as a possible basis for goods where their separate particulars cannot be ascertained. | `19990401` / `19990401` |
| CCQ-1991, art. 2612 | Exact proportional indemnity for general average contributions or salvage charges, with qualifying particular-average compensation deducted from insured value. | `19990401` / `20140501` |
| CCQ-1991, art. 2613 | Third-person amounts paid or payable under liability insurance, capped by coverage. | `19990401` / `20151101` |
| CCQ-1991, art. 2614 | Measurement by analogy to the subsection for losses it does not expressly address. | `19990401` / `19990401` |
| CCQ-1991, art. 2615 | Recovery for general average sacrifice or total loss of an apportionable part, despite a warranty free from particular average. | `19990401` / `19990401` |
| CCQ-1991, art. 2616 | Salvage and qualifying loss prevention expenses despite the warranty, and exclusion of general average losses, particular charges and ascertainment expenses from the percentage calculation. | `19990401` / `19990401` |
| CCQ-1991, art. 2617 | Successive losses may exceed the insurance amount, with only the total loss recoverable under the same contract after an unrepaired or unreplaced partial loss. | `19990401` / `20160406` |
| CCQ-1991, art. 2618 | Supplementary suing and labouring clause permits properly incurred expenses for covered losses, excluding general average, salvage and expenses relating to uncovered losses. | `19990401` / `19990401` |
| CCQ-1991, art. 2619 | Duty of the insured and representatives to take reasonable mitigation measures. | `19990401` / `20140501` |
| CCQ-1991, art. 2620 | From the event causing the loss, total-loss payment permits takeover of the remaining interest and subrogation. Particular-average payment confers subrogation to the amount paid without any interest in the property. | `19990401` / `20160406` |

## Remaining work

Establish insured, insurable and contributory valuations, the net arrived sound value basis where applicable, qualifying deductions and rounding or currency treatment. For article 2612 the charged amount and applicable contributory value are supplied inputs. The expense category under article 2616 is a supplied classification of properly incurred costs. Assess admissibility under the policy and reconcile the French emphasis on costs incurred to avoid a covered loss with the English reference to the suing and labouring clause. Determine the analogical measure for atypical loss, establish warranty provisions, casualty sequences and mitigation facts, and assess payment, prior repair or replacement, causation and how recoverable costs are allocated between the underlying contract and supplementary clause. Determine which rights pass in subrogation and enforceability. Federal maritime law, version applicability and legal review remain open.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:2611)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2611)
· [Model](../../../QuebecLaw/Obligations/MarineInsuranceIndemnityAndSubrogation.lean)
· [Examples](../../../QuebecLaw/Obligations/MarineInsuranceIndemnityAndSubrogationExamples.lean)
