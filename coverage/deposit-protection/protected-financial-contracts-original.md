# Original regulation on protected financial contracts and their transfer

[Deposit protection](README.md) · [Coverage home](../README.md)

Ministerial Order A-26-2019-02 of March 7, 2019 approved the AMF regulation made by Decision 2019-PDG-0014. The original appeared in Part 2 of the Gazette officielle du Québec on March 20, 2019, vol. 151, no. 12. Section 13 sets commencement on March 31, 2019. The archived A-26, r. 2 entry points to I-13.2.2, r. 2 following renumbering. These models cover the original enacted text. Comparing subsequent amendments and the current consolidated regulation remains open. [French Gazette, pp. 845–849](https://www.publicationsduquebec.gouv.qc.ca/fileadmin/gazette/pdf_encrypte/gaz_entiere/1912-F.pdf) · [English Gazette, pp. 433–437](https://www.publicationsduquebec.gouv.qc.ca/fileadmin/gazette/pdf_encrypte/gaz_entiere/1912-A.pdf)

[Lean models](../../QuebecLaw/DepositProtection/ProtectedFinancialContractsOriginal.lean) · [Checked examples](../../QuebecLaw/DepositProtection/ProtectedFinancialContractsOriginalExamples.lean)

| Provision | Status | Gazette FR / EN pages | Modeled scope and remaining work |
| --- | --- | --- | --- |
| A-26-2019-02, s. 1 | Partially modeled | 846 / 434 | `financialGuarantee` combines covered assets with security or a title-transfer credit support agreement. Resolve the four asset classes and title-transfer agreement criteria. |
| A-26-2019-02, s. 2 | Partially modeled | 846 / 434 | `protectedFinancialContract` combines the eleven classes. Expand settlement, trading, qualifying agreements and intermediary definitions. |
| A-26-2019-02, s. 3 | Partially modeled | 847 / 435 | `eligibleAcquirer` covers written certification and four associated conditions. Model legal person eligibility, guarantee measures, and the creditworthiness comparison. |
| A-26-2019-02, s. 4 | Partially modeled | 847 / 435 | `measurePreserved` covers the three types of contractual measures. Resolve the relationship with the Act and the timing and legal effect of each measure. |
| A-26-2019-02, s. 5 | Partially modeled | 847–848 / 435–436 | `measureWithinSection5CarveOut` distinguishes the second-paragraph restriction and exceptions from the third-paragraph restriction. Resolve each measure, reason, transfer condition and exception. |
| A-26-2019-02, s. 6 | Partially modeled | 848 / 436 | `measureAvailableOnNotice` models the notice route. Model the Authority's antecedent duty, transaction requirements and notice timestamp. |
| A-26-2019-02, s. 7 | Partially modeled | 848 / 436 | `measureAvailableAfterCutoff` and `businessDay` cover the undertaking exception and the statutory business-day definition. Compute 5 p.m. on the second qualifying day. |
| A-26-2019-02, s. 8 | Partially modeled | 848 / 436 | `earlierAvailability` selects the earlier time where both routes apply. Link notice and time computations from sections 6 and 7. |
| A-26-2019-02, s. 9 | Partially modeled | 848 / 436 | `insolvencyReasonAvailable` models the requirement that the condition exist when invoked. Model findings of insolvency or financial deterioration. |
| A-26-2019-02, s. 10 | Partially modeled | 848 / 436 | `clearingHouseRestrictionApplies` captures the undertaking criterion. Verify the clearing house definition and scope of support. |
| A-26-2019-02, s. 11 | Partially modeled | 848 / 436 | `transferComplies` covers the eligible recipient, associated contracts, obligations and securing rights. Resolve affiliations, counterparties and item-level transfer completeness. |
| A-26-2019-02, s. 12 | Partially modeled | 848–849 / 437 | `transitionalReadingApplies` records the inclusive March 31 to June 12, 2019 interval. Encode substitutions and the force deemed for the affiliate rule's statutory references. |
| A-26-2019-02, s. 13 | Partially modeled | 849 / 437 | `originalCommencementYYYYMMDD` records March 31, 2019. Integrate version selection in rule applications. |

Independent legal review remains open.
