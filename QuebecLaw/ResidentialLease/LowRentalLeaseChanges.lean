namespace QuebecLaw.ResidentialLease

/--
The article 1991 loss of automatic renewal for an occupant who otherwise
benefits from the right to maintain occupancy. Allocation eligibility comes
from the applicable by-laws.
-/
def article1991LosesAutomaticRenewal (benefitsFromRightToMaintainOccupancy
    cohabitationCeasedOrLesseeDied stillMeetsAllocationConditions : Bool) : Bool :=
  benefitsFromRightToMaintainOccupancy && cohabitationCeasedOrLesseeDied &&
    !stillMeetsAllocationConditions

/-- When that ground applies, notice is given three months before the lease ends. -/
def article1991NoticeMonths (benefitsFromRightToMaintainOccupancy
    cohabitationCeasedOrLesseeDied stillMeetsAllocationConditions : Bool) : Option Nat :=
  if article1991LosesAutomaticRenewal benefitsFromRightToMaintainOccupancy
      cohabitationCeasedOrLesseeDied stillMeetsAllocationConditions then
    some 3
  else
    none

theorem article1991_noticeMonths_iff (benefits trigger eligible : Bool) :
    article1991NoticeMonths benefits trigger eligible = some 3 ↔
      benefits = true ∧ trigger = true ∧ eligible = false := by
  cases benefits <;> cases trigger <;> cases eligible <;> decide

structure Article1992RentIncreaseProcedure where
  amountMustBeStated : Bool
  lesseeMustRespond : Bool
  reviewPeriodAfterRentFixedMonths : Option Nat
  deriving Repr, DecidableEq

/-- The article 1992 procedure after notice of an intended rent increase. -/
def article1992RentIncreaseProcedure (rentFixedAccordingToByLaws : Bool) :
    Article1992RentIncreaseProcedure :=
  ⟨false, false, if rentFixedAccordingToByLaws then none else some 2⟩

theorem article1992_reviewWindow_iff (compliant : Bool) :
    (article1992RentIncreaseProcedure compliant).reviewPeriodAfterRentFixedMonths = some 2 ↔
      compliant = false := by
  cases compliant <;> decide

inductive Article1993Notice where
  | changeToTermOrOtherLeaseCondition
  | resiliation (recipientBenefitsFromRightToMaintainOccupancy : Bool)
  deriving Repr, DecidableEq

inductive Article1993LitigationStatus where
  | noApplicationWindowStillOpen
  | filedWithinMonthOfReceipt
  | noTimelyApplicationWindowExpired
  deriving Repr, DecidableEq

inductive Article1993Effect where
  | outsideSpecifiedNoticeCases
  | courtChallengeAvailable
  | timelyChallengeFiled
  | deemedAcceptanceOfNewConditions
  | deemedAcceptanceOfResiliation
  deriving Repr, DecidableEq

/-- Classifies the effect of a challenge or silence within the applicable notice route. -/
def article1993Effect (notice : Article1993Notice) (status : Article1993LitigationStatus) :
    Article1993Effect :=
  match notice with
  | .resiliation false => .outsideSpecifiedNoticeCases
  | .changeToTermOrOtherLeaseCondition | .resiliation true =>
    match status with
    | .noApplicationWindowStillOpen => .courtChallengeAvailable
    | .filedWithinMonthOfReceipt => .timelyChallengeFiled
    | .noTimelyApplicationWindowExpired =>
      match notice with
      | .changeToTermOrOtherLeaseCondition => .deemedAcceptanceOfNewConditions
      | .resiliation _ => .deemedAcceptanceOfResiliation

/--
The lessor must reduce the rent in accordance with the by-laws when the lessee
requests the reduction during the lease and a specified change has occurred.
-/
def article1994ReductionRequired (requestedDuringLease incomeReduced
    householdCompositionChanged : Bool) : Bool :=
  requestedDuringLease && (incomeReduced || householdCompositionChanged)

def article1994MayApplyForReduction (requestedDuringLease incomeReduced
    householdCompositionChanged lessorRefusedOrNeglected : Bool) : Bool :=
  article1994ReductionRequired requestedDuringLease incomeReduced householdCompositionChanged &&
    lessorRefusedOrNeglected

theorem article1994_mayApplyForReduction_iff (requested incomeReduced householdChanged
    refusedOrNeglected : Bool) :
    article1994MayApplyForReduction requested incomeReduced householdChanged refusedOrNeglected =
      true ↔
        requested = true ∧ (incomeReduced = true ∨ householdChanged = true) ∧
          refusedOrNeglected = true := by
  simp [article1994MayApplyForReduction, article1994ReductionRequired, and_assoc]

/-- After a reduction, compares current income with prior income in the same unit. -/
def article1994FormerRentRestored (incomeBeforeReduction currentIncome : Int) : Bool :=
  decide (incomeBeforeReduction ≤ currentIncome)

def article1994MayContestRestoration (formerRentReestablished
    withinMonthOfReestablishment : Bool) : Bool :=
  formerRentReestablished && withinMonthOfReestablishment

structure Article1995LowRentalLeaseProcedure where
  maySublease : Bool
  mayAssign : Bool
  lesseeResiliationNoticeMonths : Nat
  deriving Repr, DecidableEq

/-- A low-rental lessee may resiliate at any time on the prescribed notice. -/
def article1995LowRentalLeaseProcedure : Article1995LowRentalLeaseProcedure :=
  ⟨false, false, 3⟩

end QuebecLaw.ResidentialLease
