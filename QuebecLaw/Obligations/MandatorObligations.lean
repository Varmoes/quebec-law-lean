import Std.Time
import QuebecLaw.Obligations.SimulationAndCivilLiability

namespace QuebecLaw.Obligations

def article2149CooperationDutyMet (mandatorCooperatedToFacilitatePerformance : Bool) : Bool :=
  mandatorCooperatedToFacilitatePerformance

structure Article2150PaymentFacts where
  advanceRequested : Bool
  necessaryAdvanceInCents : Nat
  reasonableExpensesIncurredInCents : Nat
  remunerationOwedInCents : Nat
  deriving Repr

structure Article2150Payments where
  advanceInCents : Nat
  reimbursementInCents : Nat
  remunerationInCents : Nat
  deriving Repr, DecidableEq

/-- The amounts are classified obligations, before accounting for any money already paid. -/
def Article2150PaymentFacts.payments (facts : Article2150PaymentFacts) : Article2150Payments :=
  ⟨if facts.advanceRequested then facts.necessaryAdvanceInCents else 0,
    facts.reasonableExpensesIncurredInCents, facts.remunerationOwedInCents⟩

/-- Interest on an expense from performance runs from the supplied disbursement date. -/
def article2151InterestStartDate (expenseIncurredInPerformance : Bool)
    (disbursementDate : Std.Time.PlainDate) : Option Std.Time.PlainDate :=
  if expenseIncurredInPerformance then some disbursementDate else none

inductive Article2152MandataryAct where
  | withinMandate (contractedObligationTowardsThirdPerson : Bool)
  | exceedsMandate (mandatorRatified : Bool)
  | afterTerminationOfOtherwiseApplicableMandate
      (mandatorRatified mandataryUnawareOfTerminationAtAct : Bool)
  deriving Repr, DecidableEq

inductive Article2152MandatorEffect where
  | dischargesMandataryFromObligationToThirdPerson
  | fullyLiableToMandatary
  | noDutyEstablishedUnderArticle2152
  deriving Repr, DecidableEq

def article2152MandatorEffect (act : Article2152MandataryAct) : Article2152MandatorEffect :=
  match act with
  | .withinMandate true => .dischargesMandataryFromObligationToThirdPerson
  | .exceedsMandate true => .fullyLiableToMandatary
  | .afterTerminationOfOtherwiseApplicableMandate ratified unaware =>
    if ratified || unaware then .fullyLiableToMandatary else .noDutyEstablishedUnderArticle2152
  | .withinMandate false | .exceedsMandate false => .noDutyEstablishedUnderArticle2152

/-- The comparison is with the way the mandator had indicated, and gives a presumption. -/
def article2153RatificationPresumed (actExceedsMandate
    mannerMoreAdvantageousToMandatorThanIndicated : Bool) : Bool :=
  actExceedsMandate && mannerMoreAdvantageousToMandatorThanIndicated

def article2154MandatorMustIndemnify (injuryFromMandatePerformance : Option CivilInjuryKind)
    (mandataryCommittedFault : Bool) : Bool :=
  injuryFromMandatePerformance.isSome && !mandataryCommittedFault

/-- The amount was already owed. The result concerns payment despite an unsuccessful matter. -/
def article2155PayableDespiteLackOfSuccess (amountAlreadyOwedInCents : Nat)
    (faultAttributableToMandatary : Bool) : Option Nat :=
  if faultAttributableToMandatary then none else some amountAlreadyOwedInCents

/-- Classifies their obligations towards the mandatary under Article 2156. -/
def article2156MandatorsObligationsAreSolidary (personsWhoGaveSameMandate : Nat) : Bool :=
  decide (2 ≤ personsWhoGaveSameMandate)

theorem article2156_mandatorsObligationsAreSolidary_iff (mandators : Nat) :
    article2156MandatorsObligationsAreSolidary mandators = true ↔ 2 ≤ mandators := by
  simp [article2156MandatorsObligationsAreSolidary]

end QuebecLaw.Obligations
