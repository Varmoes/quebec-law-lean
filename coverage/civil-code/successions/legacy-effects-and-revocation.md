# Ineffective legacies, testamentary revocation and modification of charges

[Successions](README.md) · [Coverage home](../../README.md)

Twelve provisions have partial Lean models and compiler-checked examples.
Dates are publisher XML metadata. Legal review is pending.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 760 | Witness legacy without effect, limited to excess over remuneration for a designated liquidator or administrator acting as witness. Other provisions survive. | `19990401` / `20151101` |
| CCQ-1991, art. 761 | Care-setting role and timing, spouse or close-relative exception, and separate foster-family rule. | `20241201` / `20241201` |
| CCQ-1991, art. 762 | Legacy of another's property and exception for intention to oblige heir to procure it for particular legatee. | `19990401` / `20020613` |
| CCQ-1991, art. 763 | Express and tacit revocation categories. | `19990401` / `19990401` |
| CCQ-1991, art. 764 | Revocation of earlier spousal legacy and liquidator designation upon divorce, civil-union dissolution or nullity declared during both spouses' lives, subject to testamentary preservation of benefit. | `20020624` / `20140501` |
| CCQ-1991, art. 765 | Express revocation in a subsequent will explicitly declaring changed intention, without requiring specific reference. | `19990401` / `19990401` |
| CCQ-1991, art. 766 | Revoking will may have a different form. | `19990401` / `19990401` |
| CCQ-1991, art. 767 | Deliberate destruction, tearing or erasure of holograph or witnessed will, erasure of legacy provision, and known loss or destruction when replacement was possible. | `19990401` / `20140501` |
| CCQ-1991, art. 768 | Later incompatible provision revokes previous provision to extent of incompatibility, even if later provision lapses. | `19990401` / `20140501` |
| CCQ-1991, art. 769 | Revocation to extent of alienation, including exchange and conditional or forced alienation, subject to the specified exceptions. | `19990401` / `19990401` |
| CCQ-1991, art. 770 | Original provision revives upon revocation of a revocation only where contrary intention is manifested or apparent. | `19990401` / `20140501` |
| CCQ-1991, art. 771 | Judicial revocation or adjustment of charge after unforeseen impossibility or excessive burden, with hearing and required considerations. | `19990401` / `19990401` |

## Remaining work

Determine statutory care roles and facilities, relationship status,
witness and administrator classification, and valuation of legacies
and remuneration. Model the identification and interaction of will
provisions, proof of changed intent, erasure attribution, and the extent
of property alienated. Reconcile article 767's English reference to
erasure of a provision of a will with the French wording referring
back to holograph and witnessed forms. The model uses the latter
scope and checks deliberate conduct. Formalize the applicable historic
versions and available remedies.

[Civil Code, French, articles 760–771](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:760)
· [Civil Code, English, articles 760–771](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:760)
· [Model](../../../QuebecLaw/Successions/LegacyEffectsAndRevocation.lean)
· [Examples](../../../QuebecLaw/Successions/LegacyEffectsAndRevocationExamples.lean)
