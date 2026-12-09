namespace QuebecLaw.ProfessionalCode.HistoricalTranslatorRefresherTraining

/-- The archive records implicit replacement in a notice of November 2, 2026.
    Verify the actual governing version and replacement date independently. -/
def historicalApplicability (verifiedHistoricalVersion : Prop) (date : Nat) : Prop :=
  verifiedHistoricalVersion ∧ date < 20261102

/-- §1. The first three inputs measure the specified registration, absence
    from the Roll and nonpractice intervals. -/
def trainingMayBeRequired (applies boardFindsNecessaryToProtectPublic
    failedRefresherStageOrCourse : Prop) (lateRegistration yearsOffRoll yearsWithoutPractice : Nat) :
    Prop :=
  applies ∧ boardFindsNecessaryToProtectPublic ∧
    (5 < lateRegistration ∨ 5 < yearsOffRoll ∨ 5 < yearsWithoutPractice ∨
      failedRefresherStageOrCourse)

def oralObservationNoticeTimely (notice meeting : Int) : Prop := notice + 5 ≤ meeting

def writtenObservationsTimely (submission meeting : Int) : Prop := submission < meeting

def opportunityToBeHeardRequired (applies proposedTrainingOrPracticeRestriction : Prop) : Prop :=
  applies ∧ proposedTrainingOrPracticeRestriction

def trainingOrderTimely (meeting order : Int) : Prop :=
  meeting ≤ order ∧ order ≤ meeting + 30

def decisionCommunicationCompliant (writtenReasons promptlyCommunicated
    lawfulServiceOrRegisteredMail : Prop) : Prop :=
  writtenReasons ∧ promptlyCommunicated ∧ lawfulServiceOrRegisteredMail

def decisionEffective (applies validDecisionReceived : Prop) : Prop :=
  applies ∧ validDecisionReceived

def restrictionCopyRequired (limitsOrSuspendsPractice employerOrPartnersWhereApplicable :
    Prop) : Prop :=
  limitsOrSuspendsPractice ∧ employerOrPartnersWhereApplicable

inductive ListedTrainingActivity where
  | practiceUnderSupervisorOfSameProfession
  | studiesWithOrWithoutEvaluation
  | research
  | directedReadings
  deriving DecidableEq

def listedTrainingActivities : List ListedTrainingActivity :=
  [.practiceUnderSupervisorOfSameProfession, .studiesWithOrWithoutEvaluation, .research,
    .directedReadings]

def trainingReliefPermitted (applies trainingOngoing memberMadeReasonedRequest : Prop) : Prop :=
  applies ∧ trainingOngoing ∧ memberMadeReasonedRequest

def supervisorReportCompliant (reasonedComplianceAssessment sentToBoardAndMember : Prop)
    (mandateEnded sent : Int) : Prop :=
  reasonedComplianceAssessment ∧ sentToBoardAndMember ∧ mandateEnded ≤ sent ∧
    sent ≤ mandateEnded + 15

def boardMayRequireFurtherProof (applies necessaryToVerifyTrainingRequirements : Prop) : Prop :=
  applies ∧ necessaryToVerifyTrainingRequirements

def completionDecisionRequired (applies trainingCompleted reportsAndAttestationsReceived :
    Prop) : Prop :=
  applies ∧ trainingCompleted ∧ reportsAndAttestationsReceived

def complianceRequired (applies validDecisionUnderRegulation : Prop) : Prop :=
  applies ∧ validDecisionUnderRegulation

end QuebecLaw.ProfessionalCode.HistoricalTranslatorRefresherTraining
