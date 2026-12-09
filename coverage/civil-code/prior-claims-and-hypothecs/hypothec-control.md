# Hypothecs on claims, ships and securities

[Prior claims and hypothecs](README.md) · [Coverage home](../../README.md)

Active provisions have partial, mechanically checked Lean models. Dates are
publisher XML metadata.

| Provision | Modeled scope | Status | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 2711 | Repealed. | Repealed; historical model pending | `20160101` / `20160101` |
| CCQ-1991, art. 2712 | Registration of the hypothec on a third-person claim itself secured by a registered hypothec, and copy of the certified registration statement to the claim debtor. | Partial; mechanically checked | `19990401` / `20151101` |
| CCQ-1991, art. 2713 | Creditor or grantor may sue to recover the hypothecated claim if the other is impleaded. | Partial; mechanically checked | `19990401` / `20140501` |
| CCQ-1991, art. 2713.1 | Monetary claim definition and three excluded categories. Established statutory control can substitute for delivery and holding. | Partial; mechanically checked | `20160101` / `20160101` |
| CCQ-1991, art. 2713.2 | Control routes for a monetary claim of the grantor against the creditor or a third person. | Partial; mechanically checked | `20160101` / `20160101` |
| CCQ-1991, art. 2713.3 | Control of a qualifying claim against the creditor through the grantor’s assent to its securing performance. | Partial; mechanically checked | `20160101` / `20160101` |
| CCQ-1991, art. 2713.4 | Third-person control through an eligible account balance or transferred amount and a tripartite instruction agreement, or by becoming the account holder for a financial-account balance. | Partial; mechanically checked | `20160101` / `20160406` |
| CCQ-1991, art. 2713.5 | Third person has no duty to enter a control agreement. Confirmation rule upon the grantor’s request. | Partial; mechanically checked | `20160101` / `20160101` |
| CCQ-1991, art. 2713.6 | Financial account definition, excluding securities accounts, and recognized maintainer categories. | Partial; mechanically checked | `20190613` / `20190613` |
| CCQ-1991, art. 2713.7 | Retained grantor instructions do not negate control. The creditor can withdraw that right without notification or registration for publication. | Partial; mechanically checked | `20160101` / `20160101` |
| CCQ-1991, art. 2713.8 | Controlled claim priority over other movable hypothecs, order of control agreements, claim against the creditor, and financial-account-holder preference. | Partial; mechanically checked | `20160101` / `20160101` |
| CCQ-1991, art. 2713.9 | Nonenterprise natural person restriction based on eligibility for a hypothec without delivery. | Partial; mechanically checked | `20160101` / `20160101` |
| CCQ-1991, art. 2714 | Ship registration at publication and registered-ship cargo or freight subject to others’ statutory rights. | Partial; mechanically checked | `19990401` / `20140501` |
| CCQ-1991, art. 2714.1 | Control under the securities transfer and entitlement statute substitutes for delivery and holding of qualifying securities or entitlements. | Partial; mechanically checked | `20090101` / `20090101` |
| CCQ-1991, art. 2714.2 | Control priority for securities and entitlements, ordering of control times for securities, and entitlement-holder or control-agreement priority for entitlements. | Partial; mechanically checked | `20160101` / `20160101` |
| CCQ-1991, art. 2714.3 | Priority for a securities intermediary’s delivery hypothec on entitlements to an asset credited to the grantor’s account with that intermediary. | Partial; mechanically checked | `20090101` / `20090101` |
| CCQ-1991, art. 2714.4 | Delivery priority over a hypothec without delivery on the same registered certificated securities, regardless of control or the rival’s earlier publication. | Partial; mechanically checked | `20090101` / `20090101` |
| CCQ-1991, art. 2714.5 | Nonenterprise natural person restriction tied to eligibility without delivery, with the certificated-security exception. | Partial; mechanically checked | `20090101` / `20151101` |
| CCQ-1991, art. 2714.6 | Delivery creditor’s power to alienate or hypothecate securities or entitlements to another person, subject to the agreement. | Partial; mechanically checked | `20090101` / `20090101` |
| CCQ-1991, art. 2714.7 | Physical delivery and holding of qualifying certificates under the applicable securities statute, without a negotiability requirement. | Partial; mechanically checked | `20090101` / `20090101` |

## Remaining work

Establish qualifying assets, parties, delivery, holding and control routes.
Verify registration and notice evidence, actual dates and legal compliance
with the statutes and regulations incorporated by reference. The priority
comparisons assume the same identified asset and established control at the
comparison time. Equal or otherwise unresolved priority times are flagged
for assessment. Apply the separate intermediary, certificated-security and
ship rules to concrete competing claims. Version applicability, transitions
and Québec jurist review remain open.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:2711)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2711)
· [Model](../../../QuebecLaw/Obligations/HypothecControl.lean)
· [Examples](../../../QuebecLaw/Obligations/HypothecControlExamples.lean)
