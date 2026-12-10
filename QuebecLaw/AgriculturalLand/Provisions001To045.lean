namespace QuebecLaw.AgriculturalLand.Provisions001To045

/-- Section 1. Models the maple suitability presumption, sugar bush area, on-farm commercial classification and deemed regional county municipalities. -/
def mapleSuitabilityPresumed
    (hardwoodForestStand latestInventory : Prop) (mapleBasalAreaPercent : Nat) : Prop :=
  hardwoodForestStand ∧ latestInventory ∧ 40 ≤ mapleBasalAreaPercent

/-- Section 1.1. Identifies the combined statutory objectives. -/
def preservationObjective
    (lastingAgriculturalLandBase diverseAgriculturalModels sustainablePreservationAndDevelopment : Prop) : Prop :=
  lastingAgriculturalLandBase ∧ diverseAgriculturalModels ∧ sustainablePreservationAndDevelopment

/-- Section 2. The Government, its departments and agencies are subject to the Act. -/
def governmentBound
    (governmentOrGovernmentDepartmentOrAgency : Prop) : Prop :=
  governmentOrGovernmentDepartmentOrAgency

/-- Section 3. Commission jurisdiction over specified applications and duty to advise on ministerial referrals. -/
def commissionDecidesApplication
    (applicationUnderAct concernsLotUseSubdivisionAcquisitionAlienationOrInclusionExclusion : Prop) : Prop :=
  applicationUnderAct ∧ concernsLotUseSubdivisionAcquisitionAlienationOrInclusionExclusion

/-- Section 4. Membership ceiling, leadership and appointment term, and post-term case continuation by permission. -/
def commissionAppointmentsWithinLimits
    (members termYears : Nat) (presidentAndFiveVicePresidents governmentAppointed : Prop) : Prop :=
  members ≤ 16 ∧ termYears ≤ 5 ∧ presidentAndFiveVicePresidents ∧ governmentAppointed

/-- Section 5. Publication on establishment or relocation of headquarters. -/
def headOfficePublicationCompliant
    (establishedOrMoved publishedInGazette : Prop) : Prop :=
  establishedOrMoved → publishedInGazette

/-- Section 6. Three-member quorum. -/
def commissionHasQuorum
    (membersPresent : Nat) : Prop :=
  3 ≤ membersPresent

/-- Section 7. Single-member examination and decision power excludes mandatory advice. -/
def singleMemberMayDecide
    (withinCommissionJurisdiction adviceRequired : Prop) : Prop :=
  withinCommissionJurisdiction ∧ ¬ adviceRequired

/-- Section 8. Interested member must disclose in writing and abstain. -/
def memberConflictCompliant
    (hasInterest writtenDisclosureToPresident abstainedFromDecision : Prop) : Prop :=
  hasInterest → writtenDisclosureToPresident ∧ abstainedFromDecision

/-- Section 9. Personnel are subject to the Public Service Act. -/
def publicServiceActGoverns
    (commissionPersonnel : Prop) : Prop :=
  commissionPersonnel

/-- Section 10. Authority to engage necessary inspectors. -/
def commissionMayRetainInspector
    (necessaryForApplicationOfRelevantActOrRegulations : Prop) : Prop :=
  necessaryForApplicationOfRelevantActOrRegulations

/-- Section 10.1. Identification and certificate on request and good-faith immunity. -/
def inspectorIdentificationCompliant
    (inspectorOrInvestigator requested identified producedCommissionCertificate : Prop) : Prop :=
  inspectorOrInvestigator ∧ requested → identified ∧ producedCommissionCertificate

/-- Section 10.2. Eligible counterpart, subject, implementation and financing of agreement. -/
def municipalInspectionAgreementCompliant
    (municipalityOrCommunity inspectionProgramAppliesAct specifiesImplementation specifiesFinancing : Prop) : Prop :=
  municipalityOrCommunity ∧ inspectionProgramAppliesAct ∧ specifiesImplementation ∧ specifiesFinancing

/-- Section 11. Excludes §66(2) impact reduction measures and enforces ten-year minimum for farm tourism duration conditions. -/
def applicationConditionAllowed
    (appropriate impactReductionMeasureUnder66 conditionConcernsFarmTourismDuration : Prop) (durationYears : Nat) : Prop :=
  appropriate ∧ ¬ impactReductionMeasureUnder66 ∧ (conditionConcernsFarmTourismDuration → 10 ≤ durationYears)

/-- Section 12. Required general interest and evidenced regional context considerations. -/
def commissionConsiderationsCompliant
    (consideredPublicInterest proofOfRegionalCharacteristics consideredRegionalCharacteristics : Prop) : Prop :=
  consideredPublicInterest ∧ (proofOfRegionalCharacteristics → consideredRegionalCharacteristics)

