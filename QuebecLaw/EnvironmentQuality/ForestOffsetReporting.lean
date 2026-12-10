namespace QuebecLaw.EnvironmentQuality.ForestOffsetReporting

-- Sections 81–84
def eventsRegisterComplies (throughoutImplementation projectIdentifier coveredEventRecords : Prop) :
    Prop :=
  throughoutImplementation ∧ projectIdentifier ∧ coveredEventRecords

def projectReportComplies (monthsAfterPeriod : Nat) (filedForPeriod : Prop) : Prop :=
  filedForPeriod ∧ monthsAfterPeriod ≤ 8

def verifiedProjectReportCorrectionComplies (verified errorsNoted correctedBeforeIssuanceRequest :
    Prop) : Prop :=
  verified → errorsNoted → correctedBeforeIssuanceRequest

def projectReportFieldRequirements (prescribedFields updatesApplicable updatesIncluded : Prop) :
    Prop :=
  prescribedFields ∧ (updatesApplicable → updatesIncluded)

-- Sections 85–92
def verificationAccreditationComplies (qualifyingAccreditationAlreadyHeld
    qualifyingAccreditationObtainedInFollowingYear : Prop) : Prop :=
  qualifyingAccreditationAlreadyHeld ∨ qualifyingAccreditationObtainedInFollowingYear

inductive FilingFrequency
  | annual | statutoryBisannual | other
  deriving DecidableEq

def consecutiveVerificationLimit : FilingFrequency → Nat
  | .annual => 6
  | .statutoryBisannual => 3
  | .other => 2

def verificationEngagementComplies (frequency : FilingFrequency) (consecutivePeriods : Nat)
    (accreditationComplies noListedConsultingInPriorThreeYears changedOrganization
      noVerificationInPriorThreePeriods : Prop) : Prop :=
  accreditationComplies ∧ noListedConsultingInPriorThreeYears ∧
    consecutivePeriods ≤ consecutiveVerificationLimit frequency ∧
    (changedOrganization → noVerificationInPriorThreePeriods)

def designatedVerifierComplies (orderMember noAvailableMember eligibleOrderMemberLead
    completeLeadAttestation complianceOpinionAttached : Prop) : Prop :=
  orderMember ∨ (noAvailableMember ∧ eligibleOrderMemberLead ∧ completeLeadAttestation ∧
    complianceOpinionAttached)

def verificationTeamComplies (supervisedByVerifier hasOrderMember allRequiredExperience : Prop) :
    Prop :=
  supervisedByVerifier ∧ hasOrderMember ∧ allRequiredExperience

def statutoryConflictInvalidatesVerification (prohibitedRelationshipOrPriorService
    section83Contravention : Prop) : Prop :=
  prohibitedRelationshipOrPriorService ∨ section83Contravention

def verificationStandardsComply (isoComplies chapterComplies professionalCodeComplies
    section93To99Verification forestEngineersActComplies : Prop) : Prop :=
  isoComplies ∧ chapterComplies ∧ professionalCodeComplies ∧
    (section93To99Verification → forestEngineersActComplies)

def verificationCooperationComplies (informationAndDocumentsSupplied projectLandAccessible : Prop) :
    Prop :=
  informationAndDocumentsSupplied ∧ projectLandAccessible

def siteVisitComplies (projectLandVisited promoterAccompanied equivalentLotApplies
    equivalentLotVisited aggregateProject aggregateVisitRequirementMet : Prop) : Prop :=
  projectLandVisited ∧ promoterAccompanied ∧ (equivalentLotApplies → equivalentLotVisited) ∧
    (aggregateProject → aggregateVisitRequirementMet)

-- Sections 93–100
def projectVerificationRequired (projectFiled offsetIssuanceRequested : Prop) : Prop :=
  projectFiled ∨ offsetIssuanceRequested

def projectPlanVerificationFieldsMet (initialContext biophysicalCharacteristics initialInventory
    baselineDefinition coveredBaselineSimulation otherRequiredFields : Prop) : Prop :=
  initialContext ∧ biophysicalCharacteristics ∧ initialInventory ∧ baselineDefinition ∧
    coveredBaselineSimulation ∧ otherRequiredFields

def projectReportVerificationFieldsMet (planFieldsVerified modificationsChecked
    reportingPeriodCharacterizationAndSimulationChecked otherRequiredFields : Prop) : Prop :=
  planFieldsVerified ∧ modificationsChecked ∧ reportingPeriodCharacterizationAndSimulationChecked ∧
    otherRequiredFields

/-- Deviation is the magnitude, whether from an underestimate or overestimate,
    expressed in hundredths of one percent. -/
def significantProjectOutcomeError (deviationBasisPoints : Nat) : Prop :=
  500 < deviationBasisPoints

def promoterMustBeInformed (quantificationError outcomeError regulatoryNoncompliance : Prop) : Prop :=
  quantificationError ∨ outcomeError ∨ regulatoryNoncompliance

