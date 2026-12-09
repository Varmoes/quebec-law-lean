# Applicable law for union regimes, liability and procedure

[Private international law](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definition and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 3122 | Refers the conventional matrimonial or civil union regime to the law determined under the general rules on the content of juridical acts. | `article3122ConventionalRegimeLaw`, referral to the supplied governing law. | `20020624` / `20020624` |
| CCQ-1991, art. 3123 | With no matrimonial or civil union agreement, uses common domicile at marriage or civil union. For separate domiciles, uses first common residence, common nationality or place of solemnization in that order. | `article3123RegimeLaw`, checked each priority and fallback. | `20020624` / `20140501` |
| CCQ-1991, art. 3124 | For validity of an agreed regime change, uses common domicile at change. For separate domiciles, uses common residence at change or the law governing the existing regime. | `article3124AgreedChangeValidityLaw`, checked all three routes. | `20020624` / `20140501` |
| CCQ-1991, art. 3125 | Uses the place of the underlying act or omission for management of another's business, reception of a thing not due and unjust enrichment. | `article3125ObligationLaw`, checked unjust enrichment at the underlying event's location. | `19990401` / `20160406` |
| CCQ-1991, art. 3126 | Uses the parties' common State of domicile or residence where applicable. Otherwise uses the State of manifestation if distinct and the author ought to have foreseen manifestation there, with the State of the act or omission as fallback. | `article3126ReparationLaw`, checked priority, manifestation and act or omission routes. | `19990401` / `20160406` |
| CCQ-1991, art. 3127 | Uses the law of the contract for reparation claims based on nonperformance of a contractual obligation. | `article3127ContractualNonperformanceLaw`, checked referral to contract law. | `19990401` / `19990401` |
| CCQ-1991, art. 3128 | For liability of a movable's manufacturer regardless of source, gives the victim the choice between the manufacturer's establishment with residence fallback, and the place of acquisition. | `article3128ManufacturerLiabilityLaw`, checked establishment, fallback residence, and acquisition choices. | `19990401` / `20140501` |
| CCQ-1991, art. 3129 | Makes the Code's civil liability rules mandatory for injury from exposure to or use of Québec-origin raw material. Covers processed and unprocessed material and injuries in or outside Québec. | `article3129CivilCodeRulesMandatory`, checked qualifying causes, foreign origin and unrelated causes. | `19990401` / `20140501` |
| CCQ-1991, art. 3130 | Selects the law of the merits for evidence, subject to a classified more favourable rule of the court seized for establishing it. | `article3130EvidenceRuleSource`, checked favourable court rule and merits default. | `19990401` / `20151101` |
| CCQ-1991, art. 3131 | Refers prescription to the law applicable to the merits. | `article3131PrescriptionLaw`, checked referral to the merits law. | `19990401` / `19990401` |
| CCQ-1991, art. 3132 | Refers procedure to the law of the court seized. | `article3132ProcedureLaw`, checked referral to the court's law. | `19990401` / `20151101` |
| CCQ-1991, art. 3133 | Defaults to the law where arbitration takes place and accepts a qualifying party designation of another State's law or institutional or special arbitration rules. | `article3133ArbitrationProcedure`, checked the default and each designation type. | `19990401` / `20140501` |

## Remaining work

Determine which regime and agreement apply and derive the law under the general rules for juridical acts. Establish domicile, residence, nationality, solemnization, and the timing of agreed changes. Characterize obligations and liability, establish causal events and the State of foreseeable manifestation, resolve competing common connections, and determine manufacturer status, establishment, residence, acquisition and the victim's choice. Classify raw materials and establish Québec origin and causation. Compare the relative favourability of evidence rules, determine the law of the merits and legal scope of prescription and procedure, and validate party designations and the place of arbitration. Resolve interactions with other applicable-law rules and evaluate transitional applicability. Legal review remains pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:3122)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:3122)
· [Model](../../../QuebecLaw/PrivateInternationalLaw/RegimesLiabilityAndProcedure.lean)
· [Examples](../../../QuebecLaw/PrivateInternationalLaw/RegimesLiabilityAndProcedureExamples.lean)
