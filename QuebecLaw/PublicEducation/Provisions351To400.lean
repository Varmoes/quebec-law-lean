/-! Partial models for I-13.3 archive positions 351–400. -/

namespace QuebecLaw.PublicEducation.Provisions351To400

/-- Section 198. Appointment and five-year term ceiling. -/
def directorGeneralAppointmentWithinLimit (applies : Prop) (governmentAppointed ministerRecommended localNeedsConsidered : Prop) (years : Nat) : Prop :=
  applies ∧ (governmentAppointed ∧ ministerRecommended ∧ localNeedsConsidered ∧ years ≤ 5)

/-- Section 198.1. Government sets compensation, benefits and employment terms. -/
def governmentDeterminesDirectorTerms (applies : Prop) (schoolServiceCentreDirectorGeneral : Prop) : Prop :=
  applies ∧ (schoolServiceCentreDirectorGeneral)

/-- Section 198.2. Designation under regulation and prescribed cases for multiple assistants. -/
def assistantDesignationPermitted (applies : Prop) (designatedByDirector followsSection451Regulation multipleAssistants prescribedMultipleCase : Prop) : Prop :=
  applies ∧ (designatedByDirector ∧ followsSection451Regulation ∧ (multipleAssistants → prescribedMultipleCase))

/-- Section 198.3. Training as soon as possible on assuming office. -/
def newDirectorTrainingRequired (applies : Prop) (directorOrAssistant tookOffice section4595Training : Prop) : Prop :=
  applies ∧ (directorOrAssistant ∧ tookOffice ∧ section4595Training)

/-- Section 199. Director and assistant cannot join governing board of school or centre under their school service centre. -/
def directorBoardMembershipProhibited (applies : Prop) (directorOrAssistant educationalInstitutionUnderCentre : Prop) : Prop :=
  applies ∧ (directorOrAssistant ∧ educationalInstitutionUnderCentre)

/-- Section 201. At least two meetings annually with covered municipalities. -/
def municipalMeetingCountMet (applies : Prop) (coveredMunicipality : Prop) (annualMeetings : Nat) : Prop :=
  applies ∧ (coveredMunicipality ∧ 2 ≤ annualMeetings)

/-- Section 201.1. Consent exception to exclusivity. -/
def assistantOutsideRolePermitted (applies : Prop) (assistantDirectorGeneral directorGeneralConsent : Prop) : Prop :=
  applies ∧ (assistantDirectorGeneral ∧ directorGeneralConsent)

/-- Section 201.2. Conflict sanction and prompt disposal or renunciation exception. -/
def conflictSanctionsAvailable (applies : Prop) (directorOrAssistant conflictingEnterpriseInterest successionOrGift promptRenunciationOrDisposal : Prop) : Prop :=
  applies ∧ (directorOrAssistant ∧ conflictingEnterpriseInterest ∧ ¬ (successionOrGift ∧ promptRenunciationOrDisposal))

/-- Section 202. Accountability to board for management. -/
def directorMustRenderAccount (applies : Prop) (directorGeneral schoolServiceCentreBoard : Prop) : Prop :=
  applies ∧ (directorGeneral ∧ schoolServiceCentreBoard)

/-- Section 203. Interim director during vacancy. -/
def interimDirectorRouteAvailable (applies : Prop) (directorVacancy eligibleAssistant replacementAppointed : Prop) : Prop :=
  applies ∧ (directorVacancy ∧ eligibleAssistant ∧ ¬ replacementAppointed)

/-- Section 204. Ordinary territorial, placement and cross-territory service routes, and separate vocational or adult route. -/
def ordinaryServiceJurisdiction (applies : Prop) (territorialResident coveredPlacementOrCustody outOfTerritoryResidentServed : Prop) : Prop :=
  applies ∧ (territorialResident ∨ coveredPlacementOrCustody ∨ outOfTerritoryResidentServed)

/-- Section 204. Ordinary territorial, placement and cross-territory service routes, and separate vocational or adult route. -/
def vocationalOrAdultJurisdiction (applies : Prop) (entitled wantsEnrollment : Prop) : Prop :=
  applies ∧ (entitled ∧ wantsEnrollment)

/-- Section 205. English instruction entitlement and election both required. -/
def englishCentreJurisdiction (applies : Prop) (legallyEntitledToEnglishInstruction electsEnglishCentre : Prop) : Prop :=
  applies ∧ (legallyEntitledToEnglishInstruction ∧ electsEnglishCentre)

