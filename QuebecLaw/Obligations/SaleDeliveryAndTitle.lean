namespace QuebecLaw.Obligations

structure Article1713SellerAuthorityFacts where
  sellerOwnedPropertyAtSale : Bool
  sellerChargedWithSale : Bool
  sellerAuthorizedToSell : Bool
  sellerBecameOwnerBeforeAnnulment : Bool
  deriving Repr

/-- An unauthorized sale of another's property may be annulled, subject to subsequent ownership. -/
def Article1713SellerAuthorityFacts.annulmentGroundExists
    (facts : Article1713SellerAuthorityFacts) : Bool :=
  !facts.sellerOwnedPropertyAtSale && !facts.sellerChargedWithSale &&
    !facts.sellerAuthorizedToSell && !facts.sellerBecameOwnerBeforeAnnulment

structure Article1714OwnerRecoveryFacts where
  claimantTrueOwner : Bool
  saleUnderJudicialAuthority : Bool
  buyerCanSetUpAcquisitivePrescription : Bool
  deriving Repr

/-- Assumes art. 1713 provides a ground to annul the sale. -/
def Article1714OwnerRecoveryFacts.maySeekAnnulmentAndRevendicate
    (facts : Article1714OwnerRecoveryFacts) : Bool :=
  facts.claimantTrueOwner && !facts.saleUnderJudicialAuthority &&
    !facts.buyerCanSetUpAcquisitivePrescription

/-- The owner reimburses the price paid in a qualifying recovery from a good-faith buyer. -/
def article1714ReimbursementPrice (ownerRevendicates movableSoldInOrdinaryCourseOfEnterprise
    buyerInGoodFaith : Bool) (pricePaid : Nat) : Option Nat :=
  if ownerRevendicates && movableSoldInOrdinaryCourseOfEnterprise && buyerInGoodFaith then
    some pricePaid
  else none

/-- The art. 1715 buyer's annulment route requires the owner's entitlement to revendicate. -/
def article1715BuyerMaySeekAnnulment (ownerEntitledToRevendicate : Bool) : Bool :=
  ownerEntitledToRevendicate

inductive Article1716SellerDuty where
  | deliverProperty
  | warrantOwnershipByOperationOfLaw
  | warrantQualityByOperationOfLaw
  deriving Repr, DecidableEq

/-- The seller's delivery duty and statutory warranties under the sale. -/
def article1716SellerDuties : List Article1716SellerDuty :=
  [.deliverProperty, .warrantOwnershipByOperationOfLaw, .warrantQualityByOperationOfLaw]

def article1717DeliveryFulfilled (sellerPutBuyerInPossession sellerConsentedToBuyerTakingPossession
    allObstaclesRemoved : Bool) : Bool :=
  (sellerPutBuyerInPossession || sellerConsentedToBuyerTakingPossession) && allObstaclesRemoved

def article1718DeliveryContentsConform (conditionAsAtSale includesAllAccessories : Bool) :
    Bool :=
  conditionAsAtSale && includesAllAccessories

structure Article1719TitleDeliveryFacts where
  ownershipTitlesInPossessionHandedOver : Bool
  immovableSale : Bool
  acquisitionActCopyProvided : Bool
  previousTitleCopiesInPossessionProvided : Bool
  locationCertificateCopyInPossessionProvided : Bool
  deriving Repr

/-- The possession-qualified checks are satisfied when there is no such document in possession. -/
def Article1719TitleDeliveryFacts.complies (facts : Article1719TitleDeliveryFacts) : Bool :=
  facts.ownershipTitlesInPossessionHandedOver &&
    (!facts.immovableSale ||
      (facts.acquisitionActCopyProvided && facts.previousTitleCopiesInPossessionProvided &&
        facts.locationCertificateCopyInPossessionProvided))

/-- A flat price does not by itself prevent the obligation to deliver the stated measure. -/
def article1720OwesContractMeasure (contractSpecifiesAreaVolumeOrQuantity
    obviouslyIndividualizedAndSoldWithoutRegardToMeasure : Bool) : Bool :=
  contractSpecifiesAreaVolumeOrQuantity && !obviouslyIndividualizedAndSoldWithoutRegardToMeasure

def article1721ExcusedFromDelivery (sellerGrantedTimeToPay buyerBecameInsolventSinceSale : Bool) :
    Bool :=
  sellerGrantedTimeToPay && buyerBecameInsolventSinceSale

inductive Article1722ExpenseKind where
  | delivery
  | removal
  deriving Repr, DecidableEq

inductive Article1722ExpenseBearer where
  | seller
  | buyer
  deriving Repr, DecidableEq

def Article1722ExpenseKind.bearer (expense : Article1722ExpenseKind) :
    Article1722ExpenseBearer :=
  match expense with
  | .delivery => .seller
  | .removal => .buyer

/-- Takes an existing right affecting the property under art. 1723. -/
def article1723WarrantsAgainstRight (sellerDeclaredRightAtSale : Bool) : Bool :=
  !sellerDeclaredRightAtSale

/-- Disclosure or registration does not excuse the discharge of an existing hypothec. -/
def article1723MustDischargeHypothec (buyerAssumedSecuredDebt : Bool) : Bool :=
  !buyerAssumedSecuredDebt

inductive Article1724Encroachment where
  | bySeller (declaredAtSale : Bool)
  | byThirdPerson (startedBeforeSale knownToSeller : Bool)
  deriving Repr, DecidableEq

def Article1724Encroachment.coveredByWarranty (encroachment : Article1724Encroachment) : Bool :=
  match encroachment with
  | .bySeller declaredAtSale => !declaredAtSale
  | .byThirdPerson startedBeforeSale knownToSeller => startedBeforeSale && knownToSeller

end QuebecLaw.Obligations
