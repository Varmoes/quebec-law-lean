namespace QuebecLaw.Prescription

inductive PrescriptionKind where
  | acquisitive
  | extinctive
  deriving Repr, DecidableEq

inductive PrescriptionEffect where
  | acquisition
  | release
  deriving Repr, DecidableEq

def article2875Effect : PrescriptionKind → PrescriptionEffect
  | .acquisitive => .acquisition
  | .extinctive => .release

def article2876ObjectIsNotExcluded
    (outsideCommerce nonTransferable inappropriable : Bool) : Bool :=
  !(outsideCommerce || nonTransferable || inappropriable)

/-- The default applies to everyone, including the State. -/
def article2877DefaultApplies (expressExceptionApplies : Bool) : Bool :=
  !expressExceptionApplies

inductive PrescriptionOrForfeitureGround where
  | prescription
  | expresslyProvidedForfeiture
  | other
  deriving Repr, DecidableEq

inductive PrescriptionOwnMotionRule where
  | raisingPrescriptionForbidden
  | declaringForfeitureRequired
  | noRuleEstablished
  deriving Repr, DecidableEq

def article2878OwnMotionRule : PrescriptionOrForfeitureGround → PrescriptionOwnMotionRule
  | .prescription => .raisingPrescriptionForbidden
  | .expresslyProvidedForfeiture => .declaringForfeitureRequired
  | .other => .noRuleEstablished

inductive PrescriptionDeadlineAdjustment where
  | noAdjustment
  | nominalLastDaySaturdayOrHoliday (completedDaysToNextWorkingDay : Nat)
  deriving Repr, DecidableEq

/-- The period and elapsed days exclude the first day. The adjustment is the
positive calendar distance from the nominal final day to the next working day. -/
def article2879Completed
    (periodDays completedDaysAfterStart : Nat) (adjustment : PrescriptionDeadlineAdjustment) :
    Bool :=
  let finalDay := match adjustment with
    | .noAdjustment => periodDays
    | .nominalLastDaySaturdayOrHoliday days => periodDays + days
  decide (finalDay ≤ completedDaysAfterStart)

inductive PrescriptionStartingEvent where
  | dispossession
  | rightOfActionArises
  deriving Repr, DecidableEq

/-- General starting events, subject to special prescription provisions. -/
def article2880StartingEvent : PrescriptionKind → PrescriptionStartingEvent
  | .acquisitive => .dispossession
  | .extinctive => .rightOfActionArises

/-- This rule applies at every stage, including appeal. -/
def article2881MayPlead (partyManifestedIntentionToRenounce : Bool) : Bool :=
  !partyManifestedIntentionToRenounce

def article2882DefenceSurvivesDirectActionExpiry
    (groundCanDefeatCurrentAction wasValidDefenceWhileDirectActionAvailable : Bool) : Bool :=
  groundCanDefeatCurrentAction && wasValidDefenceWhileDirectActionAvailable

def article2882AcceptedDefenceRevivesPrescribedAction : Bool :=
  false

end QuebecLaw.Prescription