/-- Section 207. Election through application or qualifying homeschool notice persists until changed. -/
def englishCentreElectionInForce (applies : Prop) (admissionApplication qualifyingHomeschoolNotice newElection : Prop) : Prop :=
  applies ∧ ((admissionApplication ∨ qualifyingHomeschoolNotice) ∧ ¬ newElection)

/-- Section 207.1. Mission components. -/
def missionDeliveryComponents (applies : Prop) (establishesInstitutions supportsAccessToGoodsAndServices promotesQualityAndSuccess : Prop) : Prop :=
  applies ∧ (establishesInstitutions ∧ supportsAccessToGoodsAndServices ∧ promotesQualityAndSuccess)

/-- Section 207.2. Contribution to required attendance within statutory scope. -/
def attendanceContributionDuty (applies : Prop) (childSchoolAttendanceRequired contributionWithinAct : Prop) : Prop :=
  applies ∧ (childSchoolAttendanceRequired ∧ contributionWithinAct)

/-- Section 208. Ordinary duty with verified exceptional relief for placements. -/
def serviceProvisionDuty (applies : Prop) (withinJurisdiction entitledServices relievedByMinister : Prop) : Prop :=
  applies ∧ (withinJurisdiction ∧ entitledServices ∧ ¬ relievedByMinister)

/-- Section 209. Delegated organization under agreement. -/
def organizationMayBeEntrusted (applies : Prop) (resourcesInsufficientOrParentRequestGranted qualifyingAgreement asNearResidenceAsPossible : Prop) : Prop :=
  applies ∧ (resourcesInsufficientOrParentRequestGranted ∧ qualifyingAgreement ∧ asNearResidenceAsPossible)

/-- Section 209.0.1. Timely sharing of necessary student information with receiving institution. -/
def studentTransferDisclosureRequired (applies : Prop) (notifiedOfCoveredAdmission currentStudent informationNecessary : Prop) : Prop :=
  applies ∧ (notifiedOfCoveredAdmission ∧ currentStudent ∧ informationNecessary)

/-- Section 209.1. Ordinary publication window and minimum meeting notice. -/
def ordinarySuccessPlanPublicationWindowMet (applies : Prop) (sentToMinister : Prop) (daysAfterSending : Nat) : Prop :=
  applies ∧ (sentToMinister ∧ 60 ≤ daysAfterSending ∧ daysAfterSending ≤ 90)

/-- Section 209.1. Ordinary publication window and minimum meeting notice. -/
def successPlanMeetingNoticeTimely (applies : Prop) (dateTimeAndPlaceInNotice : Prop) (daysBeforeMeeting : Nat) : Prop :=
  applies ∧ (dateTimeAndPlaceInNotice ∧ 10 ≤ daysBeforeMeeting)

/-- Section 209.2. Compliance with Minister's §459.3 terms. -/
def strategicPlanningTermsCompliedWith (applies : Prop) (allTermsUnder4593Satisfied : Prop) : Prop :=
  applies ∧ (allTermsUnder4593Satisfied)

/-- Section 210. Default centre language match for services where the two languages are exhaustive. -/
def ordinaryServiceLanguageCompliant (applies : Prop) (centreFrench centreEnglish servicesFrench servicesEnglish : Prop) : Prop :=
  applies ∧ ((centreFrench ∧ servicesFrench) ∨ (centreEnglish ∧ servicesEnglish))

/-- Section 210.1. Safe learning environment and support for principals. -/
def safeLearningEnvironmentDutiesMet (applies : Prop) (healthySecureAndFreeFromBullyingOrViolence principalsSupported : Prop) : Prop :=
  applies ∧ (healthySecureAndFreeFromBullyingOrViolence ∧ principalsSupported)

/-- Section 211. Consultation and transmission for three-year plan prepared annually. -/
def annualImmovablesPlanProceduralRequirements (applies : Prop) (intersectingMunicipalitiesAndCommunitiesConsulted threeYearPlanEstablished planTransmittedToAllConsulted : Prop) : Prop :=
  applies ∧ (intersectingMunicipalitiesAndCommunitiesConsulted ∧ threeYearPlanEstablished ∧ planTransmittedToAllConsulted)

/-- Section 211.1. School democracy policy, with student representation. -/
def studentDemocracyPolicyCompliant (applies : Prop) (ministerialDirectionsMet adoptedPolicy representationWithCentreBoard : Prop) : Prop :=
  applies ∧ (ministerialDirectionsMet ∧ adoptedPolicy ∧ representationWithCentreBoard)

