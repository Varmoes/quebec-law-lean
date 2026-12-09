import QuebecLaw.Prescription.GeneralRules

namespace QuebecLaw.Prescription

inductive PrescriptionRenunciationStage where
  | beforePrescriptionBegins
  | running
  | acquired
  deriving Repr, DecidableEq

inductive Article2883RenunciationRule where
  | advanceRenunciationBarred
  | elapsedTimeBenefitMayBeRenounced
  | acquiredPrescriptionMayBeRenounced
  deriving Repr, DecidableEq

def article2883RenunciationRule (stage : PrescriptionRenunciationStage) :
    Article2883RenunciationRule :=
  match stage with
  | .beforePrescriptionBegins => .advanceRenunciationBarred
  | .running => .elapsedTimeBenefitMayBeRenounced
  | .acquired => .acquiredPrescriptionMayBeRenounced

/-- The agreed and statutory periods must be compared in the same legally applicable units. -/
def article2884AgreedPeriodPermitted (agreedPeriod prescribedPeriod : Nat) : Bool :=
  decide (agreedPeriod = prescribedPeriod)

inductive Article2885RenunciationForm where
  | express
  | tacit (conductImpliesAbandonmentOfAcquiredRight : Bool)
  | noneEstablished
  deriving Repr, DecidableEq

def Article2885RenunciationForm.recognized (form : Article2885RenunciationForm) : Bool :=
  match form with
  | .express => true
  | .tacit impliesAbandonment => impliesAbandonment
  | .noneEstablished => false

/-- This checks the publication duty, without determining the consequence of nonpublication. -/
def article2885MustPublishAtLandRegistryOffice (stage : PrescriptionRenunciationStage)
    (realRightInImmovable : Bool) : Bool :=
  (stage == .acquired) && realRightInImmovable

def article2886AcquiredPrescriptionRenunciationBarred (personCanAlienate : Bool) : Bool :=
  !personCanAlienate

/-- The interested person may plead despite renunciation by the debtor or possessor. -/
def article2887InterestedPersonMayPlead (interestInPrescriptionBeingAcquired : Bool) : Bool :=
  interestInPrescriptionBeingAcquired

/-- The same period runs again following an effective renunciation. -/
def article2888RestartedPeriod (effectiveRenunciation : Bool) (applicablePeriod : Nat) :
    Option Nat :=
  if effectiveRenunciation then some applicablePeriod else none

/-- Article 2889 recognizes both kinds of interruption. -/
inductive PrescriptionInterruptionKind where
  | natural
  | civil
  deriving Repr, DecidableEq

/-- The comparison is the legally assessed period of deprivation against one year. -/
def article2890Interruption (kind : PrescriptionKind) (possessorDeprivedOfEnjoyment : Bool)
    (deprivationComparedToOneYear : Ordering) : Option PrescriptionInterruptionKind :=
  if (kind == .acquisitive) && possessorDeprivedOfEnjoyment &&
      (deprivationComparedToOneYear == .gt) then
    some .natural
  else none

theorem article2890_noNaturalInterruptionAtExactlyOneYear (kind : PrescriptionKind)
    (deprived : Bool) :
    article2890Interruption kind deprived .eq = none := by
  cases kind <;> cases deprived <;> decide

def article2891Interruption (kind : PrescriptionKind)
    (holderPreviouslyFailedToAvailThemselfOfRight holderExercisedRight : Bool) :
    Option PrescriptionInterruptionKind :=
  if (kind == .extinctive) && holderPreviouslyFailedToAvailThemselfOfRight &&
      holderExercisedRight then some .natural
  else none

end QuebecLaw.Prescription
