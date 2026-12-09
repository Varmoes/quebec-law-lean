# Legacies and their effects

[Successions](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 736 | Property with no effective testamentary disposition falls to intestate devolution. | `article736PropertyDevolvesIntestate`, checked ineffective disposition. | `19990401` / `20151101` |
| CCQ-1991, art. 737 | Universal, general-title or particular-title classification under statutory interpretation, subject to sufficiently expressed different intention. | `article737LegacyClassification`, checked override. | `19990401` / `20151101` |
| CCQ-1991, art. 738 | Accepting universal or general-title legatee is heir at opening. | `article738HeirAtOpening`, checked general and particular titles. | `19990401` / `20140501` |
| CCQ-1991, art. 739 | Accepting particular legatee has seisin by death or event giving effect to legacy. Insufficient other succession assets trigger debt exposure capped at value taken. | `article739ParticularLegateeSeisin`, `article739DebtLiabilityCeiling`; checked effect event, cap and no shortfall. | `19990401` / `20151101` |
| CCQ-1991, art. 740 | Particular legatee must have qualifications to inherit and be worthy. May apply to have heir or particular colegatee declared unworthy. | `article740ParticularLegateeCanReceive`, `article740ParticularLegateeMayApply`; checked unworthiness and colegatee. | `19990401` / `20151101` |
| CCQ-1991, art. 741 | Successor's deliberation, option rules and effects extend to particular legatee. | `article741RulesApplicableToParticularLegatee`, checked rule categories. | `19990401` / `20140501` |
| CCQ-1991, art. 742 | Adapted petition-of-inheritance and transmission rules apply to particular legatee, along with other applicable legatee provisions. | `article742RuleApplies`, checked adapted petition rule. | `19990401` / `20140501` |
| CCQ-1991, art. 742.1 | Child born as result of sexual assault deemed first-degree descendant for offender's or relative's testamentary provisions, even without filiation, subject to sufficiently expressed contrary intention. Recognizing judgment is a means of proof. | `article742_1DeemedFirstDegreeDescendant`, `article742_1RecognizingJudgmentMayProveAssault`; checked relative's testament, contrary intent and recognizing judgment. | `20230606` / `20230606` |
| CCQ-1991, art. 742.2 | Court may order analysis under article 742.1 where assault proved, with legally required conditions protecting integrity or respect for body and confidentiality. Unjustified refusal may ground negative presumption. | `article742_2CourtMayOrderAnalysis`, `article742_2ConditionsCompliant`, `article742_2CourtMayDrawNegativePresumption`; checked proof prerequisite, confidentiality and refusal. | `20230606` / `20230606` |
| CCQ-1991, art. 743 | Fruits and revenues accrue from opening or when provision takes effect for legatee. | `article743FruitAndRevenueAccrualStart`, checked deferred effective time. | `19990401` / `20151101` |
| CCQ-1991, art. 744 | Delivery includes accessories and condition as at death. Covers unexercised rights attached to bequeathed securities. | `article744DeliveryCompliant`, `article744AttachedSecurityRightDelivered`; checked missing accessories and attached right. | `19990401` / `20160406` |
| CCQ-1991, art. 745 | Presumed inclusion of subsequently acquired accessory or annex immovable forming a whole with the bequeathed immovable. | `article745PresumedIncluded`, checked missing unity. | `19990401` / `20160406` |
| CCQ-1991, art. 746 | Presumed inclusion of later acquired or created operations forming an economic unit at death with bequeathed enterprise. | `article746OperationPresumedIncluded`, checked inclusion. | `19990401` / `20140501` |
| CCQ-1991, art. 747 | Legacy payable at term gives acquired right at death transmissible to own heirs or particular legatees. Conditional legacy right is transmissible unless condition is purely personal. | `article747TermRightAcquiredAtDeath`, `article747RightTransmissible`; checked death and personal-condition limits. | `19990401` / `19990401` |

## Remaining work

Determine effective testamentary dispositions, classification and sufficient expression of contrary intention. Integrate heir and legatee status with succession options, seisin, debt valuation and apportionment, petition procedure, and application of general legatee rules. Establish qualifying evidence and protect privacy and bodily integrity in court-administered procedure under articles 742.1 and 742.2. Determine accrual dates, condition and accessories at death, relevant acquisitions, economic unity, personal character of conditions, and proper recipients of transmitted rights. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:736)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:736)
· [Model](../../../QuebecLaw/Successions/LegaciesAndTheirEffects.lean)
· [Examples](../../../QuebecLaw/Successions/LegaciesAndTheirEffectsExamples.lean)
