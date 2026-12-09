# Marine insurance with multiple policies and mutual insurance

[Insurance](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 2621 | Over-insurance by double insurance, given at least two qualifying policies on the same adventure and overlapping interest and aggregate limits above recoverable indemnity. | `19990401` / `20151101` |
| CCQ-1991, art. 2622 | Choice of claim order in double insurance and ceiling on aggregate receipts. | `19990401` / `19990401` |
| CCQ-1991, art. 2623 | Credit for payments received under other contracts against agreed valuation or full insurable value. | `19990401` / `20160406` |
| CCQ-1991, art. 2624 | Excess over recoverable indemnity deemed held for insurers. | `19990401` / `19990401` |
| CCQ-1991, art. 2625 | Exact rateable contribution by contractual liability and eligibility for recourse on payment above that share. | `19990401` / `19990401` |
| CCQ-1991, art. 2626 | Self-insured balance up to insurable value or agreed valuation. | `19990401` / `20160406` |
| CCQ-1991, art. 2627 | Mutual marine insurance classification, preservation of non-premium rules and ability to use an agreed premium substitute. | `19990401` / `20140501` |
| CCQ-1991, art. 2628 | Direct action targets through the article 2501 model and nullity of classified stipulations inconsistent with articles 2500–2502. | `19990401` / `20140501` |

## Remaining work

Determine policy and interest overlap, the compensable loss and statutory weights under article 2625, which refers to the sum insured in French and the amount for which the insurer is liable in English. Resolve the scope and apportionment of amounts held for insurers under article 2624. Model the surety-style recourse procedure under article 2625 and the classification of particular premium rules and terms of substitute arrangements under article 2627. Integrate the remaining articles 2500 and 2502 effects, and determine how any applicable exceptions interact with article 2628. Federal maritime applicability, version applicability and legal review remain open.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:2621)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2621)
· [Model](../../../QuebecLaw/Obligations/MarineInsuranceMultiplePolicies.lean)
· [Examples](../../../QuebecLaw/Obligations/MarineInsuranceMultiplePoliciesExamples.lean)
