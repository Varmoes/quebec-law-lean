# Birth, marriage and civil union records

[Persons](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 111 | Birth attendant draws up the attestation, stating place, date and time of birth, child's sex, and birth parent's name and domicile. | `article111BirthAttestationCompliant`, missing time fails. | `20220608` / `20220608` |
| CCQ-1991, art. 112 | Copies for required declarants and separate copy transmitted without delay to the registrar. | `article112CopyDeliveryCompliant`, missing timely copy to registrar fails. | `20131206` / `20131206` |
| CCQ-1991, art. 113 | One or both parents declare to registrar within 30 days. Completed surrogacy project requires authentic notarized agreement copy plus copy of consent statement or document of death or incapacity before will was expressed. | `article113BirthDeclarationCompliant`, `article113SurrogacyDocumentsCompliant`; checked 30-day limit, death document, and agreement copy requirement. | `20240306` / `20240306` |
| CCQ-1991, art. 113.1 | Birth parent's duty to declare own filiation, subject to surrogacy filiation rules. | `article113_1BirthParentMustDeclareOwnFiliation`, checked displacement by special rules. | `20230606` / `20230606` |
| CCQ-1991, art. 114 | Parents declare own filiation, spouses can declare for the other when conception or birth occurs during union, and another declarant requires parental authorization. For de facto spouses, models affidavits, birth during or within 300 days after union, other applicable evidence, and registrar inquiry where needed. | `article114FiliationDeclarationPermitted`, `article114DeFactoAffidavitTiming`, `article114SummaryInvestigationRequired`; checked missing corroboration, authorization, day 300 versus 301, and inquiry. | `20220608` / `20220608` |
| CCQ-1991, art. 115 | Child's name, usual given name if multiple, sex, birth details, parents' names and domiciles, declarant relationship, and designation from the act of birth or option for parent designation. | `article115BirthDeclarationFields`, `article115Designation`; checked absent usual given name and parent designation. | `20230608` / `20230608` |
| CCQ-1991, art. 116 | Shelterer or custodian declares within 30 days when parents are unknown or prevented. Checks known details and note, surrogacy consent or substitute document, agreement copy or information held if copy inaccessible, and registrar access to depositary. | `article116CustodianMustDeclare`, `article116DeclarationCompliant`, `article116CustodianSurrogacyDocuments`, `article116RegistrarMayObtainAuthenticCopy`; checked late declaration and inaccessible-copy route with incapacity certificate. | `20240306` / `20240306` |
| CCQ-1991, art. 116.1 | Entry of child's sex cannot be conditioned on treatment or surgery for either attestation or declaration. | `article116_1SexEntryConditionPermitted`, checked prohibition. | `20220617` / `20220617` |
| CCQ-1991, art. 117 | Registrar determines unknown birth place, date and time from medical report and circumstantial presumptions. | `article117RegistrarDeterminationRequired`, `article117DeterminationBasis`; checked trigger and required bases. | `19990401` / `20140501` |
| CCQ-1991, art. 118 | Officiant declares marriage to registrar within 30 days of solemnization. | `article118MarriageDeclarationCompliant`, checked days 30 and 31. | `20180101` / `20180101` |
| CCQ-1991, art. 119 | Marriage declaration details for spouses, their births and union, parents, witnesses, and officiant including capacity and religious society where relevant. | `article119MarriageDeclarationFields`, checked incomplete officiant information. | `20220608` / `20220608` |
| CCQ-1991, art. 120 | Applicable publication dispensation, preexisting civil union, and court authorization for minor spouse. | `article120MarriageDeclarationAdditionalFields`, checked missing court authorization entry. | `20160608` / `20160608` |
| CCQ-1991, art. 121 | Marriage declaration signed by officiant, spouses and witnesses. | `article121DeclarationSigned`, checked missing witness signatures. | `19990401` / `19990401` |
| CCQ-1991, art. 121.1 | Civil union declaration to registrar without delay by the officiant. | `article121_1CivilUnionDeclarationCompliant`, checked delay. | `20020624` / `20020624` |
| CCQ-1991, art. 121.2 | Civil union declaration covers spouses, their births and union, parents, witnesses and officiant, with applicable religious society and dispensation. | `article121_2CivilUnionDeclarationFields`, checked missing applicable dispensation. | `20220608` / `20220608` |
| CCQ-1991, art. 121.3 | Civil union declaration signed by officiant, spouses and witnesses. | `article121_3DeclarationSigned`, checked all required parties sign. | `20020624` / `20020624` |

## Remaining work

Establish personal status, authorization and applicable filiation rules. Verify identity, the validity and authenticity of surrogacy documents, consent under article 541.9, death and incapacity, and the registrar's inquiry and procurement procedures. Article 114 keeps the first paragraph's conception-or-birth during-union condition separate from the second paragraph's affidavit timing test. Determine their operation together on actual facts and establish applicable supporting evidence. Determine when deadlines start, their legal computation and what counts as action without delay. Validate documents, particulars, sex entries, statutory exceptions, witness qualification and signatures. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:111)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:111)
· [Model](../../../QuebecLaw/Persons/BirthAndUnionRecords.lean)
· [Examples](../../../QuebecLaw/Persons/BirthAndUnionRecordsExamples.lean)
