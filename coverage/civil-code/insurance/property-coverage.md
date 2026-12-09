# Property insurance coverage

[Insurance](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are
publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 2480 | General policy particulars, applicable nonordinary exclusions and item or class limits, insured cancellation, and post-loss reinstatement or continuation conditions. | `19990401` / `19990401` |
| CCQ-1991, art. 2481 | Direct and immediate injury as the basis for insurable interest at loss, without a continuity requirement. | `19990401` / `20160406` |
| CCQ-1991, art. 2482 | Future and incorporeal property are eligible subjects of insurance. | `19990401` / `19990401` |
| CCQ-1991, art. 2483 | Insurance for whomever it may concern, policyholder benefit or stipulation for a known or potential beneficiary, policyholder premium responsibility and insurer defenses. | `19990401` / `20140501` |
| CCQ-1991, art. 2484 | Nullity for absence of insurable interest using the article 2481 loss-time assessment. | `19990401` / `20140501` |
| CCQ-1991, art. 2485 | Immediate fire or combustion damage and applicable policy exceptions, removal and extinguishing damage, disappearance during fire subject to proof of uncovered theft, heat-only cases, lightning and fuel explosion. | `19990401` / `20151101` |
| CCQ-1991, art. 2486 | Statutory fire-policy exclusions for the listed causes of a fire or explosion that produced the damage. | `19990401` / `20140501` |
| CCQ-1991, art. 2487 | Damage to insured property caused by rescue or protective measures. | `19990401` / `20151101` |
| CCQ-1991, art. 2488 | A general description by place covers things of the same kind at that place at the time of loss. | `19990401` / `19990401` |
| CCQ-1991, art. 2489 | Furnished residence or general movable property coverage by class, subject to express exclusions or stated limited amounts. | `19990401` / `19990401` |

## Remaining work

Verify policy particulars and applicable exclusions; establish insurable
interest, premium obligations and available defenses in concrete policies.
Assess the causal link to fire, removal and rescue measures, and coordinate
the fire rules with article 2486 and other exclusions. Article 2485 uses
*en cours de transport* in French and *during removal* in English. The model
classifies removal damage as an immediate consequence of fire and leaves the
treatment of other transport situations open. Resolve proof of uncovered
theft, classification of causes, insured items and classes, and interactions
between express exclusions and limited amounts. Historical applicability
and Québec jurist review remain open.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:2480)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2480)
· [Model](../../../QuebecLaw/Obligations/PropertyInsuranceCoverage.lean)
· [Examples](../../../QuebecLaw/Obligations/PropertyInsuranceCoverageExamples.lean)
