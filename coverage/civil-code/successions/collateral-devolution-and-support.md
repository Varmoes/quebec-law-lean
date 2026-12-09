# Collateral devolution and support claims against the succession

[Successions](README.md) · [Coverage home](../../README.md)

Thirteen provisions have partial Lean models and compiler-checked examples.
Dates are publisher XML metadata. Legal review is pending.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 681 | Priority within a supplied successive tier, starting with third-degree ascendants after previous classes are exhausted. | `19990401` / `19990401` |
| CCQ-1991, art. 682 | Entire succession passes to one line when only that line has eligible relatives. | `19990401` / `19990401` |
| CCQ-1991, art. 683 | Exclusion of relatives beyond the eighth degree. | `19990401` / `19990401` |
| CCQ-1991, art. 684 | Creditor may claim within six months of death unless unworthy. Prior exercise and inheritance status are independent of eligibility. | `19990401` / `19990401` |
| CCQ-1991, art. 685 | Lump-sum payment forms and fixing routes, including separate classification of a former spouse actually receiving support at death. | `19990401` / `20160406` |
| CCQ-1991, art. 686 | Contribution factors, including the alternative based on receipt of support at death. | `19990401` / `20140501` |
| CCQ-1991, art. 687 | Three-year inter vivos and death-term liberalities are included for spouse or descendant claims. | `19990401` / `20160406` |
| CCQ-1991, art. 688 | Spouse or descendant ceiling based on half of hypothetical intestate share less receipts. Former spouse and other creditor amounts constrained by 12 or six months' support and 10% of estate value, on whole-unit inputs. | `19990401` / `20140501` |
| CCQ-1991, art. 689 | Judicial reduction where qualifying liberalities caused a shortfall, exclusion where the claimant consented, and imputation of receipts. | `19990401` / `20160406` |
| CCQ-1991, art. 690 | Rebuttable characterization by clear undervalue at time of alienation, security or charge. | `19990401` / `19990401` |
| CCQ-1991, art. 691 | Covered retirement and insurance benefits treated as liberalities on qualifying designation and counterfactual receipt. Transfer and seizure for chapter claims. | `19990401` / `20140501` |
| CCQ-1991, art. 692 | Education, maintenance and customary gift exclusion unless manifestly excessive considering means. | `19990401` / `19990401` |
| CCQ-1991, art. 693 | Reduction proceeding against one or more beneficiaries and court allocation among beneficiaries sued or impleaded where needed. | `19990401` / `20140501` |

## Remaining work

Derive successive tiers and closest collaterals from family relationships
and connect the two line allocations to earlier devolution and
representation rules. Determine deadlines, support-creditor status,
liberality classification and valuation, and article 415 scope. Connect
hypothetical devolution, value received and imputation without double
counting. Verify rounding for former-spouse and other-creditor awards.
The current check reports the highest representable whole-unit amount
under both ceilings. Determine the article 685 exception's procedure,
reduction priority and collection mechanics.

[Civil Code, French, articles 681–693](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:681)
· [Civil Code, English, articles 681–693](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:681)
· [Model](../../../QuebecLaw/Successions/CollateralDevolutionAndSupport.lean)
· [Examples](../../../QuebecLaw/Successions/CollateralDevolutionAndSupportExamples.lean)
