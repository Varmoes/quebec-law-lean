# Statutory construction

[Interpretation Act](README.md) · [Coverage home](../README.md)

Fifteen operative provisions have partial, mechanically checked Lean models. Four repealed sections are recorded. Dates are publisher XML metadata.

| Provision | Modeled scope and checked examples | Publisher date FR / EN |
|---|---|---|
| I-16, s. 34 | Repealed. | `19990401` / `19990401` |
| I-16, s. 35 | Repealed. | `19990401` / `19990401` |
| I-16, s. 36 | Repealed. | `19990401` / `19990401` |
| I-16, s. 37 | Repealed. | `19990401` / `19990401` |
| I-16, s. 38 | `section38OtherRuleNotExcludedForOmission` preserves an otherwise applicable compatible rule of construction omitted from the Act. Checked incompatibility. | `19990401` / `19990401` |
| I-16, s. 39 | `section39StatuteClass`, `section39Consequence` classify statute as public unless declared private, with cognizance or pleading rule. Checked default public status and private consequence. | `19990401` / `19990401` |
| I-16, s. 40 | `section40PreambleIncludedAndInformsPurportAndObject`, `section40FrenchStatusCondition` cover role of preamble and construction that safeguards status of French in case of doubt. Checked preamble and impairment. | `19990401` / `19990401` |
| I-16, s. 40.1 | `section40_1FrenchLanguageRightRespected` checks construction preserving rights conferred by C-11 to protect French. Checked suppression or limitation. | `20220601` / `20220601` |
| I-16, s. 40.2 | `section40_2PresumedToPermitFrenchAlone` covers presumption that French alone may be used to discharge statutory obligations. Checked qualifying performance. | `20220601` / `20220601` |
| I-16, s. 40.3 | `section40_3FrenchPromotingConstruction` requires construction promoting use and protection of French. Checked omission. | `20220601` / `20220601` |
| I-16, s. 41 | `section41DeemedPurposes`, `section41ConstructionCompliant` cover deemed purposes and broad, liberal construction attaining statutory object and giving effect to prescriptions according to intent, meaning and spirit. Checked remedial purpose and legal effect. | `19990401` / `19990401` |
| I-16, s. 41.1 | `section41_1WholeActConstructionCompliant` covers reading provisions in the context of the whole Act and giving effect to them. Checked omission of effect. | `19990401` / `19990401` |
| I-16, s. 41.2 | `section41_2GroundCannotJustifyRefusal` bars refusal to adjudicate based on silence, obscurity or insufficiency. Checked obscurity. | `19990401` / `19990401` |
| I-16, s. 41.3 | `section41_3NullityFollows` covers nullity under prohibitive laws even absent express pronouncement. Checked implicit nullity. | `19990401` / `19990401` |
| I-16, s. 41.4 | `section41_4ContractualDerogationInvalid` bars private derogation from public-order laws. Checked qualifying agreement. | `19990401` / `19990401` |
| I-16, s. 42 | `section42StateRightsAffected`, `section42ThirdPersonRightsProtected` cover express inclusion of State rights and specific reference to third-person rights in local and private statutes. Checked express inclusion and specific reference. | `19991022` / `19991022` |
| I-16, s. 43 | `section43SectionReferenceIsInternal` covers unqualified section references within Acts of the Compilation. Checked absence of chapter. | `19990401` / `19990401` |
| I-16, s. 44 | `section44SectionWithinReferencedRange` covers inclusive endpoints of statutory citation ranges. Checked both endpoints and an out-of-range citation. | `19990401` / `19990401` |
| I-16, s. 45 | `section45NullificationBarApplies` covers Acts aimed at confirmation, validation, legalization or interpretation of Acts or instruments. Checked validating Act. | `19990401` / `19990401` |

## Remaining work

Establish actual applicability, compatibility, doubt, purpose and intent, public-order character, and effects of a rule of nullity. Apply constitutional constraints, French-language rights and other interpretive principles together on actual facts. Determine express treatment of State and third-person rights and parse citations in their statutory context. Section 44 takes the ordering of provision identifiers as an input. Resolve applicability of historical provisions and version changes. Legal review remains pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/I-16#se:34)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/I-16#se:34)
· [Model](../../QuebecLaw/Interpretation/StatutoryConstruction.lean)
· [Examples](../../QuebecLaw/Interpretation/StatutoryConstructionExamples.lean)
