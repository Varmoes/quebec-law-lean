# Naskapi and Cree police

[Police Act](README.md) · [Coverage home](../README.md)

Seventeen provisions have partial Lean models, and sections 97 and 101 are repealed. Dates and IDs identify the official archived bilingual XML entries.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| P-13.1, s. 94 | Naskapi police status and two oath administrators. `naskapiMemberIsPoliceOfficer`, `compliantNaskapiOaths` | `20090401` / `20090401` | `206341` / `205862` | Verify membership and Schedule A and B administration. |
| P-13.1, s. 95 | Standards by approved bylaw, police agreements, fallback agreement terms, and precedence. `naskapiBylawMaySetStandard`, `naskapiAgreementMaySetPoliceTerms`, `naskapiInstrumentPrevailsOverCorrespondingPoliceLaw` | `20090401` / `20090401` | `206342` / `205863` | Verify statutory minima, approval, actual agreements and priority of corresponding provisions. |
| P-13.1, s. 96 | Permitted concurrent Kativik membership. `naskapiMemberMayAlsoServeKativik` | `20000616` / `20000616` | `206343` / `205864` | Verify authorization and actual membership. |
| P-13.1, s. 97 | Repealed.  | `20090401` / `20090401` | `206344` / `205865` | Historical versions are pending. |
| P-13.1, s. 98 | Kativik exclusivity in Naskapi territory subject to section 50. `kativikExclusivePoliceJurisdiction` | `20000616` / `20000616` | `206345` / `205866` | Establish boundaries and section 50 application. |
| P-13.1, s. 99 | Category IA-N and Category III within its perimeter, delimitation and deemed territory. `naskapiTerritoryWithinSections48And69`, `deemedNaskapiMunicipalTerritoryFor49ThirdParagraph` | `20000616` / `20000616` | `206346` / `205867` | Establish land classification, maps and referenced section effects. |
| P-13.1, s. 100 | Ministerial agreement for Sûreté services and two ministerial approvals for eligible agreement bylaws. `naskapiMayArrangeSureteServices`, `naskapiAgreementBylawApproved` | `20140101` / `20140101` | `206347` / `205868` | Establish authority, jurisdiction, agreements and actual approvals. |
| P-13.1, s. 101 | Repealed.  | `20090401` / `20090401` | `206348` / `205869` | Historical versions are pending. |
| P-13.1, s. 102 | Submission for budget approval and sums required under approved budget. `policeBudgetSubmissionRequired`, `ministerMustPayApprovedPoliceFunding` | `20000616` / `20000616` | `206349` / `205870` | Establish covered municipality and budget evidence. |
| P-13.1, s. 102.1 | Establishment and maintenance authority and municipal treatment on establishment. `creeNationGovernmentMayEstablishAndMaintainRegionalPolice`, `creeNationGovernmentDeemedMunicipality` | `20140101` / `20140101` | `206710` / `206231` | Determine actual establishment and necessary adaptations. |
| P-13.1, s. 102.2 | Cree village force amalgamation and personnel integration, plus Oujé-Bougoumou force abolition and regional coverage. `regionalTransitionEffects` | `20090401` / `20090401` | `206711` / `206232` | Verify the historical trigger. The English expressly attributes establishment to the Cree Regional Authority. |
| P-13.1, s. 102.3 | Appointment, notice and oaths before the correct administrator. `compliantCreeRegionalAppointment`, `compliantCreeRegionalOaths` | `20140101` / `20140101` | `206712` / `206233` | Establish appointments, notice and oaths. |
| P-13.1, s. 102.4 | Agreed recruitment terms additional to section 115 requirements. `additionalCreeHiringStandardApplicable` | `20140101` / `20140101` | `206713` / `206234` | Identify agreement terms and statutory baseline. |
| P-13.1, s. 102.5 | Government consent for placement under another body. `mayPlaceCreeRegionalForceUnderAnotherBody` | `20140101` / `20140101` | `206714` / `206235` | Determine authorization and intended recipient. |
| P-13.1, s. 102.6 | Land categories, water midpoint and distance restrictions, and agreed roads and adjacent areas. `creeRegionalJurisdictionOnLand`, `mayExerciseCreeJurisdictionOnWaters`, `creeRegionalRoadOrAdjacentLandCovered` | `20140101` / `20140101` | `206715` / `206236` | Resolve R-13.1 boundaries, survey measurements and agreements, including the water midpoint classification. |
| P-13.1, s. 102.7 | Shared extraperimeter services after consultation with Sûreté jurisdiction protected in the listed areas. `compliantSharedServicesArrangement`, `sharedServicesAgreementMayAlterSureteJurisdiction` | `20140101` / `20140101` | `206716` / `206237` | Establish maps, historical locality boundaries and consultation terms. |
| P-13.1, s. 102.8 | Services under the Act and intergovernmental agreement. `compliantCreeRegionalServices` | `20140101` / `20140101` | `206717` / `206238` | Resolve actual obligations, services and agreement. |
| P-13.1, s. 102.9 | Ministerial agreement for Sûreté coverage in all or part of section 102.6 territory. `creeGovernmentMayArrangeSureteServices` | `20140101` / `20140101` | `206718` / `206239` | Determine actual arrangements and authorized service scope. |
| P-13.1, s. 102.10 | Discretionary committee creation and regional police administrative assignments. `creeGovernmentMayCreatePublicSecurityCommittee`, `mayAssignPublicSecurityCommitteeFunction` | `20140101` / `20140101` | `206719` / `206240` | Verify creation and mandates. |

## Verification

[Lean model](../../QuebecLaw/Police/NaskapiAndCreePolice.lean) · [Checked examples](../../QuebecLaw/Police/NaskapiAndCreePoliceExamples.lean)

The examples cover distinct oath administrators, both approval requirements, land limits, Oujé-Bougoumou succession, the water width and distance thresholds, and protected Sûreté jurisdiction. The model uses classified territory and agreement inputs. Geospatial boundary calculations remain pending. Legal review is pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/P-13.1#se:94) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/P-13.1#se:94)
