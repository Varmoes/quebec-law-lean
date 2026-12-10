namespace QuebecLaw.EnvironmentQuality.LandfillOffsetReporting

def emittedMethaneAccounting33
    (quantityMeasured mixedSources proportionalAttributionPossible excludesMeasuredQuantity excludesAllocatedQuantity excludesTotalLandfillGas : Prop) : Prop :=
  quantityMeasured ∧ (¬ mixedSources → excludesMeasuredQuantity) ∧
    (mixedSources ∧ proportionalAttributionPossible → excludesAllocatedQuantity) ∧
    (mixedSources ∧ ¬ proportionalAttributionPossible → excludesTotalLandfillGas)

def promoterResponsibility34
    (anotherReclaimer divisionConditionsSatisfied : Prop) : Prop :=
  anotherReclaimer → divisionConditionsSatisfied

def monitoringPlan35
    (collectionAndFrequency proceduresAndSchedules rolesAndQualityMeasures logsTemplate : Prop) : Prop :=
  collectionAndFrequency ∧ proceduresAndSchedules ∧ rolesAndQualityMeasures ∧ logsTemplate

def reportingPeriodDuty36
    (projectEndedDuringPeriod reportWithRequiredContent ministerNotified : Prop) (monthsAfterPeriod daysAfterPeriod : Nat) : Prop :=
  (projectEndedDuringPeriod → ministerNotified ∧ daysAfterPeriod ≤ 30) ∧
    (¬ projectEndedDuringPeriod → reportWithRequiredContent ∧ monthsAfterPeriod ≤ 4)

def correctionBeforeRequest37
    (verifiedReportHasObservedDefects correctedBeforeCreditRequest : Prop) : Prop :=
  verifiedReportHasObservedDefects → correctedBeforeCreditRequest

def reportProductionOnRequest38
    (ministerRequested producedReportsProvided : Prop) : Prop :=
  ministerRequested → producedReportsProvided

def firstReport39
    (allApplicableFirstReportItems : Prop) : Prop :=
  allApplicableFirstReportItems

def firstReclamationReport40
    (methaneReclaimed allApplicableAdditionalItems : Prop) : Prop :=
  methaneReclaimed → allApplicableAdditionalItems

def subsequentReport41
    (requiredSection39References describesChangesAndMeetsApplicableDemonstration : Prop) : Prop :=
  requiredSection39References ∧ describesChangesAndMeetsApplicableDemonstration

def subsequentReclamationReport42
    (methaneReclaimed includesSection40Paragraphs3And4 : Prop) : Prop :=
  methaneReclaimed → includesSection40Paragraphs3And4

def accreditationGate43
    (properlyAccredited accreditationObtainedInFollowingYear : Prop) : Prop :=
  properlyAccredited ∨ accreditationObtainedInFollowingYear

def verifierIndependenceGate44
    (noConsultingInPrecedingThreeYears changedOrganization noCoveredVerificationInPrecedingThreePeriods : Prop) (consecutivePeriodsPreviouslyVerified : Nat) : Prop :=
  noConsultingInPrecedingThreeYears ∧ consecutivePeriodsPreviouslyVerified ≤ 6 ∧ (changedOrganization → noCoveredVerificationInPrecedingThreePeriods)

def invalidatingConflict45
    (enumeratedConflict breachesSection44 : Prop) : Prop :=
  enumeratedConflict ∨ breachesSection44

def verificationStandards46
    (compliesWithISO140643 compliesWithDivision compliesWithProfessionalCode : Prop) : Prop :=
  compliesWithISO140643 ∧ compliesWithDivision ∧ compliesWithProfessionalCode

def informationAndAccess47
    (providesNeededInformationAndDocuments givesProjectSiteAccess : Prop) : Prop :=
  providesNeededInformationAndDocuments ∧ givesProjectSiteAccess

def verificationSiteVisit48
    (qualifyingEarlierVisit sameEligibilityPeriod currentVisit conductedWithPromoter : Prop) : Prop :=
  ((qualifyingEarlierVisit ∧ sameEligibilityPeriod) ∨ currentVisit) ∧ (currentVisit → conductedWithPromoter)

def verificationAssurance49
    (supportsReasonableAssurance noSignificantDefects reportCompliant : Prop) : Prop :=
  supportsReasonableAssurance ∧ noSignificantDefects ∧ reportCompliant

