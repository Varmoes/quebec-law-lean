# Payment imputation, tender, and creditor default

[Obligations and contracts](README.md) · [Coverage home](../../README.md)

These provisions are indexed and have partial, mechanically checked Lean
models. The dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 1569 | Debtor’s choice and restriction on priority for debt not yet due. | `19990401` / `19990401` |
| CCQ-1991, art. 1570 | Preference for interest or arrears and default interest-first calculation. | `19990401` / `19990401` |
| CCQ-1991, art. 1571 | Accepted acquittance generally precludes reimputation unless a nullity ground exists. | `19990401` / `19990401` |
| CCQ-1991, art. 1572 | Due debt priority, debtor interest, earliest due date, and tied debts for proportionate allocation. | `19990401` / `19990401` |
| CCQ-1991, art. 1573 | Tender following refusal or neglect, including property, yield and reasonable unliquidated expenses owed, with any deficiency addressed separately. | `19990401` / `20140501` |
| CCQ-1991, art. 1574 | Legal currency, certified cheque, and qualifying financial undertaking. | `19990401` / `19990401` |
| CCQ-1991, art. 1575 | Notarial record, recorded judicial declaration, or another proven manner. | `19990401` / `20160406` |
| CCQ-1991, art. 1576 | Deposit required for judicial tender of money or securities. | `20160101` / `20160406` |
| CCQ-1991, art. 1577 | Written notices equivalent to tender in specified location and transport cases. | `19990401` / `20140501` |
| CCQ-1991, art. 1578 | Written notice of deposited money or securities. | `19990401` / `20140501` |
| CCQ-1991, art. 1579 | Required tender content and cash denominations. | `19990401` / `20140501` |
| CCQ-1991, art. 1580 | Default by operation of law and dispensing with tender in the clear refusal branch. | `19990401` / `20151101` |

## Remaining work

Establish debt ranking, handle cases with no due debt, and calculate actual proportionate amounts and rounding. Determine validity, exact timing, reasonable expenses, Code of Civil Procedure deposit rules, and default evidence. Version applicability and legal review remain pending.

[Civil Code, articles 1569–1580](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1569)
· [Model](../../../QuebecLaw/Obligations/PaymentImputationAndTender.lean)
· [Examples](../../../QuebecLaw/Obligations/PaymentImputationAndTenderExamples.lean)
