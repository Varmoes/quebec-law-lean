import QuebecLaw.Obligations.PaymentImputationAndTender

namespace QuebecLaw.Obligations

def article2733HypothecAloneDivestsGrantorOrPossessor : Bool := false

/-- A disposition is subject to the hypothecary creditor's rights. -/
def article2733MayDisposeUnderThisRule (respectsHypothecaryCreditorsRights : Bool) :
    Bool :=
  respectsHypothecaryCreditorsRights

inductive Article2734ChargedPropertyConduct where
  | destruction
  | deterioration
  | materialReductionInValue
  | other
  deriving Repr, DecidableEq

/-- Assumes action by the grantor or successor in title. -/
def Article2734ChargedPropertyConduct.prohibited (conduct : Article2734ChargedPropertyConduct)
    (ordinaryUse necessity : Bool) : Bool :=
  decide (conduct ≠ .other) && !ordinaryUse && !necessity

/-- Compensatory damages from a qualifying loss are secured by the same hypothec. -/
def article2734SameHypothecDamageAmount (qualifyingLoss : Bool)
    (compensatoryDamage outstandingClaim : Nat) : Nat :=
  if qualifyingLoss then min compensatoryDamage outstandingClaim else 0

def article2734ClaimRemainingAfterCollection (outstandingClaim collectedDamages : Nat) : Nat :=
  outstandingClaim - collectedDamages

/-- Neither liquidity nor exigibility is required to seek recognition and interrupt prescription. -/
def article2735MayBringRecognitionProceeding (hypothecaryCreditor : Bool) : Bool :=
  hypothecaryCreditor

def article2736CreditorPerformedPreservationDuty (tookNecessaryStepsToPreserve : Bool) : Bool :=
  tookNecessaryStepsToPreserve

def article2736CreditorWithDeliveryMayUse (grantorPermittedUse : Bool) : Bool :=
  grantorPermittedUse

def article2737CreditorCollectsFruitsAndRevenues : Bool := true

def article2737MustReturnCollectedFruits (contraryStipulation : Bool) : Bool :=
  !contraryStipulation

structure Article2737RevenueAllocation where
  appliedToExpenses : Nat
  appliedToInterest : Nat
  appliedToPrincipal : Nat
  unapplied : Nat
  deriving Repr, DecidableEq

/-- Default imputation of collected revenue in a common unit. -/
def article2737DefaultRevenueAllocation (contraryStipulation : Bool)
    (revenue expenses interestDue principalDue : Nat) : Option Article2737RevenueAllocation :=
  if contraryStipulation then none
  else
    let expensesPaid := min revenue expenses
    let remainder := article1570AllocateInterestFirst (revenue - expensesPaid) interestDue principalDue
    some ⟨expensesPaid, remainder.appliedToInterest, remainder.appliedToPrincipal, remainder.unapplied⟩

/-- The cash redemption of a legal person's shares must be by the issuer and received by the creditor. -/
def article2738TreatRedemptionPriceAsRevenue (issuerRedeemsSharesForCash
    creditorReceivedPrice : Bool) : Bool :=
  issuerRedeemsSharesForCash && creditorReceivedPrice

inductive Article2739ChargedPropertyLossCause where
  | superiorForce
  | age
  | perishableNature
  | normalAndAuthorizedUse
  | other
  deriving Repr, DecidableEq

/-- The other branch leaves liability to the applicable rules. -/
def Article2739ChargedPropertyLossCause.exemptsCreditor
    (cause : Article2739ChargedPropertyLossCause) : Bool :=
  match cause with
  | .superiorForce | .age | .perishableNature | .normalAndAuthorizedUse => true
  | .other => false

def article2740PreservationDisbursementReimbursable (wasMadeForPreservation : Bool)
    (disbursement : Nat) : Nat :=
  if wasMadeForPreservation then disbursement else 0

def article2741GrantorMayRecoverPossession (obligationPerformed creditorAbusesProperty : Bool) :
    Bool :=
  obligationPerformed || creditorAbusesProperty

def article2741CreditorLosesHypothec (judgmentRequiresCreditorToReturnProperty : Bool) : Bool :=
  judgmentRequiresCreditorToReturnProperty

/-- Payment of the heir's share alone is insufficient while any of the debt remains. -/
def article2742BarsDebtorHeirFromDemandingShare (heirPaidOwnShare wholeDebtPaid : Bool) :
    Bool :=
  heirPaidOwnShare && !wholeDebtPaid

def article2742BarsCreditorHeirFromReturningProperty (heirReceivedOwnShare
    returningWouldPrejudiceUnpaidCoheir : Bool) : Bool :=
  heirReceivedOwnShare && returningWouldPrejudiceUnpaidCoheir

inductive HypothecatedClaimPaymentKind where
  | revenue
  | repaymentOfCapital
  deriving Repr, DecidableEq

/-- This is the ordinary creditor collection rule; grantor authorization is separate. -/
def article2743CreditorCollects (kind : HypothecatedClaimPaymentKind)
    (hypothecInEffect capitalFellDue : Bool) : Bool :=
  hypothecInEffect &&
    match kind with
    | .revenue => true
    | .repaymentOfCapital => capitalFellDue

def article2743MustGiveAcquittance (creditorCollectedSums : Bool) : Bool :=
  creditorCollectedSums

inductive Article2743CollectionAllocation where
  | generalPaymentRulesEvenBeforeObligationDue
  | governedByContraryStipulation
  deriving Repr, DecidableEq

def article2743AllocationRule (contraryStipulation : Bool) : Article2743CollectionAllocation :=
  if contraryStipulation then .governedByContraryStipulation
  else .generalPaymentRulesEvenBeforeObligationDue

def article2744GrantorMayCollect (authorizedInConstitutingAct sumDue : Bool) : Bool :=
  authorizedInConstitutingAct && sumDue

def article2745CreditorMayWithdrawAuthorizationAtAnyTime : Bool := true

structure Article2745WithdrawalFacts where
  notifiedGrantorCreditorWillCollect : Bool
  notifiedDebtorOfHypothecatedRightsCreditorWillCollect : Bool
  withdrawalRegistered : Bool
  deriving Repr

def Article2745WithdrawalFacts.complies (facts : Article2745WithdrawalFacts) : Bool :=
  facts.notifiedGrantorCreditorWillCollect &&
    facts.notifiedDebtorOfHypothecatedRightsCreditorWillCollect && facts.withdrawalRegistered

/-- While the hypothec exists, art. 2746 imposes no duty to sue for capital or interest. -/
def article2746ArticleImposesDutyToSue : Bool := false

def article2746PaymentIrregularityNoticeComplies (paymentIrregularityInSumDue
    informedGrantorWithinReasonableTime : Bool) : Bool :=
  !paymentIrregularityInSumDue || informedGrantorWithinReasonableTime

/-- The creditor remits the surplus notwithstanding a contrary stipulation. -/
def article2747SurplusToRemit (sumsCollected principalOwed interestOwed costsOwed : Nat) : Nat :=
  sumsCollected - (principalOwed + interestOwed + costsOwed)

theorem article2747_noSurplusIfCollectionsDoNotExceedObligation (collected principal interest costs : Nat)
    (within : collected ≤ principal + interest + costs) :
    article2747SurplusToRemit collected principal interest costs = 0 :=
  Nat.sub_eq_zero_of_le within

end QuebecLaw.Obligations