/-- Section 212. Policy prerequisite consultation. -/
def schoolChangePolicyAdoptionRequirements (applies : Prop) (ministerialDirectionsMet publicConsultation parentsCommitteeConsulted : Prop) : Prop :=
  applies ∧ (ministerialDirectionsMet ∧ publicConsultation ∧ parentsCommitteeConsulted)

/-- Section 212.1. Policy adoption on committee proposal. -/
def financialContributionPolicyRequired (applies : Prop) (parentsCommitteeProposed coveredDocumentsAndObjects : Prop) : Prop :=
  applies ∧ (parentsCommitteeProposed ∧ coveredDocumentsAndObjects)

/-- Section 212.2. Oversight of permitted contributions and conditions. -/
def institutionFinancialContributionOversightMet (applies : Prop) (conditionsCompliedWith noUnauthorizedFinancialContribution : Prop) : Prop :=
  applies ∧ (conditionsCompliedWith ∧ noUnauthorizedFinancialContribution)

/-- Section 212.3. Oversight for conformity of school and centre conduct rules. -/
def institutionConductRulesOversightMet (applies conductRuleDutyInForce : Prop) (rulesComplyWithAct applicableMinisterialRegulationsFollowed : Prop) : Prop :=
  applies ∧ conductRuleDutyInForce ∧ rulesComplyWithAct ∧ applicableMinisterialRegulationsFollowed

/-- Section 213. Selected instructional agreement conditions. -/
def instructionServiceAgreementCoreConditions (applies : Prop) (written qualifyingProvider eligibleEducationLevelCodeOfEthicsAndConsultationMet : Prop) : Prop :=
  applies ∧ (written ∧ qualifyingProvider ∧ eligibleEducationLevelCodeOfEthicsAndConsultationMet)

/-- Section 214. Agreement counterparty and approval gates, plus equivalence for entitled services. -/
def intergovernmentalServiceAgreementGate (applies : Prop) (qualifyingCounterpart applicableApprovalAndConditions entitledEducationalServices ministerFindsEquivalent : Prop) : Prop :=
  applies ∧ (qualifyingCounterpart ∧ applicableApprovalAndConditions ∧ (entitledEducationalServices → ministerFindsEquivalent))

/-- Section 214.1. Agreement duty with territorial authority. -/
def policeAgreementRequired (applies : Prop) (schoolServiceCentre competentPoliceAuthorityInTerritory : Prop) : Prop :=
  applies ∧ (schoolServiceCentre ∧ competentPoliceAuthorityInTerritory)

/-- Section 214.2. Agreement duty for student services after bullying or violence report. -/
def healthNetworkAgreementRequired (applies : Prop) (schoolServiceCentre santeQuebecOrOtherNetworkBody postReportStudentServices : Prop) : Prop :=
  applies ∧ (schoolServiceCentre ∧ santeQuebecOrOtherNetworkBody ∧ postReportStudentServices)

/-- Section 214.3. Agreement and necessary information sharing for educational neglect response. -/
def educationalNeglectAgreementCompliant (applies : Prop) (santeQuebecTerritorialYouthProtection coveredNeglectReport cooperativeMonitoring continuityAndJointAction shareNecessaryInformation : Prop) : Prop :=
  applies ∧ (santeQuebecTerritorialYouthProtection ∧ coveredNeglectReport ∧ cooperativeMonitoring ∧ continuityAndJointAction ∧ shareNecessaryInformation)

/-- Section 214.4. Annual management and accountability agreement. -/
def managementAgreementRequired (applies : Prop) (schoolServiceCentre annualAgreementWithMinister : Prop) : Prop :=
  applies ∧ (schoolServiceCentre ∧ annualAgreementWithMinister)

/-- Section 215. Written agreement and safety provisions. -/
def extracurricularAgreementCoreConditions (applies : Prop) (coveredAgreement written antiBullyingAndViolenceMeasures : Prop) : Prop :=
  applies ∧ (coveredAgreement ∧ written ∧ antiBullyingAndViolenceMeasures)

/-- Section 215.1. Authorization and written contract. -/
def collegeAssociationContractGate (applies : Prop) (generalAndVocationalCollege ministerAuthorized ministerConditionsMet written : Prop) : Prop :=
  applies ∧ (generalAndVocationalCollege ∧ ministerAuthorized ∧ ministerConditionsMet ∧ written)

