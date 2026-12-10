namespace QuebecLaw.EnvironmentQuality.Batch136To180

def divisionApplies31_32
    (municipalTreatmentOrWaterManagement designatedByRegulation : Prop) : Prop :=
  municipalTreatmentOrWaterManagement ∧ designatedByRegulation

def attestationNotice31_33
    (priorNoticeUnderJ3 plannedAttestationAttached : Prop) (observationsDays : Nat) : Prop :=
  priorNoticeUnderJ3 ∧ plannedAttestationAttached ∧ 15 ≤ observationsDays

def studyMayBeRequired31_34
    (coveredOperator ministerConsidersStudyNecessaryToSetRequirements : Prop) : Prop :=
  coveredOperator ∧ ministerConsidersStudyNecessaryToSetRequirements

def factorsConsidered31_36
    (worksClassAndLocation contaminantCharacteristics treatedWaterCharacteristics impacts : Prop) : Prop :=
  worksClassAndLocation ∧ contaminantCharacteristics ∧ treatedWaterCharacteristics ∧ impacts

def differentStandardGate31_37
    (protectionNecessity insufficientSupportCapacity insufficientForHealthOrSpecies priorNoticeUnderJ3 criteriaSpecified : Prop) (observationsDays : Nat) : Prop :=
  protectionNecessity ∧ (insufficientSupportCapacity ∨ insufficientForHealthOrSpecies) ∧ priorNoticeUnderJ3 ∧ criteriaSpecified ∧ 15 ≤ observationsDays

def operatorObligations31_38
    (meetsApplicableRequirements ministerRequestsInfo necessaryInfoProvided : Prop) : Prop :=
  meetsApplicableRequirements ∧ (ministerRequestsInfo → necessaryInfoProvided)

def mandatoryAmendment31_39
    (regulatoryStandardsAmended authorizationAffectsAttestation : Prop) : Prop :=
  regulatoryStandardsAmended ∨ authorizationAffectsAttestation

def amendmentReviewNotice31_40
    (reviewRequiresAmendment priorNoticeUnderJ3 : Prop) (observationsDays : Nat) : Prop :=
  reviewRequiresAmendment → priorNoticeUnderJ3 ∧ 15 ≤ observationsDays

def applicationAnalysis31_40_1
    (section22Application concernsOrMayAffectCoveredWorks takesDivisionRequirementsIntoAccount : Prop) : Prop :=
  section22Application ∧ concernsOrMayAffectCoveredWorks ∧ takesDivisionRequirementsIntoAccount

def regulationPower31_41
    (coveredSubject : Prop) : Prop :=
  coveredSubject

def qualifiedSigner31_42
    (professionalCodeProfessional professionalOrderAuthorized accreditedCertification regulatedCategory : Prop) : Prop :=
  professionalCodeProfessional ∨ professionalOrderAuthorized ∨ accreditedCertification ∨ regulatedCategory

def rehabilitationOrderGround31_43
    (regulatoryLimitExceeded unlistedContaminantLikelyHarm emittedOrAllowed postCommencementCustody custodyDefenceEstablished : Prop) : Prop :=
  (regulatoryLimitExceeded ∨ unlistedContaminantLikelyHarm) ∧ (emittedOrAllowed ∨ (postCommencementCustody ∧ ¬ custodyDefenceEstablished))

def orderNotice31_44
    (requiresImmediateRegistration servesOwner servesAllRegisteredRealRightHolders : Prop) : Prop :=
  requiresImmediateRegistration ∧ servesOwner ∧ servesAllRegisteredRealRightHolders

def retainAboveLimit31_45
    (riskAndGroundwaterAssessmentsSubmitted restrictionsAndObligationsStated : Prop) : Prop :=
  riskAndGroundwaterAssessmentsSubmitted ∧ restrictionsAndObligationsStated

def ownerConsent31_46
    (useRestrictions writtenOwnerConsentAttached : Prop) : Prop :=
  useRestrictions → writtenOwnerConsentAttached

def restrictionRegistration31_47
    (ministerApprovedPlan providesUseRestrictions : Prop) : Prop :=
  ministerApprovedPlan ∧ providesUseRestrictions

