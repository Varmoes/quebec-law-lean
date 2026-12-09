# Partition titles and returns to the succession

[Successions](README.md) · [Coverage home](../../README.md)

Seventeen provisions have partial Lean models and compiler-checked examples.
Dates are publisher XML metadata. Legal review is pending.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 865 | Depositary for common titles after partition, chosen by agreement or by lot, with access on co-partitioner's request. | `19990401` / `20160406` |
| CCQ-1991, art. 866 | Heir's right at partition to request a title copy at common expense for property in which rights remain. | `19990401` / `20140501` |
| CCQ-1991, art. 867 | Express obligation to return gifts or legacies and exclusion on renunciation of the succession. | `19990401` / `19990401` |
| CCQ-1991, art. 868 | Sum of representative's own and represented person's returns. Renouncing the represented person's succession does not defeat the second component. | `19990401` / `19990401` |
| CCQ-1991, art. 869 | Return to donor's or testator's succession, owed only between coheirs. | `19990401` / `19990401` |
| CCQ-1991, art. 870 | Taking less and voluntary election to return owned, qualifying property in kind. Compulsory in-kind stipulation has no effect. | `19990401` / `20020613` |
| CCQ-1991, art. 871 | Equivalent-value pre-taking with priority for same kind and quality and fallback to cash or other property. | `19990401` / `20160406` |
| CCQ-1991, art. 872 | Imputation of cash value to the heir's lot. A remaining lot value is calculated when the imputation fits. | `19990401` / `20140501` |
| CCQ-1991, art. 873 | Date for valuing a gift, legacy or retained succession property, with classification of a contrary instrument stipulation. | `19990401` / `19990401` |
| CCQ-1991, art. 874 | Add or subtract specified changes in value and necessary expenses using signed arithmetic. | `19990401` / `20160406` |
| CCQ-1991, art. 875 | Retention of property due in kind until reimbursement. | `19990401` / `19990401` |
| CCQ-1991, art. 876 | Distinguishes heir-caused loss and superior force. A paid indemnity is returnable under either. | `19990401` / `20140501` |
| CCQ-1991, art. 877 | Agreement to return charged property in kind, preserving the real right and allocating the obligation to the returning heir. | `19990401` / `20140501` |
| CCQ-1991, art. 878 | From opening, fruits and revenues for in-kind return or interest for return of an amount. | `19990401` / `19990401` |
| CCQ-1991, art. 879 | Debts to deceased or arising from indivision, irrespective of maturity, subject to testamentary release effective at opening. | `19990401` / `19990401` |
| CCQ-1991, art. 880 | Principal and interest excess over the hereditary share remains payable under debt terms. | `19990401` / `19990401` |
| CCQ-1991, art. 881 | Offsetting heir's qualifying claim against debt and preserving the applicable excess. | `19990401` / `20140501` |

## Remaining work

Integrate partition and representation procedures, inventory of titles,
return allocation, creation and interpretation of the gift or will
obligation, and classification of real rights and property. Under article
873 the French text specifically refers to a donated asset in its
first paragraph, while the English uses property returned by taking less.
The model uses the gift-specific classification and leaves the reach of
contrary stipulations for review. Determine valuation, calculation of
interest and real-right burdens, treatment of negative adjusted value, and
ordering of imputation, compensation and allocation. Determine historical
applicability.

[Civil Code, French, articles 865–881](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:865)
· [Civil Code, English, articles 865–881](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:865)
· [Model](../../../QuebecLaw/Successions/PartitionTitlesAndReturn.lean)
· [Examples](../../../QuebecLaw/Successions/PartitionTitlesAndReturnExamples.lean)
