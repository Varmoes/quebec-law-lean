# Formalities for notarial wills

[Successions](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 717 | Ordinary notary reading, optional witness at reading by testator's choice, declaration before a witness and mutual presence at signing. | `19990401` / `20140501` |
| CCQ-1991, art. 718 | Compliance presumed subject to laws governing notarial practice, with reasons stated for special formalities. | `19990401` / `20151101` |
| CCQ-1991, art. 719 | Qualifying declaration of inability to sign and reading before two witnesses as substitute for the testator's signature. | `19990401` / `19990401` |
| CCQ-1991, art. 720 | Notary reads will of blind testator before two witnesses, states this in the act and reads that declaration. | `19990401` / `19990401` |
| CCQ-1991, art. 721 | Deaf testator's reading and declaration, required presence, and who reads the declaration in the speaking and nonspeaking branches. | `20131206` / `20131206` |
| CCQ-1991, art. 722 | Written transmission of wishes to the notary when the testator cannot express them aloud. | `19990401` / `19990401` |
| CCQ-1991, art. 722.1 | Qualified sign-language interpreter route where the other routes cannot be used, with declaration, relationship restriction, oath and attachment. | `20131206` / `20160406` |
| CCQ-1991, art. 723 | Notary barred by spousal status or specified kinship or connection by marriage or civil union. | `19990401` / `20160406` |
| CCQ-1991, art. 724 | Officiating notary may serve as designated liquidator if the office is performed gratuitously. | `19990401` / `20151101` |
| CCQ-1991, art. 725 | Adult witness eligibility, employee exception for an employee who is a notary, and named and described witness in the will. | `19990401` / `20140501` |

## Remaining work

Establish the applicable formal route and proof of capacity, choices, attendance, signatures, declarations, translations and oaths. Apply notarial practice rules and determine legal effects of defective formalities. For articles 722.1 and 723, the French wording places the third-degree limit beside the collateral line. The English wording may be read to extend it to both the direct and collateral lines. The relationship model exposes those readings pending reconciliation. Determine who is a qualified interpreter or witness and what proof establishes the gratuitous performance of the liquidator role. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:717)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:717)
· [Model](../../../QuebecLaw/Successions/NotarialWillFormalities.lean)
· [Examples](../../../QuebecLaw/Successions/NotarialWillFormalitiesExamples.lean)
