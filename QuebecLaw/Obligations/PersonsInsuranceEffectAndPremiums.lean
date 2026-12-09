import QuebecLaw.Obligations.InsuranceClassification

namespace QuebecLaw.Obligations

/-- Life insurance takes effect at the classified acceptance event if each condition is met. -/
def article2425LifeInsuranceEffectiveAt {Time : Type} (insurerAcceptance : Option Time)
    (acceptedWithoutModification initialPremiumPaid insurabilityUnchangedSinceSignature : Bool) :
    Option Time :=
  if acceptedWithoutModification && initialPremiumPaid && insurabilityUnchangedSinceSignature then
    insurerAcceptance
  else none

inductive Article2426PolicyDelivery (Time : Type) where
  | deliveredToPolicyholder (deliveryTime : Time)
  | givenToInsurersRepresentativeForUnconditionalDelivery (deliveryTime : Time)
      (policyConformsToApplication : Bool)
  | noQualifyingDelivery
  deriving Repr, DecidableEq

/-- Direct delivery does not depend on the identity of the person making it. -/
def Article2426PolicyDelivery.accidentOrSicknessInsuranceEffectiveAt {Time : Type}
    (delivery : Article2426PolicyDelivery Time) : Option Time :=
  match delivery with
  | .deliveredToPolicyholder time => some time
  | .givenToInsurersRepresentativeForUnconditionalDelivery time true => some time
  | .givenToInsurersRepresentativeForUnconditionalDelivery _ false
  | .noQualifyingDelivery => none

inductive Article2427StatutoryGraceStatus where
  | initialPremiumOutsideStatutoryGrace
  | paidWithinStatutoryGrace
  | inForceDuringStatutoryGrace
  | terminatesForNonpaymentUnderStatutoryPeriod
  deriving Repr, DecidableEq

def article2427StatutoryGraceDays : Nat :=
  30

/--
This assesses only the statutory grace period. It runs concurrently with
any contractual grace period and may not be shortened by agreement.
-/
def article2427StatutoryGraceStatus (initialPremium paidWithinStatutoryGrace
    statutoryThirtyDaysElapsed : Bool) : Article2427StatutoryGraceStatus :=
  if initialPremium then .initialPremiumOutsideStatutoryGrace
  else if paidWithinStatutoryGrace then .paidWithinStatutoryGrace
  else if statutoryThirtyDaysElapsed then .terminatesForNonpaymentUnderStatutoryPeriod
  else .inForceDuringStatutoryGrace

inductive Article2428BillPresentation where
  | honouredOnFirstPresentation
  | dishonouredBecauseOfIssuersDeath (premiumPaid : Bool)
  | other
  deriving Repr, DecidableEq

def Article2428BillPresentation.paymentDeemedMade (bill : Article2428BillPresentation) :
    Bool :=
  match bill with
  | .honouredOnFirstPresentation => true
  | .dishonouredBecauseOfIssuersDeath premiumPaid => premiumPaid
  | .other => false

def article2429GraceRuleBarsInterest (kind : PersonsInsuranceKind)
    (withinPaymentPeriod : Bool) : Bool :=
  withinPaymentPeriod && decide (kind ≠ .group)

/-- Use a common unit; the check is separate from the insurer's entitlement to interest. -/
def article2429PremiumInterestWithinLimit (chargedRate regulatoryMaximum : Nat) : Bool :=
  decide (chargedRate ≤ regulatoryMaximum)

/-- Tests the written prior-notice condition for nonpayment cancellation of a policy in force. -/
def article2430MeetsCancellationNoticeMinimum (debtorNotifiedInWriting : Bool)
    (advanceNoticeDays : Nat) : Bool :=
  debtorNotifiedInWriting && decide (15 ≤ advanceNoticeDays)

structure Article2431ReinstatementFacts where
  individualLifeInsuranceCancelledForNonpayment : Bool
  policyholderAppliedWithinTwoYearsOfCancellation : Bool
  policyholderEstablishedContinuedInsurabilityUnderCancelledContract : Bool
  surrenderValuePaid : Bool
  policyholderElectedReductionOrExtensionOfCoverage : Bool
  deriving Repr

def Article2431ReinstatementFacts.insurerMustReinstate (facts : Article2431ReinstatementFacts) :
    Bool :=
  facts.individualLifeInsuranceCancelledForNonpayment &&
    facts.policyholderAppliedWithinTwoYearsOfCancellation &&
    facts.policyholderEstablishedContinuedInsurabilityUnderCancelledContract &&
    !facts.surrenderValuePaid && !facts.policyholderElectedReductionOrExtensionOfCoverage

/-- Amounts use a common unit, and interest is assessed subject to the regulatory ceiling. -/
def article2431PolicyholderAmountOwed (overduePremiums outstandingPolicyAdvances
    permittedInterest : Nat) : Nat :=
  overduePremiums + outstandingPolicyAdvances + permittedInterest

def article2432AmountPayableFromAdvances (amountNeeded availablePolicyAdvances
    contractualCeiling : Nat) : Nat :=
  min amountNeeded (min availablePolicyAdvances contractualCeiling)

def article2433MayDemandOverduePremiumsAtSettlement (kind : PersonsInsuranceKind)
    (subject : PersonsInsuranceSubject) : Bool :=
  match subject with
  | .life => decide (kind = .group)
  | .physicalIntegrity | .health => true

/-- Individual coverage permits a deduction limited to overdue premiums and payable benefits. -/
def article2433DeductionFromBenefits (kind : PersonsInsuranceKind)
    (overduePremiums payableBenefits : Nat) : Nat :=
  match kind with
  | .individual => min overduePremiums payableBenefits
  | .group => 0

inductive Article2434ReinstatementGround where
  | annulmentOrReductionForRiskMisrepresentationOrConcealment
  | givesEffectToSuicideExclusion
  | other
  deriving Repr, DecidableEq

/-- The two-year period runs anew from reinstatement for the listed grounds. -/
def article2434RestartedPeriodInYears (contractReinstated : Bool)
    (ground : Article2434ReinstatementGround) : Option Nat :=
  if contractReinstated && decide (ground ≠ .other) then some 2 else none

end QuebecLaw.Obligations
