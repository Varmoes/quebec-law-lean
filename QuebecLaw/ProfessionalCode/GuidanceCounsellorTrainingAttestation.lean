/-! Partial models for C-26, r. 65.1. -/

namespace QuebecLaw.ProfessionalCode.GuidanceCounsellorTrainingAttestation

inductive ExemptionOutcome where
  | full | partlyGranted | refused
  deriving DecidableEq

structure TheoreticalTraining where
  eligibleUniversityCourses : Nat
  biologicalFactorsHours : Nat
  psychometricsHours : Nat
  personalityAndDevelopmentHours : Nat
  psychopathologyHours : Nat
  graduatePsychopathologyHours : Nat
  chosenGraduateSubjectHours : Nat

def hoursForCredits (credits : Nat) : Nat := credits * 45

structure PracticalTraining where
  diagnosisHours : Nat
  directContactHours : Nat
  supervisionHours : Nat
  oneToOneSupervisionHours : Nat
  clients : Nat

def practicalThresholdsMet (t : PracticalTraining) (recognizedSupervisor integrationSetting : Prop)
    (lowerMinimum : Option Nat) (approvedAdjustment : Prop) : Prop :=
  recognizedSupervisor ∧ integrationSetting ∧ 500 ≤ t.diagnosisHours ∧
    100 ≤ t.directContactHours ∧ 30 ≤ t.supervisionHours ∧ 14 ≤ t.oneToOneSupervisionHours ∧
    (15 ≤ t.clients ∨ ∃ minimum,
      lowerMinimum = some minimum ∧ minimum < 15 ∧ minimum ≤ t.clients ∧ approvedAdjustment)

inductive RecognizedOrder where
  | guidanceCounsellors | psychologists | physicians | nurses
  deriving DecidableEq

inductive Expertise where
  | biologicalFactors | personalityAndDevelopment | psychopathology
  | classification | assessmentMethods
  deriving DecidableEq

def trainerRecognized (universitySetting : Bool) (expertise : Expertise)
    (permittedOrderMember diagnosisAuthorized possessesExpertise : Prop) : Prop :=
  possessesExpertise ∧ (universitySetting = true ∨
    (permittedOrderMember ∧ diagnosisAuthorized ∧
      (expertise = .biologicalFactors ∨ expertise = .personalityAndDevelopment ∨
        expertise = .psychopathology)))

def writtenObservationsTimely (submittedToSecretaryBeforeScheduledSession : Prop) : Prop :=
  submittedToSecretaryBeforeScheduledSession

/-- Attestation routes under section 1. -/
def attestationRequired (successfulAnnexITrainingProved recognizedProviders obtainedDivisionIIExemption completedTrainingImposedAfterRefusal : Prop) : Prop :=
  (successfulAnnexITrainingProved ∧ recognizedProviders) ∨ obtainedDivisionIIExemption ∨ completedTrainingImposedAfterRefusal

/-- Equivalence and evidence categories under section 2. -/
def exemptionAssessmentCompliant (equivalenceDemonstrated workExperienceConsidered courseworkAndResultsConsidered internshipsAndContinuingTrainingConsidered : Prop) : Prop :=
  equivalenceDemonstrated ∧ workExperienceConsidered ∧ courseworkAndResultsConsidered ∧ internshipsAndContinuingTrainingConsidered

/-- Written filing and necessary supporting evidence under section 3. -/
def exemptionApplicationCompliant (writtenToSecretary necessaryAcademicEvidenceSupplied necessaryTrainingEvidenceSupplied necessaryWorkEvidenceSupplied : Prop) : Prop :=
  writtenToSecretary ∧ necessaryAcademicEvidenceSupplied ∧ necessaryTrainingEvidenceSupplied ∧ necessaryWorkEvidenceSupplied

/-- Referral to appointed committee excluding executive members under section 4. -/
def exemptionReferralCompliant (secretaryReferredMaterials appointedCommittee noExecutiveMembers : Prop) : Prop :=
  secretaryReferredMaterials ∧ appointedCommittee ∧ noExecutiveMembers

/-- Decision notice and specified training in partial exemptions under section 5. -/
def initialNoticeCompliant (result : ExemptionOutcome) (elapsedDays : Nat) (disclosedResult trainingSpecified : Prop) : Prop :=
  elapsedDays ≤ 30 ∧ disclosedResult ∧ (result = .partlyGranted → trainingSpecified)

/-- Written grounds within thirty days after receipt under section 6. -/
def reviewRequestTimely (daysAfterReceipt : Nat) (writtenGroundsToSecretary : Prop) : Prop :=
  daysAfterReceipt ≤ 30 ∧ writtenGroundsToSecretary

/-- Next session and right to observations under section 7. -/
def executiveReviewCompliant (consideredAtFirstSession observationsPermittedBeforeDecision : Prop) : Prop :=
  consideredAtFirstSession ∧ observationsPermittedBeforeDecision

/-- Attendance notice at least five days before session under section 8. -/
def attendanceNoticeTimely (daysBeforeSession : Nat) : Prop :=
  5 ≤ daysBeforeSession

/-- Written final decision within thirty days under section 9. -/
def finalDecisionNoticeTimely (elapsedDays : Nat) (sentInWriting : Prop) : Prop :=
  elapsedDays ≤ 30 ∧ sentInWriting

/-- Course count and subject hours, with separate practical training limits under Schedule I. -/
def theoreticalThresholdsMet (t : TheoreticalTraining) : Prop :=
  7 ≤ t.eligibleUniversityCourses ∧ 135 ≤ t.biologicalFactorsHours ∧ 135 ≤ t.psychometricsHours ∧ 135 ≤ t.personalityAndDevelopmentHours ∧ 270 ≤ t.psychopathologyHours ∧ 135 ≤ t.graduatePsychopathologyHours ∧ 270 ≤ t.chosenGraduateSubjectHours

/-- Recognition of supervisors and separate trainer criteria under Schedule II. -/
def supervisorRecognized (order : RecognizedOrder) (member diagnosisAuthorized experienced : Prop) : Prop :=
  member ∧ experienced ∧ ((order = .guidanceCounsellors ∨ order = .nurses) → diagnosisAuthorized)

end QuebecLaw.ProfessionalCode.GuidanceCounsellorTrainingAttestation
