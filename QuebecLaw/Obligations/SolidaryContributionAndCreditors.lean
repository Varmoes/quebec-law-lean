import QuebecLaw.Obligations.CivilLiabilityLimitsAndManagement

namespace QuebecLaw.Obligations

structure SeparateSolidaryPaymentFacts where
  receivedSeparately : Bool
  receivedWithoutReserve : Bool
  acquittanceSpecifiesThisDebtorsShare : Bool
  deriving Repr

private def SeparateSolidaryPaymentFacts.receivedSpecifiedShareSeparatelyWithoutReserve
    (facts : SeparateSolidaryPaymentFacts) : Bool :=
  facts.receivedSeparately && facts.receivedWithoutReserve && facts.acquittanceSpecifiesThisDebtorsShare

/-- A qualifying receipt renounces solidarity only toward the debtor whose share was received. -/
def SeparateSolidaryPaymentFacts.renouncesSolidarityUnderArticle1533
    (facts : SeparateSolidaryPaymentFacts) : Bool :=
  facts.receivedSpecifiedShareSeparatelyWithoutReserve

inductive Article1534RecourseEffect where
  | retainedUnderArticle1534
  | lostForDuePaymentsOrInterestOnly
  | lostAlsoForFuturePaymentsOrInterestAndCapital
  deriving Repr, DecidableEq

/-- Applies to separate receipt of the debtor's share of periodic payments or interest. -/
def SeparateSolidaryPaymentFacts.periodicRecourseEffect (facts : SeparateSolidaryPaymentFacts)
    (separatePaymentContinuedThreeConsecutiveYears : Bool) : Article1534RecourseEffect :=
  if facts.receivedSpecifiedShareSeparatelyWithoutReserve then
    if separatePaymentContinuedThreeConsecutiveYears then
      .lostAlsoForFuturePaymentsOrInterestAndCapital
    else .lostForDuePaymentsOrInterestOnly
  else .retainedUnderArticle1534

def article1535LosesSolidaryRecourse (suedThisDebtorOnlyForShare debtorAcquiesced
    debtorCondemnedByJudgment : Bool) : Bool :=
  suedThisDebtorOnlyForShare && (debtorAcquiesced || debtorCondemnedByJudgment)

/-- The cap applies to the co-debtor's assessed share despite subrogation. -/
def article1536RecoveryWithinShare (solidaryDebtorPerformedObligation : Bool)
    (amountSought coDebtorsShare : Nat) : Bool :=
  solidaryDebtorPerformedObligation && decide (amountSought ≤ coDebtorsShare)

inductive ContributionInterests where
  | equal (numberOfOtherParticipants : Nat)
  | unequal (debtorInterestWeight : Nat) (otherInterestWeights : List Nat)
  deriving Repr, DecidableEq

/-- The weights use the same unit and include all participants in the allocation. -/
def ContributionInterests.fraction (interests : ContributionInterests) :
    Option LiabilityFraction :=
  match interests with
  | .equal otherCount => some ⟨1, otherCount + 1⟩
  | .unequal ownWeight otherWeights =>
    let total := ownWeight + otherWeights.sum
    if total = 0 then none else some ⟨ownWeight, total⟩

inductive Article1537ContributionBasis where
  | ordinary (interests : ContributionInterests)
  | exclusiveInterestOrSoleFault (thisDebtorIsExclusivelyInterestedOrSolelyAtFault : Bool)
  deriving Repr, DecidableEq

/-- In the special case the other debtors are treated as sureties toward the responsible debtor. -/
def Article1537ContributionBasis.share (basis : Article1537ContributionBasis) :
    Option LiabilityFraction :=
  match basis with
  | .ordinary interests => interests.fraction
  | .exclusiveInterestOrSoleFault responsible =>
    some ⟨if responsible then 1 else 0, 1⟩

inductive Article1538ContributionBearer where
  | coDebtor
  | creditorWhoRenouncedSolidarityAsToCoDebtor
  deriving Repr, DecidableEq

structure Article1538InsolvencyContribution where
  share : LiabilityFraction
  borneBy : Article1538ContributionBearer
  deriving Repr, DecidableEq

/--
The insolvency loss is allocated among the remaining co-debtors. A creditor
who renounced solidarity as to this co-debtor bears that co-debtor's share.
-/
def article1538InsolvencyContribution (interestsOfRemainingCoDebtors : ContributionInterests)
    (creditorRenouncedSolidarityAsToThisCoDebtor : Bool) : Option Article1538InsolvencyContribution :=
  interestsOfRemainingCoDebtors.fraction.map fun share =>
    ⟨share, if creditorRenouncedSolidarityAsToThisCoDebtor then
      .creditorWhoRenouncedSolidarityAsToCoDebtor else .coDebtor⟩

inductive Article1539ContributionDefense where
  | common (performingCoDebtorAlreadyRaisedAgainstCreditor : Bool)
  | personalToSuedDebtor
  | purelyPersonalToOtherCoDebtors
  deriving Repr, DecidableEq

/-- Defenses of a solidary debtor sued for reimbursement by the performing co-debtor. -/
def Article1539ContributionDefense.mayRaise (defense : Article1539ContributionDefense) : Bool :=
  match defense with
  | .common alreadyRaised => !alreadyRaised
  | .personalToSuedDebtor => true
  | .purelyPersonalToOtherCoDebtors => false

def article1540ObligationDividesAmongDebtorsHeirs (obligationIndivisible : Bool) : Bool :=
  !obligationIndivisible

/-- Express solidarity lets each creditor exact the whole performance and give full acquittance. -/
def article1541CreditorSolidarityExists (expresslyStipulated : Bool) : Bool :=
  expresslyStipulated

/-- Full performance in favour of a solidary creditor releases the debtor toward the others. -/
def article1542ReleasesTowardOtherCreditors (performedInFullInFavourOfOneSolidaryCreditor : Bool) :
    Bool :=
  performedInFullInFavourOfOneSolidaryCreditor

def article1543DebtorMayChooseSolidaryCreditor (hasBeenSuedByAnySolidaryCreditor : Bool) : Bool :=
  !hasBeenSuedByAnySolidaryCreditor

/-- A release or other non-payment extinction in relation to one creditor covers that share only. -/
def article1543NonpaymentExtinctionWithinShare (amountReleased affectedCreditorsShare : Nat) :
    Bool :=
  decide (amountReleased ≤ affectedCreditorsShare)

/-- Division by operation of law when a solidary creditor leaves multiple heirs. -/
def article1544ObligationDividesAmongCreditorsHeirs : Bool :=
  true

end QuebecLaw.Obligations
