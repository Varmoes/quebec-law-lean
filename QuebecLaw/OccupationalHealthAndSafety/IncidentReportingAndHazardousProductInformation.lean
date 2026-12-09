namespace QuebecLaw.OccupationalHealthAndSafety

/-- S-2.1, s. 62. The property threshold is the applicable revalorized amount. -/
def incidentReportRequired
    (workerDeath workerLimbLossOrLossOfUseOrSignificantPhysicalTrauma : Bool)
    (workersProbablyUnableToWorkForOneWorkingDayFromSeriousInjury
      propertyDamageDollars applicableDamageThresholdDollars : Nat) : Bool :=
  workerDeath || workerLimbLossOrLossOfUseOrSignificantPhysicalTrauma ||
    (2 ≤ workersProbablyUnableToWorkForOneWorkingDayFromSeriousInjury) ||
    (applicableDamageThresholdDollars ≤ propertyDamageDollars)

def commissionIncidentReportCompliant
    (notifiedByMostRapidMeans writtenReportPrescribedFormAndInformation : Bool)
    (hoursAfterIncident : Nat) : Bool :=
  notifiedByMostRapidMeans && writtenReportPrescribedFormAndInformation &&
    (hoursAfterIncident ≤ 24)

def incidentNotificationsAndCopiesCompliant
    (committeeInformed representativeInformed reportCopiesSentWithoutDelayToCommitteeRepresentative
      reportCopySentWithoutDelayToCertifiedAssociation : Bool) : Bool :=
  committeeInformed && representativeInformed &&
    reportCopiesSentWithoutDelayToCommitteeRepresentative &&
    reportCopySentWithoutDelayToCertifiedAssociation

def incidentSceneMustRemainUnchanged
    (inspectorInvestigationComplete changePreventsAggravation inspectorAuthorizedChange : Bool) :
    Bool :=
  !inspectorInvestigationComplete && !changePreventsAggravation && !inspectorAuthorizedChange

/-- S-2.1, s. 62.0.1. The annual adjustment follows A-3.001, ss. 119–123. -/
def incidentDamageStatutoryBaseDollars : Nat := 150000

def incidentDamageRevalorizationApplies (january1AnnualAdjustment : Bool) : Bool :=
  january1AnnualAdjustment

/-- S-2.1, s. 62.1. This models the general statutory route for workplace activity. -/
def hazardousProductOrdinaryRequirementsMet
    (regulatoryException compliantLabelAndSafetyDataSheet workerExposedOrLikelyExposed
      trainingExemptUnderWorkerDefinition requiredTrainingReceived requiredInformationReceived : Bool) :
    Bool :=
  regulatoryException ||
    (compliantLabelAndSafetyDataSheet &&
      (!workerExposedOrLikelyExposed ||
        ((trainingExemptUnderWorkerDefinition || requiredTrainingReceived) &&
          requiredInformationReceived)))

/-- The transitional route applies to storage and handling for storage. -/
def hazardousProductStorageRequirementsMet
    (storageOrHandlingForStorage regulatoryConditionsMet promptLabelAndSheetSteps
      trainingExemptUnderWorkerDefinition earliestProgramTraining earliestProgramInformation : Bool) :
    Bool :=
  storageOrHandlingForStorage && regulatoryConditionsMet && promptLabelAndSheetSteps &&
    (trainingExemptUnderWorkerDefinition || earliestProgramTraining) && earliestProgramInformation

/-- S-2.1, s. 62.2. The regulation determines when a sign replaces a label. -/
def manufacturerHazardousProductDutiesMet
    (manufacturerInPrescribedCase prescribedLabelOrSignCompliant safetyDataSheetCompliant : Bool) :
    Bool :=
  !manufacturerInPrescribedCase || (prescribedLabelOrSignCompliant && safetyDataSheetCompliant)

/-- S-2.1, s. 62.4. Apply separately to the label, sign or safety data sheet. -/
def hazardousProductDocumentLanguageCompliant
    (frenchTextPresent anyTranslationPrevailsOrIsMoreFavourablyAccessible : Bool) : Bool :=
  frenchTextPresent && !anyTranslationPrevailsOrIsMoreFavourablyAccessible

inductive HazardousProductProgramEstablishment where
  | committee | committeeDisagreementSection79
  | employerConsultsCertifiedAssociation | employerConsultsWorkersOrRepresentative
  deriving DecidableEq, Repr

