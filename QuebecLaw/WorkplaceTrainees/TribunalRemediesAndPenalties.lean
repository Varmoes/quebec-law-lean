namespace QuebecLaw.WorkplaceTrainees

def commissionMayRepresentTrainee (proceedingUnderDivision beforeLabourTribunal : Bool) : Bool :=
  proceedingUnderDivision && beforeLabourTribunal

inductive AdaptedTraineeRecourseStatute where
  | labourStandards | labourCode | administrativeLabourTribunal
  deriving DecidableEq

def adaptedTraineeRecourseStatutes : List AdaptedTraineeRecourseStatute :=
  [.labourStandards, .labourCode, .administrativeLabourTribunal]

inductive TraineeTribunalMeasure where
  | reinstateWithRightsWithinPeriodSet
  | modifyRecord
  | accommodateToProtectLimitImpactOrCompleteTraining
  | otherRightsSafeguardIncludingProvisional
  deriving DecidableEq

/-- The Tribunal must consider fairness and reasonableness in all the circumstances. -/
def traineeAdditionalTribunalMeasureAvailable (_measure : TraineeTribunalMeasure)
    (findingOfProhibitedPractice findingOfPsychologicalHarassment fairAndReasonable : Bool) :
    Bool :=
  (findingOfProhibitedPractice || findingOfPsychologicalHarassment) && fairAndReasonable

def traineeActExpensesPaidFromLabourStandardsChapterIII_1Contributions : Bool := true

inductive TraineeActOffenceConduct where
  | obstructOrDeceiveAuthorizedActorOrWithholdRequiredMaterial
  | partyToBelowStandardTrainingAgreement
  | contraveneOtherProvision
  deriving DecidableEq

def traineeActFineRange (subsequentOffence : Bool) : Nat × Nat :=
  if subsequentOffence then (1200, 6000) else (600, 1200)

def ancillaryTraineeActOffenceFineRange (_underlyingConduct : TraineeActOffenceConduct)
    (attempted aided incited subsequentOffence : Bool) : Option (Nat × Nat) :=
  if attempted || aided || incited then some (traineeActFineRange subsequentOffence) else none

def traineeActPartnerPresumedDirector (specialPartner contraryManagementEvidence : Bool) : Bool :=
  !specialPartner && !contraryManagementEvidence

def traineeActDirectorOffencePresumed (coveredEntityOrAgentCommittedOffence directorOrOfficer
    dueDiligenceEstablished : Bool) : Bool :=
  coveredEntityOrAgentCommittedOffence && directorOrOfficer && !dueDiligenceEstablished

/-- Elapsed periods are compared with their statutory calendar anniversaries by the caller. -/
def traineeActProsecutionWithinLimits (prescribedSinceProsecutorLearned
    moreThanFiveYearsSinceOffence : Bool) : Bool :=
  !prescribedSinceProsecutorLearned && !moreThanFiveYearsSinceOffence

def commissionMayProsecuteTraineeActOffence (offenceUnderAct : Bool) : Bool :=
  offenceUnderAct

def traineeActInformerEvidenceBarred (toEstablishProceedingFollowedInformerComplaint
    toDiscoverInformerIdentity : Bool) : Bool :=
  toEstablishProceedingFollowedInformerComplaint || toDiscoverInformerIdentity

def traineeActAdministrationReportLatestDate : Nat × Nat × Nat := (2027, 8, 24)

def traineeActReportTablingDeadlineDays : Nat := 30

def traineeActReportTablingUsesResumption (assemblyNotSitting : Bool) : Bool :=
  assemblyNotSitting

def ministerOfLabourAdministersTraineeAct : Bool := true

end QuebecLaw.WorkplaceTrainees
