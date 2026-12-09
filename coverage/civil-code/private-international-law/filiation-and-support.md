# Filiation, adoption, custody, and support

[Private international law](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 3091 | For establishment of filiation, compares the laws of the child's and parents' domiciles and nationalities at the child's birth using a supplied ordering of benefit to the child. Effects use the child's domicile law. | `19990401` / `19990401` |
| CCQ-1991, art. 3092 | Consent and eligibility for adoption use the child's domicile law. Effects use the adopter's domicile law. | `19990401` / `20140501` |
| CCQ-1991, art. 3093 | The child's domicile law governs custody. | `19990401` / `19990401` |
| CCQ-1991, art. 3094 | Creditor's domicile law governs support, with fallback to debtor's domicile law if the creditor cannot obtain support from the debtor under the primary law. | `19990401` / `19990401` |
| CCQ-1991, art. 3095 | Bars covered collateral or affinity claims where no support obligation exists under the relevant domicile law. | `19990401` / `20020624` |
| CCQ-1991, art. 3096 | For covered spouses, support takes the law applicable to their divorce, separation from bed and board, dissolution of civil union, or annulment of marriage or civil union. | `20020624` / `20020624` |

## Remaining work

Determine domicile and nationality, including multi-national or uncertain-status cases, and establish and compare substantive outcomes to assess benefit to the child. The filiation model returns all equally favorable candidates and leaves selection among them open. Establish the relevant domicile referent under article 3095, whose wording uses “his domicile” and « son domicile », as well as qualifying relationships and support entitlements under the governing laws. Determine underlying marital-status laws and interaction with applicable international agreements, specialized statutes, and recognition proceedings. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:3091)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:3091)
· [Model](../../../QuebecLaw/PrivateInternationalLaw/FiliationAndSupport.lean)
· [Examples](../../../QuebecLaw/PrivateInternationalLaw/FiliationAndSupportExamples.lean)