/-- Section 215.2. Resource-sharing duty where efficiency and mission criteria met. -/
def resourceSharingMustBeFacilitated (applies : Prop) (eligibleBodies helpsMissionAndEfficiencyCostBenefit : Prop) : Prop :=
  applies ∧ (eligibleBodies ∧ helpsMissionAndEfficiencyCostBenefit)

/-- Section 215.3. Written delegation needed for another centre's service agreement. -/
def serviceAgreementDelegationPermitted (applies : Prop) (anotherCentreAgreedToProvideServices written eligibleDelegate scopeNeededToImplement : Prop) : Prop :=
  applies ∧ (anotherCentreAgreedToProvideServices ∧ written ∧ eligibleDelegate ∧ scopeNeededToImplement)

/-- Section 216. Nonresident contribution and exceptional grounds. -/
def nonresidentContributionRequired (applies : Prop) (nonresident notFreeUnderSection31 establishedBudgetRulesMet exempted : Prop) : Prop :=
  applies ∧ (nonresident ∧ notFreeUnderSection31 ∧ establishedBudgetRulesMet ∧ ¬ exempted)

/-- Section 216. Nonresident contribution and exceptional grounds. -/
def studentExemptionGroundsMet (applies : Prop) (request humanitarianReason seriousPrejudice : Prop) : Prop :=
  applies ∧ (request ∧ (humanitarianReason ∨ seriousPrejudice))

/-- Section 217. Covered bodies and public consultations. -/
def consultationDutiesMet (applies : Prop) (requiredGoverningBoardsAndCommitteesConsulted prescribedPublicConsultationsHeld : Prop) : Prop :=
  applies ∧ (requiredGoverningBoardsAndCommitteesConsulted ∧ prescribedPublicConsultationsHeld)

/-- Section 218. Centre must facilitate school and centre educational projects. -/
def educationProjectFacilitationDuty (applies : Prop) (educationalProjectOfSchoolOrCentre : Prop) : Prop :=
  applies ∧ (educationalProjectOfSchoolOrCentre)

/-- Section 218.1. Information power on specified date and form. -/
def centreMayRequireInstitutionInformation (applies : Prop) (fromCentreInstitution deemedNecessaryForStatutoryFunctions : Prop) : Prop :=
  applies ∧ (fromCentreInstitution ∧ deemedNecessaryForStatutoryFunctions)

/-- Section 218.2. Corrective action after formal notice fails. -/
def centreMustTakeComplianceAction (applies : Prop) (institutionNoncompliant formalNoticeGiven noncomplianceContinues : Prop) : Prop :=
  applies ∧ (institutionNoncompliant ∧ formalNoticeGiven ∧ noncomplianceContinues)

/-- Section 219. Ministerial information requests exclude M-15 §6.8 data. -/
def centreTransmissionDuty (applies : Prop) (ministerRequestedForStatutoryFunctions informationExcludedUnderM15Section68 : Prop) : Prop :=
  applies ∧ (ministerRequestedForStatutoryFunctions ∧ ¬ informationExcludedUnderM15Section68)

/-- Section 219.1. Delivery of ministerial document to addressed recipients. -/
def centreMustSendMinisterDocument (applies : Prop) (ministerRequested addressedToParentOrStaff ministerialTermsMet : Prop) : Prop :=
  applies ∧ (ministerRequested ∧ addressedToParentOrStaff ∧ ministerialTermsMet)

/-- Section 220. Annual report publication and transmission by December 31. -/
def annualCentreReportPublicationTimely (applies : Prop) (sentToMinister published byDecember31 : Prop) : Prop :=
  applies ∧ (sentToMinister ∧ published ∧ byDecember31)

/-- Section 220.1. Annual meeting notice and report prior disclosure. -/
def annualPublicMeetingNoticeCompliant (applies : Prop) (section162ConcurrentMeeting annualReportAlreadyPublic noticeMentionsReportAndEventDetails : Prop) (daysBeforeMeeting : Nat) : Prop :=
  applies ∧ (section162ConcurrentMeeting ∧ annualReportAlreadyPublic ∧ noticeMentionsReportAndEventDetails ∧ 15 ≤ daysBeforeMeeting)

/-- Section 220.2. Excludes student or parent service complaints subject to P-32.01. -/
def centreComplaintProcedureApplies (applies : Prop) (complaintAboutCentreFunctions filedByStudentOrHomeschooledChildOrParent concernsTheirServices : Prop) : Prop :=
  applies ∧ (complaintAboutCentreFunctions ∧ ¬ (filedByStudentOrHomeschooledChildOrParent ∧ concernsTheirServices))

end QuebecLaw.PublicEducation.Provisions351To400
