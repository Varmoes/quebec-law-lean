# Insurance of persons effective dates and premiums

[Insurance](README.md) · [Coverage home](../../README.md)

These provisions are indexed and have partial, mechanically checked Lean
models. The dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 2425 | Effect at insurer acceptance of an unmodified life insurance application, with initial premium paid and unchanged insurability since signature. | `19990401` / `19990401` |
| CCQ-1991, art. 2426 | Effect of accident or sickness insurance on delivery to the policyholder or transfer of a conforming policy to the insurer's representative for unconditional delivery. | `19990401` / `20160406` |
| CCQ-1991, art. 2427 | Thirty-day life insurance grace period except for the initial premium, continued effect during that period and the statutory effect of nonpayment. | `19990401` / `19990401` |
| CCQ-1991, art. 2428 | Deemed payment by bill of exchange on first presentation or where dishonour results from the issuer's death and the premium is paid. | `19990401` / `19990401` |
| CCQ-1991, art. 2429 | Exception for group insurance to the bar on interest during the payment period, and regulatory rate limit when interest is due. | `19990401` / `19990401` |
| CCQ-1991, art. 2430 | Written notice to the debtor at least 15 days before cancellation of in-force accident or sickness insurance for nonpayment. | `19990401` / `20160406` |
| CCQ-1991, art. 2431 | Reinstatement duty for individual life insurance, eligibility and exceptions, and assessed premiums, advances and interest payable. | `19990401` / `20140501` |
| CCQ-1991, art. 2432 | Available advances for reinstatement capped by the amount payable and the contractual limit. | `19990401` / `19990401` |
| CCQ-1991, art. 2433 | Premium collection at settlement for group life or accident or sickness insurance. Individual benefits deduction limited to overdue premiums and payable benefits. | `19990401` / `20160406` |
| CCQ-1991, art. 2434 | Two-year period restarting at reinstatement for specified risk declarations and the suicide exclusion. | `19990401` / `20140501` |

## Remaining work

Establish signatures, acceptance and delivery events, policy conformity,
payment dates, risk changes and continued insurability. The article 2427
model covers only the statutory period. Assess any contractual grace period
running concurrently and whether it affects a particular termination. Compute
regulatory interest and applicable calendar deadlines, including the
reinstatement period. Verify notices, cancellation, surrender or coverage
elections, deductions and amounts, and whether a claim or exclusion falls
within a restarted period. Version applicability and legal review remain pending.

[Civil Code, articles 2425–2434](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2425)
· [Model](../../../QuebecLaw/Obligations/PersonsInsuranceEffectAndPremiums.lean)
· [Examples](../../../QuebecLaw/Obligations/PersonsInsuranceEffectAndPremiumsExamples.lean)