def inspectionRegister31_47_1
    (coveredRegistrantOrSubsequentAcquirer planRequiresInspectionMaintenanceOrMonitoring : Prop) : Prop :=
  coveredRegistrantOrSubsequentAcquirer ∧ planRequiresInspectionMaintenanceOrMonitoring

def workCompletionReport31_48
    (professionalSigned confirmsConformity confirmsGuideCompliantCharacterization sentToMinister : Prop) (daysAfterCompletion : Nat) : Prop :=
  professionalSigned ∧ confirmsConformity ∧ confirmsGuideCompliantCharacterization ∧ sentToMinister ∧ daysAfterCompletion ≤ 90

def characterizationOrder31_49
    (reasonableContaminationConcern possibleSection3143Subject : Prop) : Prop :=
  reasonableContaminationConcern ∧ possibleSection3143Subject

def civilRemediesPreserved31_50
    (orderUnder3143Or3149 otherwiseAvailableCivilRemedy : Prop) : Prop :=
  orderUnder3143Or3149 ∧ otherwiseAvailableCivilRemedy

def applicationStudyGate31_50_1
    (section22Project reasonableConcern excludedBy3151Or3153 : Prop) : Prop :=
  section22Project ∧ reasonableConcern ∧ ¬ excludedBy3151Or3153

def cessationStudy31_51
    (permanentCessation designatedActivity : Prop) : Prop :=
  permanentCessation ∧ designatedActivity

def replacementPlan31_51_0_1
    (intendsChangeOfUse section3151StudyExceedsLimits : Prop) : Prop :=
  intendsChangeOfUse ∧ section3151StudyExceedsLimits

def financialSecurity31_51_0_2
    (insuranceOrGuaranteeDeposited meetsRegulation coversCostsUnder3151Values : Prop) : Prop :=
  insuranceOrGuaranteeDeposited ∧ meetsRegulation ∧ coversCostsUnder3151Values

def tankStudy31_51_1
    (ownerOrOperator qualifyingTank prescribedCase : Prop) : Prop :=
  ownerOrOperator ∧ qualifyingTank ∧ prescribedCase

def neighborNotice31_52
    (coveredCustody informedContaminationAtBoundary informedSeriousOffsiteRiskToWaterUse : Prop) : Prop :=
  coveredCustody ∧ (informedContaminationAtBoundary ∨ informedSeriousOffsiteRiskToWaterUse)

def changeOfUseStudy31_53
    (intendsDifferentUse designatedFormerActivity currentStudyAlreadySent : Prop) : Prop :=
  intendsDifferentUse ∧ designatedFormerActivity ∧ ¬ currentStudyAlreadySent

def landUsePlanApprovalRequired31_54
    (changeOfUseUnder3153 concentrationsExceedLimits : Prop) : Prop :=
  changeOfUseUnder3153 ∧ concentrationsExceedLimits

def authorizationGate31_54_1
    (studyReceived concentrationsExceedLimits approvedPlanIntegral : Prop) : Prop :=
  studyReceived ∧ (concentrationsExceedLimits → approvedPlanIntegral)

def requiredPublicProcess31_55
    (assessmentsSubmitted newspaperNoticeComplete municipalMeeting reportAndNoticeAttached : Prop) (daysBetweenNoticeAndMeeting : Nat) : Prop :=
  assessmentsSubmitted ∧ newspaperNoticeComplete ∧ municipalMeeting ∧ reportAndNoticeAttached ∧ 10 ≤ daysBetweenNoticeAndMeeting

def adaptedPlanRequirements31_56
    (coveredRehabilitationPlan : Prop) : Prop :=
  coveredRehabilitationPlan

def voluntaryPriorApprovalSubmission31_57
    (voluntaryWork retainedContaminationAboveLimits : Prop) : Prop :=
  voluntaryWork ∧ retainedContaminationAboveLimits

def contaminationNoticeRequired31_58
    (informedOfStudyFinding exceedsRegulatoryLimits regulatoryException : Prop) : Prop :=
  informedOfStudyFinding ∧ exceedsRegulatoryLimits ∧ ¬ regulatoryException

