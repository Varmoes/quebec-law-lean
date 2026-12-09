namespace QuebecLaw.Obligations

/-- Article 1761 prohibits withdrawal by a bidder at any time. -/
def article1761BidderMayWithdrawBid : Bool := false

def article1762AuctionSalePerfected (auctioneerDeclaredPropertySoldToLastBidder : Bool) :
    Bool :=
  auctioneerDeclaredPropertySoldToLastBidder

inductive Article1762EvidenceRule where
  | registerEntryProvesSale
  | testimonyAdmissibleInAbsenceOfEntry
  deriving Repr, DecidableEq

def article1762EvidenceRule (auctioneerRegisterContainsWinningNameAndBid : Bool) :
    Article1762EvidenceRule :=
  if auctioneerRegisterContainsWinningNameAndBid then .registerEntryProvesSale
  else .testimonyAdmissibleInAbsenceOfEntry

/-- The period runs from a request by either party in an immovable auction sale. -/
def article1763ExecutionPeriodInDays (immovableAuctionSale partyRequestedExecution : Bool) :
    Option Nat :=
  if immovableAuctionSale && partyRequestedExecution then some 10 else none

/-- The supplied elapsed days are measured from the triggering request. -/
def article1763ActExecutedInTime (immovableAuctionSale partyRequestedExecution : Bool)
    (executionDaysAfterRequest : Nat) : Bool :=
  match article1763ExecutionPeriodInDays immovableAuctionSale partyRequestedExecution with
  | none => false
  | some period => decide (executionDaysAfterRequest ≤ period)

theorem article1763_actExecutedInTime_iff (immovableAuction request : Bool) (days : Nat) :
    article1763ActExecutedInTime immovableAuction request days = true ↔
      immovableAuction = true ∧ request = true ∧ days ≤ 10 := by
  cases immovableAuction <;> cases request <;>
    simp [article1763ActExecutedInTime, article1763ExecutionPeriodInDays]

/-- The resale route is additional to the ordinary seller's remedies. -/
def article1765MayResellForFalseBidding (buyerFailedToPayAsRequired resaleAccordingToUsage
    sufficientNoticeGiven : Bool) : Bool :=
  buyerFailedToPayAsRequired && resaleAccordingToUsage && sufficientNoticeGiven

/-- A false bidder may neither bid again at the resale nor claim proceeds above the initial price. -/
def article1765FalseBidderMayBidAtResale : Bool := false

def article1765FalseBidderMayClaimExcess : Bool := false

/-- The false bidder owes the difference only when the resale price is lower. -/
def article1765PriceShortfallInCents (initialPriceInCents resalePriceInCents : Nat) : Nat :=
  initialPriceInCents - resalePriceInCents

inductive Article1765ForcedSaleClaimant where
  | seller
  | personWhosePropertyWasSeized
  | creditorWithJudgment
  | outsideDesignatedClaimants
  deriving Repr, DecidableEq

/-- The claim concerns interest, costs or damages arising from the false bidder's default. -/
def article1765ForcedSaleAdditionalLiability (forcedSale liabilityArisesFromDefault : Bool)
    (claimant : Article1765ForcedSaleClaimant) : Bool :=
  forcedSale && liabilityArisesFromDefault && (claimant != .outsideDesignatedClaimants)

inductive Article1766DefendantRole where
  | seller
  | sellerCreditorWhoReceivedPrice (priceRemittedInCents : Nat)
  | seizingCreditor (damagesResultedFromSeizureOrSaleIrregularity : Bool)
  | other
  deriving Repr, DecidableEq

inductive Article1766Claim where
  | pricePaidPlusInterestAndCosts (pricePaidInCents : Nat)
  | priceRemittedPlusInterestSubjectToBenefitOfDiscussion (priceRemittedInCents : Nat)
  | damagesFromIrregularity
  deriving Repr, DecidableEq

/--
Assesses a claimed route for a successful bidder whose ownership is impaired
following seizure by a creditor of the seller. Defendant roles may overlap.
-/
def article1766Claim (successfulBidderOwnershipImpairedBySellerCreditorSeizure : Bool)
    (pricePaidInCents : Nat) (defendantRole : Article1766DefendantRole) : Option Article1766Claim :=
  if !successfulBidderOwnershipImpairedBySellerCreditorSeizure then none
  else
    match defendantRole with
    | .seller => some (.pricePaidPlusInterestAndCosts pricePaidInCents)
    | .sellerCreditorWhoReceivedPrice remitted =>
      some (.priceRemittedPlusInterestSubjectToBenefitOfDiscussion remitted)
    | .seizingCreditor true => some .damagesFromIrregularity
    | .seizingCreditor false | .other => none

end QuebecLaw.Obligations