/-- S-2.1, s. 62.5. -/
def hazardousProductProgramEstablishment (committeeExists committeeDisagrees associationExists : Bool) :
    HazardousProductProgramEstablishment :=
  if committeeExists then
    if committeeDisagrees then .committeeDisagreementSection79 else .committee
  else if associationExists then .employerConsultsCertifiedAssociation
  else .employerConsultsWorkersOrRepresentative

def hazardousProductProgramDutiesMet
    (programImplemented prescribedMinimumContent prescribedTrainingDevelopsSkills updatedAsPrescribed
      preventionProgramCompulsory incorporatedIntoPreventionProgram : Bool) : Bool :=
  programImplemented && prescribedMinimumContent && prescribedTrainingDevelopsSkills &&
    updatedAsPrescribed && (!preventionProgramCompulsory || incorporatedIntoPreventionProgram)

inductive SafetyDataRecipient where
  | committee | healthAndSafetyRepresentative | certifiedAssociation | workerRepresentative
  | interestedWorkerOfEstablishment | other
  deriving DecidableEq, Repr

/-- S-2.1, s. 62.6. Eligibility to receive a copy. The lower-priority categories
are available only if neither primary body exists. -/
def safetyDataSheetRecipient (hasCommittee hasSafetyRepresentative hasCertifiedAssociation : Bool) :
    SafetyDataRecipient → Bool
  | .committee => hasCommittee
  | .healthAndSafetyRepresentative => hasSafetyRepresentative
  | .certifiedAssociation => !hasCommittee && !hasSafetyRepresentative && hasCertifiedAssociation
  | .workerRepresentative => !hasCommittee && !hasSafetyRepresentative && !hasCertifiedAssociation
  | .interestedWorkerOfEstablishment | .other => false

def safetyDataSourceDisclosureRequired
    (hasCommittee hasSafetyRepresentative hasCertifiedAssociation requestMade
      possessesSourceInformation regulatoryException confidentialityExceptionUnder62_7 : Bool)
    (recipient : SafetyDataRecipient) : Bool :=
  requestMade && possessesSourceInformation && !regulatoryException &&
    !confidentialityExceptionUnder62_7 &&
    (recipient == .interestedWorkerOfEstablishment ||
      safetyDataSheetRecipient hasCommittee hasSafetyRepresentative hasCertifiedAssociation recipient)

def safetyDataSheetAvailabilityCompliant
    (keptAtWorkplace readilyAvailableToEveryWorker meetsRegulation : Bool) : Bool :=
  keptAtWorkplace && readilyAvailableToEveryWorker && meetsRegulation

def safetyDataSheetAvailabilityConsultation (committeeExists associationExists : Bool) :
    HazardousProductProgramEstablishment :=
  if committeeExists then .committee
  else if associationExists then .employerConsultsCertifiedAssociation
  else .employerConsultsWorkersOrRepresentative

/-- S-2.1, ss. 62.7–62.9. The pending application only affects the information covered by it. -/
def hazardousProductDisclosureExemptionApplicationEligible
    (disclosureRequiredOnLabelOrSheet employerConsidersConfidential informationPrescribed : Bool) :
    Bool :=
  disclosureRequiredOnLabelOrSheet && employerConsidersConfidential && informationPrescribed

def hazardousProductExemptionFilingCompliant
    (prescribedFormAndManner prescribedInformation prescribedDocumentsAndFees : Bool) : Bool :=
  prescribedFormAndManner && prescribedInformation && prescribedDocumentsAndFees

def hazardousProductOrdinaryDisclosureStayed
    (filedApplication coversInformation finalDecisionRendered : Bool) : Bool :=
  filedApplication && coversInformation && !finalDecisionRendered

/-- S-2.1, ss. 62.10 and 62.14. Exclusive first instance and appeal jurisdiction
follow their respective designations by government order. -/
def hazardousProductBodyHasExclusiveJurisdiction
    (bodyDesignatedByGovernmentOrderForStage : Bool) : Bool :=
  bodyDesignatedByGovernmentOrderForStage

/-- S-2.1, s. 62.11. The designated body may require additional information it
considers necessary, within the period it determines. -/
def hazardousProductExemptionReviewCompliant (prescribedProcedure prescribedCriteria : Bool) :
    Bool :=
  prescribedProcedure && prescribedCriteria

def exemptionBodyMayRequireAdditionalInformation (considersInformationNecessary : Bool) : Bool :=
  considersInformationNecessary

