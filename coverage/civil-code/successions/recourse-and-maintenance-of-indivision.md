# Succession recourse, partition and maintenance of indivision

[Successions](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 831 | Usufruct borne without recourse by bare owner legatee, and servitude by charged property legatee. | `article831ChargeBearer`, checked both charges. | `19990401` / `19990401` |
| CCQ-1991, art. 832 | Overpayment recourse taken into account in composition of shares before partition. After partition, copartitioner warranty rules apply unless partition terms stipulate otherwise. | `article832OverpaymentRecourse`, checked both stages and contrary terms. | `19990401` / `19990401` |
| CCQ-1991, art. 833 | Testator's changes to internal debt or legacy reduction allocations operate between heirs and particular legatees and are inopposable to creditors. | `article833ModificationEffective`, checked inopposability. | `19990401` / `20140501` |
| CCQ-1991, art. 834 | Personal property can answer for outstanding debt share where heir assumed or otherwise owes debts beyond value received. | `article834PersonalPropertyExposed`, checked liability route. | `19990401` / `19990401` |
| CCQ-1991, art. 835 | Good-faith heir who assumed payment or is liable under the title may apply for reduction or cap at value taken after materially changed circumstances. | `article835MayApplyForReductionOrLimit`, checked good-faith condition. | `19990401` / `20140501` |
| CCQ-1991, art. 836 | Liquidation must finish before partition can take place or be sought. | `article836PartitionMayProceedOrBeSought`, checked unfinished liquidation. | `19990401` / `19990401` |
| CCQ-1991, art. 837 | Testator can defer all or part for a serious legitimate ground for limited time, or where offices must continue under another title to carry out the testator's intentions. | `article837TestatorMayDefer`, checked limited time and continued-offices route. | `19990401` / `19990401` |
| CCQ-1991, art. 838 | Unanimity allows liquidator's final account proposal or alternative. Disagreement requires Chapter II conditions and civil procedure forms. | `article838MethodAvailable`, checked disagreement procedure. | `20160101` / `20160406` |
| CCQ-1991, art. 839 | Continued indivision of deceased-operated family enterprise, or its securities where deceased was principal partner or shareholder, despite application for partition. | `article839IndivisionAvailable`, checked principal ownership requirement. | `19990401` / `20140501` |
| CCQ-1991, art. 840 | Continued indivision of family residence and household movables despite ownership, usufruct or use granted to married, civil union or parental union surviving spouse. | `article840IndivisionAvailable`, checked residence with ownership grant. | `20250630` / `20250630` |
| CCQ-1991, art. 841 | Heir who actively participated in enterprise operation or lived in home before death may apply. | `article841HeirMayApply`, checked prior residence. | `19990401` / `20140501` |
| CCQ-1991, art. 842 | Court considers will, interests and family or heir livelihood, and respects partner or shareholder agreements of deceased. | `article842DecisionConditions`, checked missing respect for agreement. | `19990401` / `20160406` |
| CCQ-1991, art. 843 | Court may stay partition of all or part on heir's application to avoid loss and keep it in indivision. | `article843CourtMayStayToAvoidLoss`, checked application and loss. | `19990401` / `20140501` |
| CCQ-1991, art. 844 | Court terms and five-year ceiling unless all interested persons agree. Possible renewal up to qualifying spouse's death or youngest child's majority. | `article844DurationPermitted`, `article844RenewalWithinEndpoint`; checked ceiling, consent and renewal endpoint. | `20250630` / `20250630` |
| CCQ-1991, art. 845 | Court may order partition when grounds ceased, indivision intolerable or great risks to heirs. | `article845CourtMayOrderPartition`, checked great risk. | `19990401` / `20160406` |
| CCQ-1991, art. 846 | Residue may be partitioned where application concerns specified property. Heirs can satisfy an objector's share by payment or other estate property following appraisal. | `article846ResidueMayBePartitioned`, `article846ObjectorSatisfactionPermitted`; checked residue and appraisal requirement. | `19990401` / `20140501` |
| CCQ-1991, art. 847 | Holder of enjoyment only can participate in provisional partition only. | `article847EnjoymentOnlyHolderMayParticipate`, checked restriction. | `19990401` / `20160406` |

## Remaining work

Establish debts, overpayments, value taken, liability grounds, creditor and legatee status, and effects of testamentary or partition stipulations. Determine good faith and materially changed circumstances, including discovery of new facts or an unknowable creditor. Verify completion of liquidation and legal validity of deferral. Establish eligibility of enterprise, securities, home and household property, qualifying spouse and applicant, and court procedure, duration and renewal endpoints. Weigh relevant evidence, agreements, risk, loss and equities of continuation, and calculate and appraise shares or substitute allocations. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:831)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:831)
· [Model](../../../QuebecLaw/Successions/RecourseAndMaintenanceOfIndivision.lean)
· [Examples](../../../QuebecLaw/Successions/RecourseAndMaintenanceOfIndivisionExamples.lean)
