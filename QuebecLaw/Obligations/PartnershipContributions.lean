import QuebecLaw.Obligations.CivilLiabilityLimitsAndManagement

namespace QuebecLaw.Obligations

def article2198PartnerOwesContribution (partnerPromisedContribution : Bool) : Bool :=
  partnerPromisedContribution

/-- Interest runs from the due date for an unpaid promised monetary contribution. -/
def article2198InterestRunsFromDueDate (promisedMonetaryContributionNotMadeWhenDue :
    Bool) : Bool :=
  promisedMonetaryContributionNotMadeWhenDue

inductive Article2199ContributionKind where
  | ownership
  | enjoyment (normallyRenewedDuringPartnership : Bool)
  deriving Repr, DecidableEq

inductive Article2199TitleEffect where
  | transfersOwnership
  | grantsEnjoyment
  | transfersOwnershipSubjectToReturnOfEquivalentProperty
  deriving Repr, DecidableEq

def article2199PropertyContributionMade (applicableRightsTransferred
    propertyPlacedAtPartnershipDisposal : Bool) : Bool :=
  applicableRightsTransferred && propertyPlacedAtPartnershipDisposal

def Article2199ContributionKind.titleEffect (kind : Article2199ContributionKind) :
    Article2199TitleEffect :=
  match kind with
  | .ownership => .transfersOwnership
  | .enjoyment false => .grantsEnjoyment
  | .enjoyment true => .transfersOwnershipSubjectToReturnOfEquivalentProperty

inductive Article2199WarrantyAnalogy where
  | sellerToBuyer
  | lessorToLessee
  deriving Repr, DecidableEq

/-- The stated analogy depends on the form of contribution. -/
def Article2199ContributionKind.warrantyAnalogy (kind : Article2199ContributionKind) :
    Article2199WarrantyAnalogy :=
  match kind with
  | .ownership => .sellerToBuyer
  | .enjoyment _ => .lessorToLessee

def article2200ContributionDueContinuously (undertookKnowledgeOrActivityContribution
    stillPartner : Bool) : Bool :=
  undertookKnowledgeOrActivityContribution && stillPartner

def article2200OwesProfitFromContribution (profitRealizedFromKnowledgeOrActivityContribution :
    Bool) : Bool :=
  profitRealizedFromKnowledgeOrActivityContribution

def article2201ParticipationEntailsLossSharing (participatesInProfits : Bool) : Bool :=
  participatesInProfits

inductive Article2202ShareBasis where
  | specifiedForThisClass (share : LiabilityFraction)
  | onlyOneOtherClassSpecified (share : LiabilityFraction)
  | noSharesSpecified (otherPartnerCount : Nat)
  | interpretationRequired
  deriving Repr, DecidableEq

/-- Classes are assets, profits and losses. The second branch applies the statutory presumption. -/
def Article2202ShareBasis.assessedShare (basis : Article2202ShareBasis) :
    Option LiabilityFraction :=
  match basis with
  | .specifiedForThisClass share | .onlyOneOtherClassSpecified share => some share
  | .noSharesSpecified otherCount => some ⟨1, otherCount + 1⟩
  | .interpretationRequired => none

def article2203ProfitExclusionWithoutEffect (excludesPartnerFromProfits : Bool) : Bool :=
  excludesPartnerFromProfits

def article2203LossExemptionInopposableToThirdPersons (exemptsPartnerFromLossSharing :
    Bool) : Bool :=
  exemptsPartnerFromLossSharing

inductive Article2204PartnerActivity where
  | competesPersonally
  | competesForThirdPerson
  | deprivesPartnershipOfPromisedContribution
  | other
  deriving Repr, DecidableEq

def Article2204PartnerActivity.isProhibited (activity : Article2204PartnerActivity) : Bool :=
  decide (activity ≠ .other)

def Article2204PartnerActivity.profitBelongsToPartnership (activity : Article2204PartnerActivity)
    (profitAroseFromActivity : Bool) : Bool :=
  activity.isProhibited && profitAroseFromActivity

structure Article2205RecoveryAmounts where
  partnershipDisbursements : Nat
  indemnifiableObligationsForPartnership : Nat
  indemnifiableLossesActingForPartnership : Nat
  deriving Repr, DecidableEq

/-- The amounts must already qualify by their relationship to acting for the partnership. -/
def article2205Recovery (partnerInGoodFaith : Bool) (amounts : Article2205RecoveryAmounts) :
    Option Article2205RecoveryAmounts :=
  if partnerInGoodFaith then some amounts else none

structure Article2206PaymentAllocation where
  personalClaimAmount : LiabilityFraction
  partnershipClaimAmount : LiabilityFraction
  deriving Repr, DecidableEq

/--
Amounts use a common unit and payment is the amount allocable to the two claims.
The result uses exact fractions of that unit.
-/
def article2206AllocatePayment (commonDebtorOfPartnerAndPartnership claimsEquallyDue : Bool)
    (personalClaim partnershipClaim receivedPayment : Nat) : Option Article2206PaymentAllocation :=
  let total := personalClaim + partnershipClaim
  if commonDebtorOfPartnerAndPartnership && claimsEquallyDue && decide (0 < total) then
    some ⟨⟨receivedPayment * personalClaim, total⟩, ⟨receivedPayment * partnershipClaim, total⟩⟩
  else none

/-- An acquittance for the partner's own share does not prevent the duty to remit. -/
def article2207Remittance (partnerReceivedFullShareOfPartnershipClaim debtorBecameInsolvent : Bool)
    (amountReceived : Nat) : Option Nat :=
  if partnerReceivedFullShareOfPartnershipClaim && debtorBecameInsolvent then some amountReceived
  else none

def article2208UseAllowed (inPartnershipInterest consistentWithPropertyDestination
    preservesOtherPartnersEntitledUse : Bool) : Bool :=
  inPartnershipInterest && consistentWithPropertyDestination && preservesOtherPartnersEntitledUse

/-- This checks art. 2208 authority as among partners, subject to rules concerning third persons. -/
def article2208AuthorityToBind (dealInCourseOfPartnershipActivities partnersOpposedBeforeDeal
    authorityRestrictedForDeal : Bool) : Bool :=
  dealInCourseOfPartnershipActivities && !partnersOpposedBeforeDeal && !authorityRestrictedForDeal

end QuebecLaw.Obligations