/-- Section 13. Covered entities must furnish required information. -/
def informationDutyApplies
    (departmentMunicipalityCommunityOrPublicAgency commissionRequiresForFunctions : Prop) : Prop :=
  departmentMunicipalityCommunityOrPublicAgency ∧ commissionRequiresForFunctions

/-- Section 13.1. Deemed interest for an application under the specified chapter or division. -/
def certifiedAssociationHasInterest
    (certifiedAssociation coveredChapterOrDivision application : Prop) : Prop :=
  certifiedAssociation ∧ coveredChapterOrDivision ∧ application

/-- Section 14. Enforcement trigger, timing, notification and municipal copy. -/
def orderFormCompliant
    (knownContravention identifiedStatutoryOrder providedTimeOrPeriod noticeUnderCode copyToLocalMunicipality : Prop) : Prop :=
  knownContravention ∧ identifiedStatutoryOrder ∧ providedTimeOrPeriod ∧ noticeUnderCode ∧ copyToLocalMunicipality

/-- Section 14.1. Three exceptions to pre-notice and ten-day observation period, using the clearer French syntax. -/
def priorOrderNoticeCompliant
    (urgent irreparableAgriculturalLandDamageRisk contravenes27Or70 writtenPreNoticeUnderJ3 : Prop) (observationDays : Nat) : Prop :=
  ¬ (urgent ∨ irreparableAgriculturalLandDamageRisk ∨ contravenes27Or70) → writtenPreNoticeUnderJ3 ∧ 10 ≤ observationDays

/-- Section 15. Conditional access to filed records containing protected information and certification of copies. -/
def commercialRecordAccessAllowed
    (filedSubmissionContainsProtectedInformation listedRecipient costsPaid : Prop) : Prop :=
  filedSubmissionContainsProtectedInformation ∧ listedRecipient ∧ costsPaid

/-- Section 16. Good-faith protection against proceedings for official acts or omissions. -/
def commissionOfficialActImmunity
    (memberOrStaff inPerformanceOfDuties goodFaith : Prop) : Prop :=
  memberOrStaff ∧ inPerformanceOfDuties ∧ goodFaith

/-- Section 17. Textual bar and jurisdiction exception. -/
def statutoryJudicialReviewOrInjunctionBar
    (commissionOrMemberActingOfficially questionOfJurisdiction : Prop) : Prop :=
  commissionOrMemberActingOfficially ∧ ¬ questionOfJurisdiction

/-- Section 18.5. Correctable error and obvious inadvertence categories. -/
def commissionCorrectionAllowed
    (writingCalculationOrFormError decisionExceedsOrOmitsClaimByObviousInadvertence : Prop) : Prop :=
  writingCalculationOrFormError ∨ decisionExceedsOrOmitsClaimByObviousInadvertence

/-- Section 18.6. No tribunal proceeding and one of three qualifying review or cancellation grounds. -/
def commissionReviewAllowed
    (tribunalProceedingBrought qualifyingNewFact satisfactoryInabilityToPresentObservations invalidatingSubstantialOrProceduralDefect : Prop) : Prop :=
  ¬ tribunalProceedingBrought ∧ (qualifyingNewFact ∨ satisfactoryInabilityToPresentObservations ∨ invalidatingSubstantialOrProceduralDefect)

/-- Section 18.7. Premises and reasonable-time entry gate, with dwelling consent, and accompanying-person good-faith protection. -/
def inspectionEntryAllowed
    (inspector agriculturalZonePremises reasonableTime dwellingHouse occupantAuthorized : Prop) : Prop :=
  inspector ∧ agriculturalZonePremises ∧ reasonableTime ∧ (dwellingHouse → occupantAuthorized)

/-- Section 18.8. Duty of owner and persons found on site to assist inspections including authorized assistants. -/
def inspectionAssistanceDuty
    (ownerOrPersonFoundThere inspectorOrAuthorizedAccompanyingPerson performingCoveredDuties : Prop) : Prop :=
  ownerOrPersonFoundThere ∧ inspectorOrAuthorizedAccompanyingPerson ∧ performingCoveredDuties

/-- Section 18.9. Legal gates for proof-of-receipt request for relevant information or documents. -/
def inspectionInformationRequestAllowed
    (inspector personOrPartnership informationOrDocumentsRelatedToActOrRegulations proofOfReceiptAtSpecificTime : Prop) : Prop :=
  inspector ∧ personOrPartnership ∧ informationOrDocumentsRelatedToActOrRegulations ∧ proofOfReceiptAtSpecificTime

