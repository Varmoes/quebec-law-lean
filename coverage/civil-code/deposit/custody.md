# Deposit formation, custody and restitution

[Deposit and sequestration](README.md) · [Coverage home](../../README.md)

These provisions are indexed and have partial, mechanically checked Lean
models. The dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 2280 | Handing over movable property, an undertaking to keep it for a time and restore it, and gratuitous deposit unless usage or agreement permits an onerous deposit. | `19990401` / `20160406` |
| CCQ-1991, art. 2281 | Actual handing over or fictitious handing over where the depositary already detains the property under another title. | `19990401` / `20140501` |
| CCQ-1991, art. 2282 | Revendication while a protected depositary holds the property, or a claim capped at the lesser of property value and the depositary’s enrichment when restitution in kind is impossible. | `20221101` / `20221101` |
| CCQ-1991, art. 2283 | Prudent and diligent custody and no use of the property without the depositor’s permission. | `19990401` / `20160406` |
| CCQ-1991, art. 2284 | Prohibition on demanding proof of ownership from the depositor or the person to whom the property must be restored. | `19990401` / `20140501` |
| CCQ-1991, art. 2285 | Return on the depositor’s demand despite an agreed term, and right to require return of a receipt or other qualifying document the depositary issued. | `19990401` / `20140501` |
| CCQ-1991, art. 2286 | Return of the same property or a replacement received when the deposited property perished by superior force. | `19990401` / `20140501` |
| CCQ-1991, art. 2287 | Return of fruits and revenues received and interest on deposited money once in default of restitution. | `19990401` / `20151101` |

## Remaining work

Assess agreement, usage, delivery and prior detention, depositary status,
restitution in kind, and valuation of property and enrichment. Determine the
standards of custody, the scope of permission, the form and effect of a
return demand, any relevant document or other impediment, and the effect of
superior force. Calculate recoverable fruits, revenues and interest using
verified facts and related rules. The models take classifications as inputs.
Version applicability and Québec jurist review remain pending.

[Civil Code, articles 2280–2287](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2280)
· [Model](../../../QuebecLaw/Obligations/DepositCustody.lean)
· [Examples](../../../QuebecLaw/Obligations/DepositCustodyExamples.lean)
