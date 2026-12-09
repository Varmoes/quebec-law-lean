namespace QuebecLaw.Obligations

def article2475AssignmentAllowed (insurerConsents assigneeHasInsurableInterest : Bool) : Bool :=
  insurerConsents && assigneeHasInsurableInterest

inductive DamageInsuranceContinuationEvent where
  | death
  | bankruptcy
  | assignmentOfInsuredInterestToCoinsured
  | other
  deriving Repr, DecidableEq

inductive DamageInsuranceSuccessor where
  | heir
  | trusteeInBankruptcy
  | remainingInsured
  deriving Repr, DecidableEq

def article2476ContinuesFor (event : DamageInsuranceContinuationEvent)
    (successorPerformsInsuredObligations : Bool) : Option DamageInsuranceSuccessor :=
  if !successorPerformsInsuredObligations then none
  else
    match event with
    | .death => some .heir
    | .bankruptcy => some .trusteeInBankruptcy
    | .assignmentOfInsuredInterestToCoinsured => some .remainingInsured
    | .other => none

/-- The elapsed days run from the latest qualifying receipt at a last known address
among required named insureds, accounting for any duly mandated named insured. -/
def article2477InsurerCancellationEffective (requiredNoticeReceived : Bool)
    (elapsedDaysAfterQualifyingReceipt : Nat) : Bool :=
  requiredNoticeReceived && decide (15 ≤ elapsedDaysAfterQualifyingReceipt)

/-- Effective when the insurer has received the last required written notice. -/
def article2477InsuredCancellationEffective
    (insurerReceivedWritingFromAllNamedInsuredOrMandataries : Bool) : Bool :=
  insurerReceivedWritingFromAllNamedInsuredOrMandataries

/-- Checks the protection for a prejudicial cancellation or amendment. -/
def article2478HypothecaryNoticeRequirementMet
    (indemnityHypothecNotified insurerGaveNoticeToCreditor : Bool)
    (daysOfAdvanceNotice : Nat) : Bool :=
  !indemnityHypothecNotified || (insurerGaveNoticeToCreditor && decide (15 ≤ daysOfAdvanceNotice))

inductive DamageCancellationInitiator where
  | insurer
  | insured
  deriving Repr, DecidableEq

inductive EarnedPremiumCalculation where
  | dayByDay
  | shortTermRate
  deriving Repr, DecidableEq

def article2479EarnedPremiumMethod : DamageCancellationInitiator → EarnedPremiumCalculation
  | .insurer => .dayByDay
  | .insured => .shortTermRate

def article2479Refund (premiumPaid earnedPremium : Nat) : Nat :=
  premiumPaid - earnedPremium

def article2479_1PayRefundToClaimant (validAssignmentOrHypothecToPremiumPayer
    insurerReceivedNotice : Bool) : Bool :=
  validAssignmentOrHypothecToPremiumPayer && insurerReceivedNotice

def article2479_1OpposableToThirdPersons (insurerReceivedNotice : Bool) : Bool :=
  insurerReceivedNotice

/-- For distinct receipt times on competing interests over the same refund right. -/
def article2479_1EarlierNoticeHasPriority (firstReceived secondReceived : Nat) : Bool :=
  decide (firstReceived < secondReceived)

end QuebecLaw.Obligations