/-- Section 19. Institutional inquiry powers with imprisonment power expressly excluded. -/
def commissionInquiryPowersApply
    (inquiryNecessaryForFunctions powerWithinPublicInquiryCommissionAuthority powerToOrderImprisonment : Prop) : Prop :=
  inquiryNecessaryForFunctions ∧ powerWithinPublicInquiryCommissionAuthority ∧ ¬ powerToOrderImprisonment

/-- Section 19.1. Adoption by majority at president-called meeting on prescribed topics. -/
def proceduralBylawAdoptionAllowed
    (meetingCalledByPresident majorityOfCommissionMembers coveredProcedureDocumentsOrForms : Prop) : Prop :=
  meetingCalledByPresident ∧ majorityOfCommissionMembers ∧ coveredProcedureDocumentsOrForms

/-- Section 19.3. Periodic decision compilation publication. -/
def decisionPublicationCompliant
    (decisionCompilationPublishedPeriodically : Prop) : Prop :=
  decisionCompilationPublishedPeriodically

/-- Section 20. Annual June 30 delivery and 30-day tabling window from the applicable trigger. -/
def annualActivityReportCompliant
    (sentByJune30 describesPreviousYear includesMinisterPrescribedInformation : Prop) (elapsedTablingDays : Nat) : Prop :=
  sentByJune30 ∧ describesPreviousYear ∧ includesMinisterPrescribedInformation ∧ elapsedTablingDays ≤ 30

/-- Section 21. Commission must give the Minister requested activity information and reports. -/
def ministerialInformationDue
    (ministerRequiresInformationOrReport commissionActivities : Prop) : Prop :=
  ministerRequiresInformationOrReport ∧ commissionActivities

/-- Section 1(7). A qualifying stand covers at least four hectares. -/
def sugarBush (forestStand mapleSyrupSuitable : Prop)
    (areaHectaresNumerator areaHectaresDenominator : Nat) : Prop :=
  forestStand ∧ mapleSyrupSuitable ∧ 0 < areaHectaresDenominator ∧
    4 * areaHectaresDenominator ≤ areaHectaresNumerator

/-- Section 1(0.1). The producer's own production is primary, with other producers secondary. -/
def farmCommercialWorkDeemedAgricultural (producerOnOwnFarm
    storagePackagingProcessingOrSale ownProductsWithOtherProducersSecondary : Prop) : Prop :=
  producerOnOwnFarm ∧ storagePackagingProcessingOrSale ∧ ownProductsWithOtherProducersSecondary

inductive DeemedRcmCity where
  | gatineau | laval | mirabel | levis | montreal | quebec | longueuil
  deriving DecidableEq

/-- Section 1, final paragraphs. Identifies which deemed RCM cities act through their
agglomeration councils and use the corresponding statutory territory. -/
def usesAgglomerationAsRcm : DeemedRcmCity → Bool
  | .montreal | .quebec | .longueuil => true
  | _ => false

/-- Section 3. Advisory responsibility on referral by the Minister. -/
def ministerialAdviceDue (matterReferredByMinister : Prop) : Prop :=
  matterReferredByMinister

/-- Section 4. The president can permit continued examination and decision after expiry. -/
def postTermCaseContinuationAllowed (applicationAlreadyReferred presidentPermitted : Prop) : Prop :=
  applicationAlreadyReferred ∧ presidentPermitted

/-- Sections 10.1 and 18.7. Good-faith immunity for covered inspectors, investigators
and authorized inspection assistants acting in their functions. -/
def inspectionOfficialActImmunity (coveredInspectorInvestigatorOrAssistant exercisingFunctions
    goodFaith : Prop) : Prop :=
  coveredInspectorInvestigatorOrAssistant ∧ exercisingFunctions ∧ goodFaith

/-- Section 14.1, final sentences. Separate interested-person observation and meeting duties,
without resolving how the first sentence's exceptions may affect these duties. -/
def orderParticipationCompliant (otherInterestedPersonsGivenOpportunity qualifyingMeetingRequest
    meetingHeld : Prop) : Prop :=
  otherInterestedPersonsGivenOpportunity ∧ (qualifyingMeetingRequest → meetingHeld)

/-- Section 15. Certified copies are authentic and have the original's value. -/
def commissionCopyAuthentic (coveredCopy certifiedTrueByPresidentOrDelegate : Prop) : Prop :=
  coveredCopy ∧ certifiedTrueByPresidentOrDelegate

end QuebecLaw.AgriculturalLand.Provisions001To045