/-- S-2.1, s. 62.12. Assess the decision separately for each item of information. -/
def hazardousProductRejectedDisclosureMustBeOrdered (applicationDismissedForInformation : Bool) :
    Bool :=
  applicationDismissedForInformation

def hazardousProductDisclosureOrderCompliant
    (disclosedAsOrdered withinTimeInOrder prescribedFormAndMannerMet : Bool) : Bool :=
  disclosedAsOrdered && withinTimeInOrder && prescribedFormAndMannerMet

def hazardousProductFinalExemptionInEffect
    (finalDecisionGrantedExemptionForInformation : Bool) (yearsSinceFinalDecision : Nat) : Bool :=
  finalDecisionGrantedExemptionForInformation && (yearsSinceFinalDecision < 3)

inductive HazardousProductExemptionAppellant where
  | employer | establishmentWorker | committeeMember | healthAndSafetyRepresentative
  | certifiedAssociationRepresentingEstablishmentWorker | otherInterestedPerson | other
  deriving DecidableEq, Repr

/-- S-2.1, s. 62.13. The regulation determines the appeal period. -/
def hazardousProductExemptionAppealEligible
    (appellant : HazardousProductExemptionAppellant) (timelyUnderRegulation : Bool) : Bool :=
  appellant != .other && timelyUnderRegulation

/-- S-2.1, ss. 62.15–62.16. -/
def hazardousProductExemptionAppealFilingCompliant
    (writtenApplicationFiledWithAppellateBody detailedGrounds prescribedFormAndManner
      prescribedInformationDocumentsAndFees : Bool) : Bool :=
  writtenApplicationFiledWithAppellateBody && detailedGrounds && prescribedFormAndManner &&
    prescribedInformationDocumentsAndFees

def hazardousProductExemptionAppealDecisionCompliant
    (heardAndDecidedUnderPrescribedProcedure decidedUnderPrescribedCriteria : Bool) : Bool :=
  heardAndDecidedUnderPrescribedProcedure && decidedUnderPrescribedCriteria

inductive HazardousProductAppealDisposition where
  | confirm | quash | substituteDecisionProperInFirstInstance
  deriving DecidableEq, Repr

/-- S-2.1, s. 62.17. An exemption can include disclosure limited to the designated recipient. -/
def hazardousProductAppealMayOrderTargetedDisclosure
    (appealDecisionGrantsExemption informationNecessaryForWorkerHealthAndSafety : Bool) : Bool :=
  appealDecisionGrantsExemption && informationNecessaryForWorkerHealthAndSafety

def targetedDisclosureRecipientProhibitedFromSharingWithOthers
    (informationReceivedUnderSection62_17Order : Bool) : Bool :=
  informationReceivedUnderSection62_17Order

/-- S-2.1, s. 62.18. -/
def hazardousProductSecondExemptionApplicationProhibited
    (exemptionPreviouslyRefusedForSameInformation : Bool) : Bool :=
  exemptionPreviouslyRefusedForSameInformation

/-- S-2.1, s. 62.19. A federal body can be designated for either jurisdiction.
Its constitutive statute governs, subject to s. 223.1 regulations and the preserved appeal. -/
def federalHazardousProductAgencyDesignationAuthorized
    (establishedForSimilarPurposesByParliamentOfCanada designationByGovernmentOrder : Bool) :
    Bool :=
  establishedForSimilarPurposesByParliamentOfCanada && designationByGovernmentOrder

inductive HazardousProductMandatoryDisclosureRequest where
  | commission | physicianForDiagnosisOrTreatmentInDeemedEmergency
  | nurseForFirstAidInEmergency | other
  deriving DecidableEq, Repr

/-- S-2.1, s. 62.20. This duty applies despite ss. 62.9 and 62.12. -/
def hazardousProductInformationDisclosureRequired
    (employerPossessesInformation requestMade : Bool)
    (requester : HazardousProductMandatoryDisclosureRequest) : Bool :=
  employerPossessesInformation && requestMade && requester != .other

def hazardousProductMandatoryDisclosureConfidential
    (receivedInformationUnder62_20 : Bool) : Bool :=
  receivedInformationUnder62_20

/-- S-2.1, s. 62.21. Limited to the general access provision, A-2.1, s. 9. -/
def accessActSection9DisplacedForHazardousProductInformation
    (informationCoveredByExemptionObtainedUnder62_7 : Bool) : Bool :=
  informationCoveredByExemptionObtainedUnder62_7

end QuebecLaw.OccupationalHealthAndSafety
