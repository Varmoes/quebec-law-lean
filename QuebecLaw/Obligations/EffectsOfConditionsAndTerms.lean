import Std.Time

namespace QuebecLaw.Obligations

open Std.Time

/-- The debtor prevented fulfilment of the condition attached to their obligation. -/
def article1503ObligationBecomesAbsolute (debtorPreventedFulfilment : Bool) : Bool :=
  debtorPreventedFulfilment

/-- The creditor can take useful preservation measures while the condition is pending. -/
def article1504MayPreserveRights (conditionPending measureUsefulToPreserveRights : Bool) :
    Bool :=
  conditionPending && measureUsefulToPreserveRights

/-- Conditionality alone creates no bar to transfer or transmission of the obligation. -/
def article1505ConditionAloneBarsTransferOrTransmission : Bool := false

/-- The retroactive reference date applies between the parties and as to third persons. -/
def article1506RetroactiveDate (fulfilled : Bool) (dateObligatedConditionally : PlainDate) :
    Option PlainDate :=
  if fulfilled then some dateObligatedConditionally else none

inductive Article1507ConditionKind where
  | suspensive
  | resolutory
  deriving Repr, DecidableEq

inductive Article1507Effect where
  | noFulfilmentEffect
  | performanceAsIfObligationExistedSinceUndertaking
  | mutualRestitutionAsIfObligationNeverExisted
  deriving Repr, DecidableEq

def article1507Effect (kind : Article1507ConditionKind) (fulfilled : Bool) :
    Article1507Effect :=
  if fulfilled then
    match kind with
    | .suspensive => .performanceAsIfObligationExistedSinceUndertaking
    | .resolutory => .mutualRestitutionAsIfObligationNeverExisted
  else
    .noFulfilmentEffect

/-- A suspensive term postpones exigibility of an existing obligation. -/
def article1508HasSuspensiveTerm (obligationExists eventFutureAndCertain
    onlyExigibilitySuspended : Bool) : Bool :=
  obligationExists && eventFutureAndCertain && onlyExigibilitySuspended

theorem article1508_hasTerm_iff (existsNow futureCertain onlyDue : Bool) :
    article1508HasSuspensiveTerm existsNow futureCertain onlyDue = true ↔
      existsNow = true ∧ futureCertain = true ∧ onlyDue = true := by
  simp [article1508HasSuspensiveTerm, and_assoc]

/--
Calendar calculation for a positive art. 1509 period specified in days,
without a specific expiry date or other adjustments. The starting day is
excluded and the expiry day counts.
-/
def article1509ExpiryInDays (startDate : PlainDate) (periodInDays : Nat) : PlainDate :=
  startDate.addDays (Day.Offset.ofInt periodInDays)

/-- If the certain event fails to occur, use the day it normally should have occurred. -/
def article1510ExigibilityDate (eventConsideredCertainDidNotOccur : Bool) (normallyExpectedDate : PlainDate) :
    Option PlainDate :=
  if eventConsideredCertainDidNotOccur then some normallyExpectedDate else none

inductive TermBenefit where
  | debtor
  | creditor
  | both
  deriving Repr, DecidableEq

inductive TermParty where
  | debtor
  | creditor
  deriving Repr, DecidableEq

/-- A benefit otherwise apparent from law, agreement or circumstances overrides the default. -/
def article1511Benefit (apparentBenefit : Option TermBenefit) : TermBenefit :=
  apparentBenefit.getD .debtor

def article1511MayRenounceWithoutConsent (benefit : TermBenefit) (party : TermParty) : Bool :=
  match benefit, party with
  | .debtor, .debtor | .creditor, .creditor => true
  | _, _ => false

theorem article1511_jointBenefitBarsUnilateralRenunciation (party : TermParty) :
    article1511MayRenounceWithoutConsent .both party = false := by
  cases party <;> rfl

structure Article1512TermFacts where
  determinationDeferredOrLeftToPartyByAgreement : Bool
  reasonableTimeExpiredWithoutDetermination : Bool
  partyApplied : Bool
  natureOfObligationRequiresTerm : Bool
  noAgreementForDeterminingTerm : Bool
  deriving Repr

/--
The court's two routes to fix a term. Fixing the term itself requires
consideration of the obligation, the parties' situation and appropriate
circumstances. This check does not decide procedural requirements for the
second route.
-/
def Article1512TermFacts.courtMayFixTerm (facts : Article1512TermFacts) : Bool :=
  (facts.determinationDeferredOrLeftToPartyByAgreement &&
    facts.reasonableTimeExpiredWithoutDetermination && facts.partyApplied) ||
  (facts.natureOfObligationRequiresTerm && facts.noAgreementForDeterminingTerm)

end QuebecLaw.Obligations
