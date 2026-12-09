namespace QuebecLaw.Obligations

inductive InstalmentRepossessionRegime where
  | consumerProtectionAct
  | exerciseOfHypothecaryRights
  deriving Repr, DecidableEq

/-- The governing regime for a seller or transferee electing repossession after default. -/
def article1749Regime (consumerContract : Bool) : InstalmentRepossessionRegime :=
  if consumerContract then .consumerProtectionAct else .exerciseOfHypothecaryRights

inductive ReservationPublicationStatus where
  | noPublicationDefectUnderThisRule
  | requiredButNotPublished
  | publishedLate (beforeImmediateBuyerResold : Bool)
  deriving Repr, DecidableEq

inductive Article1749PublicationEffect where
  | noSpecialRestrictionFromPublicationDefect
  | immediateBuyerOnlySubjectToBuyerCreatedRightsAndCharges
  | immediateBuyerOnlyWithLatePublicationCutoff
  | subsequentAcquirersAlsoWithLatePublicationCutoff
  deriving Repr, DecidableEq

/--
The publication-specific restriction, assuming general repossession requirements.
Repossession in the unpublished or late branches is in the property's existing
condition. The late cutoff preserves only rights and charges created by the
immediate buyer by the reservation publication date and already published then.
-/
def article1749PublicationEffect (status : ReservationPublicationStatus) :
    Article1749PublicationEffect :=
  match status with
  | .noPublicationDefectUnderThisRule => .noSpecialRestrictionFromPublicationDefect
  | .requiredButNotPublished => .immediateBuyerOnlySubjectToBuyerCreatedRightsAndCharges
  | .publishedLate false => .immediateBuyerOnlyWithLatePublicationCutoff
  | .publishedLate true => .subsequentAcquirersAlsoWithLatePublicationCutoff

/-- Article 1750 governs a transfer of ownership reserving redemption as a resolutory condition. -/
def article1750HasRedemptionSaleStructure (ownershipTransferred redemptionReserved : Bool) :
    Bool :=
  ownershipTransferred && redemptionReserved

inductive Article1750Opposability where
  | outsideSpecialMovableRule
  | notOpposableBecauseUnpublished
  | opposableFromSale
  | publishedWithoutRelationBackToSale
  deriving Repr, DecidableEq

/-- The optional number of days is supplied only for a legally effective publication. -/
def article1750RedemptionOpposability (coveredMovable : Bool)
    (publicationDaysAfterSale : Option Nat) : Article1750Opposability :=
  if !coveredMovable then .outsideSpecialMovableRule
  else
    match publicationDaysAfterSale with
    | none => .notOpposableBecauseUnpublished
    | some days =>
      if days ≤ 7 then .opposableFromSale else .publishedWithoutRelationBackToSale

/-- Applies to transfers of redemption rights for movables subject to art. 1750 publication. -/
def article1750TransferredRightOpposable (transferPublished : Bool) : Bool := transferPublished

inductive RedemptionPropertyType where
  | movable
  | immovable
  deriving Repr, DecidableEq

structure Article1751RedemptionNoticeRequirements where
  notifyBuyer : Bool
  notifyTargetedSubsequentAcquirers : Bool
  publishNotice : Bool
  publishedNoticeDays : Option Nat
  deriving Repr, DecidableEq

def article1751Requirements (rightPublished consumerContract : Bool)
    (propertyType : RedemptionPropertyType) : Article1751RedemptionNoticeRequirements :=
  if rightPublished then
    let days := match propertyType with
      | .immovable => 60
      | .movable => if consumerContract then 30 else 20
    ⟨true, true, true, some days⟩
  else ⟨true, false, false, none⟩

/-- Checks whether buyer-imposed charges are cleared on exercise of redemption. -/
def article1752TakesFreeOfBuyerCharges (publicationRequired publishedProperlyInTime : Bool) :
    Bool :=
  !publicationRequired || publishedProperlyInTime

/-- Month-based cap; precise calendar-term computation is separate. -/
def article1753RedemptionTermMonths (stipulatedMonths : Nat) : Nat :=
  min 60 stipulatedMonths

theorem article1753_redemptionTermAtMostSixtyMonths (months : Nat) :
    article1753RedemptionTermMonths months ≤ 60 :=
  Nat.min_le_left _ _

def article1754BuyerMayRequireWholeProperty (acquiredUndividedShare
    becameOwnerOfWholeByPartition sellerSeeksRedemption : Bool) : Bool :=
  acquiredUndividedShare && becameOwnerOfWholeByPartition && sellerSeeksRedemption

/-- The buyer may object to partial redemption and require the co-seller or coheir to take back the whole. -/
def article1755BuyerMayRequireWholeRedemption (singleContractJointSale
    sellerLeftMultipleHeirs partialRedemptionSought : Bool) : Bool :=
  (singleContractJointSale || sellerLeftMultipleHeirs) && partialRedemptionSought

structure Article1756MortgageCharacterization where
  sellerDeemedBorrower : Bool
  acquirerDeemedHypothecaryCreditor : Bool
  deriving Repr, DecidableEq

def article1756Characterization (redemptionSecuresLoan : Bool) :
    Article1756MortgageCharacterization :=
  ⟨redemptionSecuresLoan, redemptionSecuresLoan⟩

/-- Following the hypothecary rules is necessary to defeat the protected redemption right. -/
def article1756BarsLossOfRedemption (redemptionSecuresLoan
    acquirerFollowedHypothecaryEnforcementRules : Bool) : Bool :=
  redemptionSecuresLoan && !acquirerFollowedHypothecaryEnforcementRules

def article1757HasAuctionSaleStructure (offeredToSeveralPeople throughAuctioneer
    declaredSoldToLastAndHighestBidder : Bool) : Bool :=
  offeredToSeveralPeople && throughAuctioneer && declaredSoldToLastAndHighestBidder

/-- For a judicial auction conducted by a bailiff, compatible particulars of the published notice also govern. -/
def article1758MustFollowCompatibleNoticeParticulars (publishedByBailiff
    compatibleWithCivilProcedureAndAuctionRules : Bool) : Bool :=
  publishedByBailiff && compatibleWithCivilProcedureAndAuctionRules

def article1759SaleConditionOpposable (auctioneerCommunicatedToAttendeesBeforeBids : Bool) :
    Bool :=
  auctioneerCommunicatedToAttendeesBeforeBids

def article1760AuctioneerPersonallyBound (sellerIdentityDisclosedToSuccessfulBidder : Bool) :
    Bool :=
  !sellerIdentityDisclosedToSuccessfulBidder

end QuebecLaw.Obligations
