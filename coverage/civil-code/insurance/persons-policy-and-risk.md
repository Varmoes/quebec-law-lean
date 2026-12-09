# Insurance of persons policy terms and risk

[Insurance](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are
publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 2415 | General policy requirements and a check that all applicable persons-insurance particulars are stated. | `19990401` / `20151101` |
| CCQ-1991, art. 2416 | Express and clearly legible accident or sickness coverage and disability particulars. The disability fallback is inability to carry on the usual occupation when nature and extent are unclear. | `19990401` / `20160406` |
| CCQ-1991, art. 2417 | Disclosed ailment must be named in the clause, absent fraud. General restriction for an undisclosed ailment requires manifestation in the first two years or fraud. | `19990401` / `20160406` |
| CCQ-1991, art. 2418 | Nullity of an individual contract or assignment without the required interest at the relevant time, unless the insured consented in writing. | `19990401` / `19990401` |
| CCQ-1991, art. 2419 | Listed categories of insurable interests in life and health. | `19990401` / `20160406` |
| CCQ-1991, art. 2420 | Ordinary age-misstatement correction by exact proportional adjustment of the sum insured. An accident or sickness insurer may elect to adjust the premium at the true-age rates. | `19990401` / `20160406` |
| CCQ-1991, art. 2421 | Life insurer’s application gateway based on age at formation, three years from formation, the insured’s lifetime, and 60 days from discovery. Both interpretations of the rate limits are modeled. | `19990401` / `20151101` |
| CCQ-1991, art. 2422 | True age controls age-dependent commencement or termination in accident or sickness insurance. It also controls life insurance termination at a specified age where misrepresentation was discovered before death. | `19990401` / `20160406` |
| CCQ-1991, art. 2423 | Group participant’s age or risk misrepresentation or concealment affects only the insurance of the persons concerned. | `19990401` / `19990401` |
| CCQ-1991, art. 2424 | Two-year bar against annulment or reduction for risk misstatement or concealment absent fraud, with the early-disability exception. | `19990401` / `20140501` |

## Remaining work

Establish which disclosures apply to a policy, legibility and coverage
terms, consent and insurable-interest facts, and the periods for manifestation,
discovery and filing. Article 2421 uses the French *hors des limites d’âge*
and English *exceeds the limits* formulations. The model keeps separate
options for a lower-bound violation pending bilingual interpretation.
Resolve premium evidence, eligibility at a zero rate, monetary rounding,
the parameters of disability and risk, and how these special rules interact
with the general remedies. Historical applicability and Québec jurist
review remain open.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:2415)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2415)
· [Model](../../../QuebecLaw/Obligations/PersonsInsurancePolicyAndRisk.lean)
· [Examples](../../../QuebecLaw/Obligations/PersonsInsurancePolicyAndRiskExamples.lean)