def ordinaryPositiveNoticeGate (reasonableAssurance regulatoryCompliant noSignificantErrors : Prop) :
    Prop :=
  reasonableAssurance ∧ regulatoryCompliant ∧ noSignificantErrors

def uncorrectableQuantificationPositiveOpinionGate (uncorrectableQuantificationFailure
    otherConditionsMet noSignificantErrors : Prop) : Prop :=
  uncorrectableQuantificationFailure ∧ otherConditionsMet ∧ noSignificantErrors

def verificationReportRequired (planOrReportVerificationPerformed : Prop) : Prop :=
  planOrReportVerificationPerformed

-- Sections 101–115
def aggregationSummaryComplies (createdAggregation summarySentToMinister containsRequiredFields :
    Prop) : Prop :=
  createdAggregation → summarySentToMinister ∧ containsRequiredFields

def aggregationAdditionComplies (initiallyUnconfirmed usualFiling ministerConfirmed
    additionNoticeSent summaryUpdated : Prop) : Prop :=
  (initiallyUnconfirmed → usualFiling) ∧ ministerConfirmed ∧ additionNoticeSent ∧ summaryUpdated

def continuingWithdrawalNoticeComplies (daysAfterWithdrawal : Nat)
    (ministerNotified projectNoticeUpdated summaryUpdated : Prop) : Prop :=
  daysAfterWithdrawal ≤ 30 ∧ ministerNotified ∧ projectNoticeUpdated ∧ summaryUpdated

def terminatedProjectNoticeComplies (daysAfterTermination : Nat)
    (completeUpdatedNoticeSent priorCoveredVerification forestEngineerReportIncluded : Prop) :
    Prop :=
  daysAfterTermination ≤ 45 ∧ completeUpdatedNoticeSent ∧
    (¬ priorCoveredVerification → forestEngineerReportIncluded)

def terminatedAggregationNoticeComplies (daysAfterTermination : Nat)
    (noticeSent requiredReportsForUnverifiedProjects : Prop) : Prop :=
  daysAfterTermination ≤ 45 ∧ noticeSent ∧ requiredReportsForUnverifiedProjects

def forestStandReportFieldsComply (datePresent projectCodePresent promoterIdentificationPresent
    otherPrescribedFields : Prop) : Prop :=
  datePresent ∧ projectCodePresent ∧ promoterIdentificationPresent ∧ otherPrescribedFields

def ministerWithdrawsAfterPositiveReport (forestStandConclusionPositive : Prop) : Prop :=
  forestStandConclusionPositive

def negativeReportRemediationComplies (negativeConclusion newInventory newProjectReport
    newIssuanceRequestWithUpdatedOutcome prescribedPeriodCovered : Prop) : Prop :=
  negativeConclusion → newInventory ∧ newProjectReport ∧ newIssuanceRequestWithUpdatedOutcome ∧
    prescribedPeriodCovered

def issuanceProjectDocumentationDue (coveredByIssuanceRequest : Prop) : Prop :=
  coveredByIssuanceRequest

def promoterAggregateInventoryComplies (initialAndIssuanceInventories allCoveredAreas
    precisionAtLeast90Percent section24ConfidenceLevels : Prop) : Prop :=
  initialAndIssuanceInventories ∧ allCoveredAreas ∧ precisionAtLeast90Percent ∧
    section24ConfidenceLevels

def verifierAggregateInventoryComplies (planned conducted allCoveredAreas : Prop) : Prop :=
  planned ∧ conducted ∧ allCoveredAreas

def aggregateThirtyPercentThreshold (chosen total : Nat) : Prop :=
  chosen ≤ total ∧ 30 * total ≤ 100 * chosen

def initialAggregateMeasuresCheckComplies (chosen total : Nat)
    (scheduleGCompliance reportExplainsSelection : Prop) : Prop :=
  aggregateThirtyPercentThreshold chosen total ∧ scheduleGCompliance ∧ reportExplainsSelection

def laterAggregateMeasuresSelectionComplies (chosen total : Nat)
    (prioritizesProjectsNeverPreviouslyVerified : Prop) : Prop :=
  aggregateThirtyPercentThreshold chosen total ∧ prioritizesProjectsNeverPreviouslyVerified

def aggregateVerificationNoticeApplies (coveredByIssuanceRequest : Prop) : Prop :=
  coveredByIssuanceRequest

-- Sections 116–120
def generalAdministrativePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 500 else 2500

def specifiedAdministrativePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 1000 else 5000

def generalFineDollars (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (3000, 100000) else (3000, 600000)

def specifiedFineDollars (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (6000, 250000) else (25000, 1500000)

def falseInformationOffence (communicatedToMinister forRegulation falseOrMisleading : Prop) :
    Prop :=
  communicatedToMinister ∧ forRegulation ∧ falseOrMisleading

def falseInformationFineDollars (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (5000, 500000) else (15000, 3000000)

def falseInformationIndividualAlternativeImprisonmentMonths : Nat := 18

end QuebecLaw.EnvironmentQuality.ForestOffsetReporting
