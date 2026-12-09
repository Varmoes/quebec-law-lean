# Property insurance valuation and indemnity

[Insurance](README.md) · [Coverage home](../../README.md)

These provisions are indexed and have partial, mechanically checked Lean
models. The dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 2490 | Ordinary property valuation, with a special formula where the policy provides one. | `19990401` / `19990401` |
| CCQ-1991, art. 2491 | Coverage amount is not proof of value in an unvalued policy. Agreed value is conclusive between insurer and insured in a valued policy. | `19990401` / `20160406` |
| CCQ-1991, art. 2492 | Nonfraudulent overinsurance is valid up to property value. No new excess premium may be charged, but premiums paid or due remain earned. | `19990401` / `20140501` |
| CCQ-1991, art. 2493 | Underinsurance cannot alone justify refusing the risk. Coverage amount for total loss and exact proportional indemnity for partial loss. | `19990401` / `20140501` |
| CCQ-1991, art. 2494 | Reserved repair, rebuilding or replacement option, salvage and taking over the property, subject to rights of prior and hypothecary creditors. | `19990401` / `20160406` |
| CCQ-1991, art. 2495 | Abandonment only by agreement and insured's duties to facilitate salvage, inspection, access and examination. | `19990401` / `19990401` |
| CCQ-1991, art. 2496 | Choice among insurers after qualifying overlapping insurance, each insurer's ceiling, inopposable suspension clause, proportional allocation and primary specific insurance. | `19990401` / `20140501` |
| CCQ-1991, art. 2497 | Qualified creditors' eligibility on notice and proof, rank-based indemnity limits, and discharge for payments made in good faith before notice. | `19990401` / `19990401` |

## Remaining work

Determine valuation, loss, policy terms and applicable premiums from evidence.
Compute rounding in a payment unit for proportional indemnities. Assess intent,
fraud, agreement, overlapping risks and interests, and creditor rights and
ranks. Model interaction of specific and ordinary insurance, competing
creditors at the same rank, notices and proof, and salvage or inspection
disputes. Version applicability and legal review remain pending.

[Civil Code, articles 2490–2497](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2490)
· [Model](../../../QuebecLaw/Obligations/PropertyInsuranceIndemnity.lean)
· [Examples](../../../QuebecLaw/Obligations/PropertyInsuranceIndemnityExamples.lean)