def notificationRequired50
    (observedQuantificationDefect observedNoncompliance : Prop) : Prop :=
  observedQuantificationDefect ∨ observedNoncompliance

def positiveOpinion51
    (reasonableAssurance reportCompliant noSignificantDefects : Prop) : Prop :=
  reasonableAssurance ∧ reportCompliant ∧ noSignificantDefects

def recordVerification52
    (verificationRecordedInVerificationReport : Prop) : Prop :=
  verificationRecordedInVerificationReport

def verificationReport53
    (requiredIdentityAccreditationAndProjectInfo proceduresAndDates defectDisclosureAndRevisions opinionAndDeclarations : Prop) : Prop :=
  requiredIdentityAccreditationAndProjectInfo ∧ proceduresAndDates ∧ defectDisclosureAndRevisions ∧ opinionAndDeclarations

def administrativePenaltyGround54
    (failureToFileOrUntimely enumeratedContravention : Prop) : Prop :=
  failureToFileOrUntimely ∨ enumeratedContravention

def administrativePenaltyGround55
    (contravenes25FirstParagraph30Or44 : Prop) : Prop :=
  contravenes25FirstParagraph30Or44

def offenceGround56
    (failureToFileOrUntimely enumeratedViolation otherRequirementViolated otherPenalSanctionAvailable : Prop) : Prop :=
  failureToFileOrUntimely ∨ enumeratedViolation ∨ (otherRequirementViolated ∧ ¬ otherPenalSanctionAvailable)

def offenceGround57
    (contravenes25FirstParagraph30Or44 : Prop) : Prop :=
  contravenes25FirstParagraph30Or44

def offenceGround58
    (communicatedToMinisterForRegulation falseOrMisleading : Prop) : Prop :=
  communicatedToMinisterForRegulation ∧ falseOrMisleading

def deemedEligibilityAndNotice59
    (coveredLegacyMethaneProject registeredUnderJuly142021Version : Prop) : Prop :=
  coveredLegacyMethaneProject ∧ registeredUnderJuly142021Version

def legacyFilingDateRule60
    (underSection59 withinEligibilityPeriodOfCommencement : Prop) : Prop :=
  underSection59 ∧ withinEligibilityPeriodOfCommencement

def legacyInstrumentConditions61
    (underSection59 withinReportingPeriodOfCommencement : Prop) : Prop :=
  underSection59 ∧ withinReportingPeriodOfCommencement

def legacyProtocols62
    (coveredProtocol protocolReplaced : Prop) : Prop :=
  coveredProtocol ∧ ¬ protocolReplaced


def significantRelativeDifference49 (absoluteDifference referenceReduction : Nat) : Prop :=
  0 < referenceReduction ∧ 5 * referenceReduction < 100 * absoluteDifference

def qualifiedPositiveOpinion51 (uncorrectableQuantificationDefect noSignificantEffect
    reasonableAssuranceOtherConditions noSignificantDefects : Prop) : Prop :=
  uncorrectableQuantificationDefect ∧ noSignificantEffect ∧ reasonableAssuranceOtherConditions ∧
    noSignificantDefects

def adminPenaltyDollars54 (naturalPerson : Bool) : Nat := if naturalPerson then 500 else 2500

def adminPenaltyDollars55 (naturalPerson : Bool) : Nat := if naturalPerson then 1000 else 5000

def fineBoundsDollars56 (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (3000, 100000) else (3000, 600000)

def fineBoundsDollars57 (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (6000, 250000) else (25000, 1500000)

def fineBoundsDollars58 (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (5000, 500000) else (15000, 3000000)

def optionalImprisonmentMonths58 (naturalPerson : Bool) : Option Nat :=
  if naturalPerson then some 18 else none

def retainedProtocolNumbers62 : List Nat := [1, 4, 5]

def retainedReferences62 : List String :=
  ["70.1", "70.2", "70.3", "70.4", "70.5", "70.7", "70.8", "70.10", "70.11", "70.12",
   "70.13", "70.14 (project report contents)", "70.15", "70.15.1", "70.16", "70.17",
   "70.18", "70.19", "70.22", "71", "72", "74", "75", "75.2"]

end QuebecLaw.EnvironmentQuality.LandfillOffsetReporting
