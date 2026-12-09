# Co-ownership fractions and declaration

[Property](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 1045 | Presumption concerning non-structural separating partitions or walls between private and common portions or between private portions. The French text calls the wall shared (*mitoyen*). | `article1045PresumedSharedWall`, checked private/common boundary and structural exclusion. | `19990401` / `19990401` |
| CCQ-1991, art. 1046 | Co-owner has undivided ownership of common portions with share equal to relative value of fraction. | `article1046UndividedOwnershipInCommonPortions`, `article1046CommonShare`; checked status and share. | `19990401` / `20160406` |
| CCQ-1991, art. 1047 | Whole or partial alienation of distinct fraction includes attached common share and applicable right to restricted-use common portions. | `article1047FractionAlienationIncludes`, checked partial alienation and both attachments. | `19990401` / `19990401` |
| CCQ-1991, art. 1048 | Appurtenant common share cannot be separately alienated or subjected to partition action. | `article1048SeparationBarApplies`, checked partition. | `19990401` / `20140501` |
| CCQ-1991, art. 1049 | Alienation of divided part needs prior declaration and cadastral plan changes creating and identifying new fraction with relative value, or recording contiguous boundary changes. | `article1049AlienationPrerequisitesMet`, checked separate cadastral number and boundary route. | `20001205` / `20020613` |
| CCQ-1991, art. 1050 | Separate fractions for property assessment and taxation. Syndicate impleaded on judicial challenge by co-owner. | `article1050SeparateFractionPurposes`, `article1050SyndicateMustBeImpleaded`; checked both purposes and impleading. | `19990401` / `20160406` |
| CCQ-1991, art. 1051 | Existing whole-immovable hypothec, accessory security or prior claim divided at declaration registration by relative value or established alternate proportion, despite articles 2650 and 2662. | `article1051DivisionProportion`, checked alternative and whole-immovable condition. | `19990401` / `20160406` |
| CCQ-1991, art. 1052 | Declaration comprises constituting act, bylaws and fraction description. | `article1052DeclarationComplete`, checked missing description. | `19990401` / `19990401` |
| CCQ-1991, art. 1053 | Constituting act sets destinations, relative values and method, expense shares and votes, board and meeting powers and duties, agreements and applicable penal clauses. | `article1053ConstitutingActComplete`, checked omission of value or method. | `20200110` / `20200110` |
| CCQ-1991, art. 1054 | Bylaws govern enjoyment, use, maintenance, operation, administration, and assessment and collection of common expenses. | `article1054BylawsComplete`, checked all categories. | `19990401` / `20151101` |
| CCQ-1991, art. 1055 | Cadastral descriptions and real rights charging or benefiting immovable, excluding hypothecs and accessory additional security. | `article1055RealRightRequiredInDescription`, `article1055DescriptionComplete`; checked exclusion and completeness. | `19990401` / `20151101` |
| CCQ-1991, art. 1056 | Restriction needs justification by destination, characteristics or location. | `article1056RestrictionPermitted`, checked location ground. | `19990401` / `19990401` |
| CCQ-1991, art. 1057 | Bylaws or amendments opposable to lessee or occupant upon copy given by co-owner or, in default, syndicate. | `article1057Opposable`, checked syndicate delivery and absence of delivery. | `19990401` / `19990401` |
| CCQ-1991, art. 1058 | Holding or alienating fraction for periodic successive enjoyment needs express authorization and terms covering fractions, occupancy periods, maximum holders, rights and duties. | `article1058HoldingOrAlienationPermitted`, checked missing maximum. | `19990401` / `20140501` |
| CCQ-1991, art. 1059 | Notarial act en minute for declaration and constituting act or fraction-description amendments. Declaration signatures of all owners, relevant holder of emphyteusis or superficies and hypothecary creditors. Syndicate signs amendments. | `article1059FormSatisfied`, checked creditor signature and amendment. | `19990401` / `20140501` |
| CCQ-1991, art. 1060 | Exclusive French land filing, common and private numbers for declaration, and common number for amendments unless directly affecting a private portion. Bylaw amendments explicit in minutes or written resolution, exclusively French and filed with syndicate. Applicable emphyteuta or superficiary gives owner notice of registration. | `article1060LandRegisterEntryScope`, `article1060LandFilingCompliant`, `article1060BylawAmendmentCompliant`, `article1060NoticeToOwnerRequired`; checked private impact, French and notice. | `20220601` / `20220601` |
| CCQ-1991, art. 1061 | Registration for private portion also valid for attached common share without separate entry under common number. | `article1061RegistrationValidForAppurtenantShare`, checked absence of separate entry. | `19990401` / `20140501` |

## Remaining work

Establish structural status and the legal incidents of the shared-wall presumption, cadastral identity, relative value and rights assessed or registered against each fraction. Apply declaration requirements across instruments and actual qualified signatories. Determine restrictions justified by the immovable's destination, characteristics or location, and establish delivery and proof. For article 1060, determine which private portions are directly affected and applicable registration details and integrate registry and syndicate processes. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:1045)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1045)
· [Model](../../../QuebecLaw/Property/CoownershipFractionsAndDeclaration.lean)
· [Examples](../../../QuebecLaw/Property/CoownershipFractionsAndDeclarationExamples.lean)
