# Marine insurance premium returns and broker rights

[Insurance](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 2538 | Full or proportionate return for total failure of consideration or of an apportionable part, absent insured fraud or illegality. | `19990401` / `20140501` |
| CCQ-1991, art. 2539 | Return after nullity or pre-risk cancellation by insurer, with exceptions for fraud, illegality and an indivisible risk that attached. | `19990401` / `19990401` |
| CCQ-1991, art. 2540 | Full or partial return for property never exposed, subject to the insurer’s knowledge in the safe-arrival, lost-or-not-lost case. | `19990401` / `19990401` |
| CCQ-1991, art. 2541 | Return for absence of insurable interest throughout the risk, excluding wagers and terminated annullable interests. | `19990401` / `19990401` |
| CCQ-1991, art. 2542 | Proportionate return for over-insurance in an unvalued contract or unknown accumulation of contracts, subject to entire-risk and full-payment exceptions. | `19990401` / `20140501` |
| CCQ-1991, art. 2543 | Policy retention for premium and charges, plus a qualifying insurance account balance in the own-account case. | `19990401` / `20160406` |
| CCQ-1991, art. 2544 | Conclusive receipt acknowledgement between insurer and insured absent fraud, with insurer–broker relations outside that effect. | `19990401` / `19990401` |

## Remaining work

Establish policy status, attachment and divisibility of risk, exposure, knowledge, actual over-insurance and return amounts. The model treats full payment under article 2542 as a separate exception; confirm the relationship with the staggered-contract condition and whether the cancellation timing phrase in article 2539 also qualifies nullity. Establish proof of broker charges, agency, acknowledgement and fraud. Federal maritime applicability, version applicability and legal review remain open.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:2538)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2538)
· [Model](../../../QuebecLaw/Obligations/MarineInsurancePremiumReturns.lean)
· [Examples](../../../QuebecLaw/Obligations/MarineInsurancePremiumReturnsExamples.lean)
