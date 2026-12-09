# Enterprise names and language of instruction

[French language](README.md) · [Coverage home](../README.md)

Twelve operative provisions have partial, mechanically checked Lean models. Three repealed sections are recorded. Dates are publisher XML metadata.

| Provision | Modeled scope and checked examples | Publisher date FR / EN |
|---|---|---|
| C-11, s. 61 | Repealed. | `19990401` / `19990401` |
| C-11, s. 62 | Repealed. | `19990401` / `19990401` |
| C-11, s. 63 | `section63EnterpriseNameCompliant` requires an enterprise name in French. Checked non-French name. | `19991022` / `19991022` |
| C-11, s. 64 | `section64FrenchNamePrerequisiteForJuridicalPersonality` checks French name as prerequisite for juridical personality. | `19990401` / `19990401` |
| C-11, s. 65 | `section65HistoricalNameChangeRequired`, `section65ChangeDeadline` cover historical change before December 31, 1980 and exception where incorporating Act bars a change. Checked exception and date. | `19990401` / `19991022` |
| C-11, s. 66 | `section66Rules63Through65Apply` extends those provisions to names declared under Chapter II of P-44.1. Checked qualifying register. | `20110214` / `20110214` |
| C-11, s. 67 | `section67SpecificElementPermitted` covers family and place names, artificial letter, syllable or figure combinations, and expressions taken from other languages, subject to governing legislation and regulations. Checked other-language expression. | `19991022` / `19991022` |
| C-11, s. 68 | `section68NonFrenchNameUsePermitted` covers accompanied versions with French at least as prominent, public signage or advertising subject to s. 58, and exclusively other-language documents. Checked each branch. | `19991022` / `19991022` |
| C-11, s. 68.1 | `section68_1SignCompliant` covers markedly predominant French on public signs visible outside premises where an enterprise name contains an expression from another language under s. 67, including signs otherwise compliant under s. 68. Checked insufficient predominance. | `20250601` / `20250601` |
| C-11, s. 69 | Repealed. | `19990401` / `19990401` |
| C-11, s. 70 | `section70LegacyHealthOrSocialServiceNamePermitted` covers non-French health or social service names adopted before August 26, 1977, with French version added. Checked missing French version. | `19990401` / `19990401` |
| C-11, s. 71 | `section71EthnicGroupOrganizationNamePermitted` covers non-profit group-language name with French version where exclusively devoted to qualifying cultural development or interests. Checked missing qualifying purpose. | `19990401` / `19990401` |
| C-11, s. 72 | `section72RuleApplies`, `section72InstructionCompliant` cover French instruction at kindergarten, elementary and secondary levels for Schedule I school bodies and accredited private services, division exceptions, and English learning under Education Act s. 447 regulation. Checked unaccredited service and regulated English instruction. | `20220601` / `20220601` |
| C-11, s. 73 | `section73MayReceiveEnglishInstruction` covers parental request, Canadian-parent education, qualifying child's education, and sibling route. Checked major-part condition, parental citizenship and requested versus unrequested sibling routes. Paragraphs 3–5 are repealed in both official texts. | `20101022` / `20101022` |
| C-11, s. 73.1 | `section73_1GovernmentMaySetFramework`, `section73_1DesignatedPersonMustApplyFramework` cover the joint recommendation and assessment framework for s. 73, including weighting, cutoffs and presumption or deeming. Checked recommendation and application. | `20220601` / `20220601` |

## Remaining work

Determine French-name and prominence requirements from applicable regulations, enterprise and document classifications, historical incorporation status, and how ss. 67, 68 and 68.1 apply to a given sign. Verify school body and educational service accreditation, qualifying exceptions, citizenship, relationships and instructional history. The model accepts classified findings on the major part of instruction and does not compute a statutory assessment score. Apply the actual s. 73.1 regulation and relevant constitutional and transitional law. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-11#se:61)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-11#se:61)
· [Model](../../QuebecLaw/FrenchLanguage/EnterpriseNamesAndInstruction.lean)
· [Examples](../../QuebecLaw/FrenchLanguage/EnterpriseNamesAndInstructionExamples.lean)
