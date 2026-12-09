# Civil administration communications, work and contracts

[French language](README.md) · [Coverage home](../README.md)

Twenty operative provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata. The bilingual consolidation also reports an interim judicial suspension for English-language school boards at sections 21, 21.3, 21.7 and 21.11, subject to the stated exception when a partner or contracting party requires French. The models take the order's continued force as a factual input.

| Provision | Modeled scope and checked examples | Publisher date FR / EN |
|---|---|---|
| C-11, s. 17 | `section17WrittenInterAdministrationCommunicationCompliant` requires French exclusively for inter-administration written communications. Checked non-French communication. | `19990401` / `19990401` |
| C-11, s. 18 | `section18InternalCommunicationCompliant` covers oral and written internal communications, including s. 18.2 exception. Checked oral exception. | `20230601` / `20230601` |
| C-11, s. 18.1 | `section18_1PersonnelCommunicationCompliant` covers oral or written work communications among agency personnel. Checked absence of exception. | `20230601` / `20230601` |
| C-11, s. 18.2 | `section18_2OtherLanguagePermitted` tracks exercise of another-language option granted by the division. Checked no option. | `20230601` / `20230601` |
| C-11, s. 19 | `section19AssemblyRecordCompliant` covers deliberative assembly notices, agendas and minutes. Checked minutes. | `20230601` / `20230601` |
| C-11, s. 20 | `section20Applies`, `section20StaffingKnowledgeCompliant`, `section20AgencyCriteriaDutyComplied`, `section20OfficeResponseAvailable` cover French knowledge, verification criteria and approval, Office powers and recognized-body exception. Checked recognition, promotion, submission and unsatisfactory criteria. | `20021001` / `20021001` |
| C-11, s. 20.1 | `section20_1PublicationCompliant` covers three-month publication of positions requiring other-language knowledge for access or retention and where desirable. Checked missing desirable-position information. | `20220601` / `20220601` |
| C-11, s. 21 | `section21DefaultLanguageCompliant` covers exclusive French and bilingual loan or risk-management exceptions. `schoolBoardSuspensionApplies` handles reported suspension. Checked loan, subcontract and school board situations. | `20230601` / `20230601` |
| C-11, s. 21.1 | `section21_1LanguageCompliant` requires French for listed domestic intergovernmental and international agreements with optional other version. Checked exclusively non-French agreement. | `20230601` / `20230601` |
| C-11, s. 21.2 | `section21_2IndigenousAffairsAgreementLanguageCompliant` covers M-30 section 3.48 agreements in French with optional other version. Checked bilingual version. | `20230601` / `20230601` |
| C-11, s. 21.3 | `section21_3GoverningSource` applies source provision to classified writings, and `section21_3CommunicationExemptFrom16And16_1` addresses communications. `schoolBoardSuspensionApplies` covers the reported suspension and partner demand exception. | `20230601` / `20230601` |
| C-11, s. 21.4 | `section21_4OtherVersionMayBeAttached` covers four Québec contracting-party categories and any additional regulated situation, with State as defined by CCQ article 3077. Checked Québec condition and nonresident counterparty. | `20230601` / `20230601` |
| C-11, s. 21.5 | `section21_5ExclusivelyOtherLanguagePermitted` covers contracts made outside Québec, qualifying regulated clearinghouse and platform transactions, non-consumer restriction for other movables, and no-equivalent insurance. Checked consumer restriction and uncommon insurance. | `20230601` / `20230601` |
| C-11, s. 21.6 | `section21_6ExclusivelyOtherLanguagePermitted` covers related writings for 21.5 contracts, consent and evidentiary status for 21 contracts, and qualifying initial communications under 21.4 first paragraph subparagraph 1. Checked agency consent and initiation route. | `20230601` / `20230601` |
| C-11, s. 21.7 | `section21_7FrenchVersionRequiredForPersonnel` covers French version for personnel who need it by function, excluding negotiators and drafters. `schoolBoardSuspensionApplies` covers interim status. Checked participation exception and order no longer in force. | `20230601` / `20230601` |
| C-11, s. 21.8 | `section21_8OtherLanguageAndExemptionFrom16And16_1` covers necessary written communications to conclude contracts or agreements eligible for that language and disapplication of ss. 16 and 16.1. Checked contract language gate. | `20230601` / `20230601` |
| C-11, s. 21.9 | `section21_9LanguageCompliant` covers permit, subsidy and authorization writings. French requirement subject to adapted ss. 21.4 and 21.6 and regulations. Checked attachment and exclusive language. | `20230601` / `20230601` |
| C-11, s. 21.10 | `section21_10SupplyProductRequirementsMet` covers s. 51 French inscriptions and applicable ss. 52.1 or 54 for qualifying procurement contracts under C-65.1. Checked product requirement. | `20230601` / `20230601` |
| C-11, s. 21.11 | `section21_11AgencyObtainedServiceCompliant` covers French for non-public contracted services or agency-equivalent Charter obligations for public services. `schoolBoardSuspensionApplies` covers interim status. Checked public service and order gate. | `20230601` / `20230601` |
| C-11, s. 21.12 | `section21_12ProductException`, `section21_12ServiceException` cover unavailable compliant goods and inability to provide non-public service in French. Checked product availability and public-service exclusion. | `20230601` / `20230601` |

## Remaining work

Establish agency, communication and agreement classifications, applicable French knowledge standards and publication categories. Connect the baseline contract and writing rules to exceptions using actual procurement facts, applicable regulations and other statutes. Determine authentic or prevailing documents, counterparty domiciles and language status, service availability, and comparable products. Verify the current effect and scope of the English-language school board court order and partner-demand exception before applying the modeled suspension. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-11#se:17)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-11#se:17)
· [Model](../../QuebecLaw/FrenchLanguage/AdministrationCommunicationsAndContracts.lean)
· [Examples](../../QuebecLaw/FrenchLanguage/AdministrationCommunicationsAndContractsExamples.lean)
