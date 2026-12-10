namespace QuebecLaw.HighwaySafety.RegistrationCompliance

/-- Section 61. Models the statutory exception to protection from compulsory licence production. -/
def mayDemandLicenceProduction
    (peaceOfficer societe highwaySafetyPurpose : Prop) : Prop :=
  peaceOfficer ∨ (societe ∧ highwaySafetyPurpose)

/-- Section 63. Distinguishes regulated information from duration and the restricted-licence exception. -/
def meetsLicenceContentAndDuration
    (prescribedInformation restricted prescribedPeriod : Prop) : Prop :=
  prescribedInformation ∧ (restricted ∨ prescribedPeriod)

/-- Section 63.1. Represents the default licence contents and regulated exceptions. -/
def meetsPhotoAndSignatureRule
    (signature compliantPhoto permittedException : Prop) : Prop :=
  (signature ∧ compliantPhoto) ∨ permittedException

/-- Section 64. Represents persistence of the requested restriction until a qualifying assessment. -/
def requestedRestrictionContinues
    (requestRestriction imposedRestriction safeAssessmentProved : Prop) : Prop :=
  requestRestriction ∧ imposedRestriction ∧ ¬ safeAssessmentProved

/-- Section 64.1. Identifies the role that owes transmission to the Société under the agreement. -/
def mustTransmitCollectedData
    (managesDeviceData : Prop) : Prop :=
  managesDeviceData

/-- Section 65. Models licence class and endorsements for the vehicle. -/
def meetsDrivingLicenceRequirement
    (holdsAppropriateClass allPrescribedEndorsementsHeld : Prop) : Prop :=
  holdsAppropriateClass ∧ allPrescribedEndorsementsHeld

/-- Section 66. Separates the learner and probationary rules and exceptions. -/
def meetsPriorLicenceRequirements
    (learnerExemption learnerPeriodMet mopedOrFarmTractor probationaryPeriodMet : Prop) : Prop
    :=
  (learnerExemption ∨ learnerPeriodMet) ∧ (mopedOrFarmTractor ∨ probationaryPeriodMet)

/-- Section 66.1. Models required training alternatives. -/
def meetsDriverTrainingRequirement
    (required completeSocieteProgram completeOtherPrescribedTraining : Prop) : Prop :=
  ¬ required ∨ completeSocieteProgram ∨ completeOtherPrescribedTraining

/-- Section 66.2. Reserves withdrawal of provider recognition for noncompliance to the Société. -/
def maySuspendOrRevokeTrainingRecognition
    (actorIsSociete noncomplianceWithConditions : Prop) : Prop :=
  actorIsSociete ∧ noncomplianceWithConditions

/-- Section 67. Models minimum age by class and the examination rule. -/
def meetsMinimumExamAndAgeRule
    (age : Nat) (mopedOnly examExempt examsPassed : Prop) : Prop :=
  ((mopedOnly ∧ 14 ≤ age) ∨ (¬ mopedOnly ∧ 16 ≤ age)) ∧ (examExempt ∨ examsPassed)

/-- Section 68. Separates the status exception, parental written consent and fallback custody route. -/
def minorMeetsConsentRule
    (proofOfEmancipationOrTrade writtenParentConsent noParentalAuthority legalCustodianConsent :
    Prop) : Prop :=
  proofOfEmancipationOrTrade ∨ writtenParentConsent ∨ (noParentalAuthority ∧
    legalCustodianConsent)

/-- Section 69. Models regulated conditions, formalities and fees, leaving issue-specific amounts open. -/
def meetsIssueOrRenewalFormalities
    (conditionsAndFormalities statutoryFeeException feePaid : Prop) : Prop :=
  conditionsAndFormalities ∧ (statutoryFeeException ∨ feePaid)

/-- Section 69.1. Models the appointment gate for collecting amounts under section 93.1. -/
def authorizedCollectionAgent
    (appointedBySociete appointmentConditionsMet : Prop) : Prop :=
  appointedBySociete ∧ appointmentConditionsMet

/-- Section 70. Requires qualifications for the requested class on addition or change. -/
def meetsClassChangeRequirements
    (meetsConditionsToObtainRequestedClass : Prop) : Prop :=
  meetsConditionsToObtainRequestedClass

/-- Section 73. Models the deadline and cap where the Société requires a report. -/
def requiredReportTimingComplies
    (prescribedDays elapsedDays : Nat) : Prop :=
  prescribedDays ≤ 90 ∧ elapsedDays ≤ prescribedDays

/-- Section 75. Defines the gap that triggers proficiency examinations on re-entry. -/
def requiresReentryExamination
    (yearsWithoutAuthorization : Nat) : Prop :=
  3 ≤ yearsWithoutAuthorization

/-- Section 76. Models the ordinary wait after the specified conviction and the effect of a longer order. -/
def meetsOrdinaryPostConvictionWait
    (lookbackCount elapsedYears courtOrderYears : Nat) : Prop :=
  max (if lookbackCount = 0 then 1 else if lookbackCount = 1 then 3 else 5) courtOrderYears ≤
    elapsedYears

/-- Section 76.1. Extension of the one- and three-year sanctions for the specified offences. -/
def extendedWait (baselineYears : Nat) (fleeingOrFailingToStop : Prop) (extendedYears : Nat) : Prop :=
  fleeingOrFailingToStop ∧
    ((baselineYears = 1 ∧ extendedYears = 4) ∨ (baselineYears = 3 ∧ extendedYears = 5))

/-- Section 76.1.1. Models elapsed prohibition alternatives and the restricted vehicle condition. -/
def mayAuthorizeRestrictedLicence
    (qualifyingCancellationOrSuspension orderExpired minimumAbsolutePeriodExpired
    courtBarsEarlyAuthorization equippedApprovedVehicle : Prop) : Prop :=
  qualifyingCancellationOrSuspension ∧ (orderExpired ∨ (minimumAbsolutePeriodExpired ∧ ¬
    courtBarsEarlyAuthorization)) ∧ equippedApprovedVehicle

/-- Section 76.1.2. Separates the successful summary-assessment route from comprehensive assessment after failure. -/
def meetsFirstOffenceAssessmentTrack
    (summaryPassed comprehensivePassed feesPaid accreditedProgramPassed : Prop) : Prop :=
  (summaryPassed ∧ feesPaid ∧ accreditedProgramPassed) ∨ (¬ summaryPassed ∧ comprehensivePassed)

/-- Section 76.1.3. Identifies who receives the one-year restriction on the new licence. -/
def newLicenceOneYearRestriction
    (is76_1_2Person passedComprehensiveAssessment : Prop) : Prop :=
  is76_1_2Person ∧ passedComprehensiveAssessment

end QuebecLaw.HighwaySafety.RegistrationCompliance