def mayRegisterDecontamination31_59
    (registrantOrOwner workDone laterStudyShowsNoExceedance : Prop) : Prop :=
  registrantOrOwner ∧ workDone ∧ laterStudyShowsNoExceedance

def amendmentRequestGate31_60
    (implementerRequests planApproved planHasUseRestrictions ownerConsentAttached : Prop) : Prop :=
  implementerRequests ∧ planApproved ∧ (planHasUseRestrictions → ownerConsentAttached)

def additionalMaterialMayBeRequired31_61
    (coveredSubmitterOrAmendmentApplicant ministerConsidersMaterialNecessary : Prop) : Prop :=
  coveredSubmitterOrAmendmentApplicant ∧ ministerConsidersMaterialNecessary

def remedialAuthority31_62
    (defaultUnderEnumeratedObligation measureNecessaryToRemedyIt : Prop) : Prop :=
  defaultUnderEnumeratedObligation ∧ measureNecessaryToRemedyIt

def accessDuty31_63
    (personRequiredToDoCoveredWork reasonableTime : Prop) : Prop :=
  personRequiredToDoCoveredWork ∧ reasonableTime

def section22Exemption31_64
    (necessaryToImplementApprovedPlanUnderDivision : Prop) : Prop :=
  necessaryToImplementApprovedPlanUnderDivision

def guideDuty31_66
    (guidePrepared setsObjectivesAndFactors publicAvailability : Prop) : Prop :=
  guidePrepared ∧ setsObjectivesAndFactors ∧ publicAvailability

def studyOrSummaryCompliance31_67
    (meetsMinisterGuide meetsAnyConditionsUnder3149 : Prop) : Prop :=
  meetsMinisterGuide ∧ meetsAnyConditionsUnder3149

def listDuty31_68
    (municipality designatedBodyReceivesCoveredCopy : Prop) : Prop :=
  municipality ∨ designatedBodyReceivesCoveredCopy


def amendmentNotice31_39 (priorNoticeUnderJ3 : Prop) (observationsDays : Nat) : Prop :=
  priorNoticeUnderJ3 ∧ 15 ≤ observationsDays

def reviewIntervalYears31_40 : Nat := 10

def regulationParagraphs31_41 : List String := ["3", "4", "6.1", "6.2", "8", "9", "16", "17"]

def electronicSubmission31_42 (sentElectronically usesRequiredFormat : Prop) : Prop :=
  sentElectronically ∧ usesRequiredFormat

def custodyDefence31_43 (unawareAndNoReasonToSuspect actedLawfullyOnceAware
    thirdPartySourceMigratedFromOutside : Prop) : Prop :=
  unawareAndNoReasonToSuspect ∨ actedLawfullyOnceAware ∨ thirdPartySourceMigratedFromOutside

def registrationOpposability31_47 (restrictionNoticeRegistered : Prop) : Prop :=
  restrictionNoticeRegistered

/-- Lower bound from known entry and notice years. When no notice year is known, this
returns the entry-based bound alone and does not establish a right to delete records. -/
def knownMinimumRetentionYear31_47_1 (entryYear : Nat) (noticeYear : Option Nat) : Nat :=
  max (entryYear + 5) (noticeYear.map (· + 5) |>.getD 0)

def studyMonthLimit31_51 (ministerAdjustedTime : Option Nat) : Nat :=
  ministerAdjustedTime.getD 12

def planMonthLimitAfterStudy31_51 : Nat := 3

def cessationOperatorRemediesFailure31_51_0_1 (substituteSubmitterMissedScheduledMeasure : Prop) :
    Prop := substituteSubmitterMissedScheduledMeasure

def ministerNotice31_52 (coveredCustody informedSeriousOffsiteRisk : Prop) : Prop :=
  coveredCustody ∧ informedSeriousOffsiteRisk

def listedLandPermitsSubjectToAct31_68 (municipalBuildingOrSubdivisionPermit listedLand : Prop) : Prop :=
  municipalBuildingOrSubdivisionPermit ∧ listedLand

end QuebecLaw.EnvironmentQuality.Batch136To180
