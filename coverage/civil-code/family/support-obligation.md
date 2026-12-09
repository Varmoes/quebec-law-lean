# Support obligation

[Family](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 585 | Reciprocal duty among married or civil union spouses and first-degree direct-line relatives. | `article585MutualDuty`, checked a direct-line relationship and an ineligible class. | `20020624` / `20020624` |
| CCQ-1991, art. 586 | Minor's claim through holder of parental authority, tutor or custodian as circumstances warrant. Parent partly providing for an adult child unable to support themselves can apply unless the child objects. Court can direct payment to custodian or applicant parent of adult child. | `article586MayClaimForMinor`, `article586ParentMayClaimForAdultChild`, `article586CourtMayDirectPayment`; checked custodial claim, objection and recipient. | `20040422` / `20040422` |
| CCQ-1991, art. 587 | Needs, means, circumstances and applicable time for sufficient autonomy are required assessment factors. | `article587RequiredFactorsConsidered`, checked an omitted factor. | `19990401` / `19990401` |
| CCQ-1991, art. 587.1 | Presumed adequacy and proportionality of basic contribution determined under applicable child support rules. Allows specified and reasonable expense increases. | `article587_1BasicContributionPresumedAdequateAndProportionate`, `article587_1EligibleExpenseIncrease`; checked presumption and unreasonable expense. | `20160101` / `20160101` |
| CCQ-1991, art. 587.2 | Parent's share plus applicable expenses. Court may adjust for parental assets, child's resources, hardship of supporting other children, or undue hardship in special circumstances, including eligible visiting costs, other support or reasonable family debts. | `article587_2OrdinarySupport`, `article587_2CourtMayVary`; checked calculation and variation grounds. | `20040422` / `20160406` |
| CCQ-1991, art. 587.3 | Departing parental agreement requires court satisfaction that child's needs are adequately met. | `article587_3DepartingAgreementCondition`, checked insufficient showing. | `19990401` / `19990401` |
| CCQ-1991, art. 588 | Provisional support for duration of proceedings and provision for costs, at court's discretion. | `article588CourtMayAward`, checked provision for costs. | `19990401` / `20160406` |
| CCQ-1991, art. 589 | Pension by default, with an exceptional lump sum replacing or supplementing it, payable at once or in instalments. | `article589SupportFormAvailable`, `article589LumpSumPaymentModes`; checked exceptional court order and modes. | `19990401` / `20160406` |
| CCQ-1991, art. 590 | Pension indexation on January 1 by annual statutory Pension Index. When it causes serious imbalance, court may substitute another index or suppress indexation. | `article590JanuaryIndexation`, checked default, alternative and suppression. | `19990401` / `20151101` |
| CCQ-1991, art. 591 | Court may order sufficient additional security or a trust to secure support where necessary. | `article591CourtMayOrderAssurance`, checked trust route. | `19990401` / `19990401` |
| CCQ-1991, art. 592 | Possible full or partial payment dispensation where debtor offers to house creditor and circumstances permit. | `article592FullOrPartialDispensationAvailable`, checked failure of circumstances condition. | `19990401` / `19990401` |
| CCQ-1991, art. 593 | Creditor can pursue one or several debtors. Court fixes amount for each debtor sued or impleaded. | `article593MayPursueDebtors`, `article593CourtFixesAmountFor`; checked multiple debtors and judicial determination. | `20140501` / `19990401` |
| CCQ-1991, art. 594 | Review on warranted circumstances whether indexed or recalculated. An executed lump-sum award bars review. | `article594ReviewAvailable`, checked executed lump sum and ordinary pension review. | `20140401` / `20140401` |
| CCQ-1991, art. 595 | Past child needs within three years, with reprehensible conduct exception beyond three years. Non-child needs within one year, through proof of impossibility to act sooner or from date of qualifying notice of default. | `article595ChildPastNeedsClaimAvailable`, `article595NonChildPastNeedsReach`; checked extended child route, one-year gate, impossibility and default. | `20120615` / `20151101` |
| CCQ-1991, art. 596 | Possible release in whole or in part for changed debtor or creditor condition since judgment. Arrears due over six months require proof of impossibility to seek review. | `article596ArrearsReliefAvailable`, checked the additional older-arrears threshold. | `19990401` / `20140501` |
| CCQ-1991, art. 596.1 | Mutual child-support income disclosure and prescribed documents on parent request within annual limit or as court requires. Noncompliance gives right to demand performance, legal costs and injury damages including advocate fees and disbursements. | `article596_1DisclosureRequired`, `article596_1DisclosureCompliant`, `article596_1OtherParentMayDemand`; checked cap, court requirement, document omission and injury condition. | `20160101` / `20160101` |

## Remaining work

Prove qualifying relationships, procedural standing, needs, means, relevant circumstances and autonomy. Integrate the civil procedure rules and prescribed child-support calculation, expense and disclosure rules. Determine hardship and warranted variation, agreement adequacy, security, interim measures and lump-sum valuation. Resolve the annual index under section 119 of the Act respecting the Québec Pension Plan, monetary calculation and timing, and effect of actual orders. Establish retroactivity dates, default, inability to act and reprehensible conduct, and determine which arrears and payment obligations can be varied. Quantify recoverable costs and damages. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:585)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:585)
· [Model](../../../QuebecLaw/Family/SupportObligation.lean)
· [Examples](../../../QuebecLaw/Family/SupportObligationExamples.lean)
