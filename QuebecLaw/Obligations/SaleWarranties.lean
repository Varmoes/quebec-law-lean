namespace QuebecLaw.Obligations

structure ImmovablePublicLawWarrantyFacts where
  qualifyingRestrictionViolated : Bool
  disclosedAtSale : Bool
  discoverableByPrudentBuyerFromNatureLocationAndUse : Bool
  registeredAtLandRegistry : Bool
  deriving Repr

/-- The qualifying restriction is a public-law exception to the ordinary law of ownership. -/
def ImmovablePublicLawWarrantyFacts.coveredUnderArticle1725
    (facts : ImmovablePublicLawWarrantyFacts) : Bool :=
  facts.qualifyingRestrictionViolated &&
    !(facts.disclosedAtSale || facts.discoverableByPrudentBuyerFromNatureLocationAndUse ||
      facts.registeredAtLandRegistry)

structure SoldPropertyDefectFacts where
  existedAtSale : Bool
  unfitForIntendedUse : Bool
  reducedUtilityWouldHaveChangedPurchaseOrPrice : Bool
  buyerKnewOfDefect : Bool
  discoverableByPrudentBuyerWithoutExpert : Bool
  deriving Repr

/-- Applies to the sold property and its accessories. The price decision must result from diminished utility. -/
def SoldPropertyDefectFacts.coveredUnderArticle1726 (facts : SoldPropertyDefectFacts) : Bool :=
  facts.existedAtSale && (facts.unfitForIntendedUse || facts.reducedUtilityWouldHaveChangedPurchaseOrPrice) &&
    !facts.buyerKnewOfDefect && !facts.discoverableByPrudentBuyerWithoutExpert

inductive Article1727LossCause where
  | latentDefectExistingAtSale
  | superiorForce
  | faultOfBuyer
  | other
  deriving Repr, DecidableEq

inductive Article1727LossEffect where
  | sellerBearsLossAndRestoresPrice
  | deductPropertyValueInConditionAtLoss
  | outsideModelledCases
  deriving Repr, DecidableEq

/-- Applies to loss of property in a qualifying latent-defect warranty claim. -/
def Article1727LossCause.effect (cause : Article1727LossCause) : Article1727LossEffect :=
  match cause with
  | .latentDefectExistingAtSale => .sellerBearsLossAndRestoresPrice
  | .superiorForce | .faultOfBuyer => .deductPropertyValueInConditionAtLoss
  | .other => .outsideModelledCases

/-- For the article 1727 deduction branch, take the nonnegative remainder in a common unit. -/
def article1727ClaimAfterValueDeduction (claim conditionValueAtLoss : Nat) : Nat :=
  claim - conditionValueAtLoss

theorem article1727_deductionCannotIncreaseClaim (claim valueAtLoss : Nat) :
    article1727ClaimAfterValueDeduction claim valueAtLoss ≤ claim :=
  Nat.sub_le claim valueAtLoss

/-- Additional reparation beyond price restoration for covered injury from a latent defect. -/
def article1728AdditionalReparationDue (sellerKnewOrCouldNotHaveBeenUnaware : Bool) : Bool :=
  sellerKnewOrCouldNotHaveBeenUnaware

inductive Article1729Presumption where
  | doesNotArise
  | defectPresumedPresentAtSale
  | rebuttedByBuyersImproperUse
  deriving Repr, DecidableEq

/-- Prematurity is judged against identical property or property of the same kind. -/
def article1729Presumption (professionalSeller prematureMalfunctionOrDeterioration
    buyersImproperUseCausedDefect : Bool) : Article1729Presumption :=
  if professionalSeller && prematureMalfunctionOrDeterioration then
    if buyersImproperUseCausedDefect then .rebuttedByBuyersImproperUse
    else .defectPresumedPresentAtSale
  else .doesNotArise

inductive Article1730SupplyRole where
  | manufacturer
  | distributesUnderOwnNameOrAsOwn
  | supplier
  | wholesaler
  | importer
  | other
  deriving Repr, DecidableEq

def Article1730SupplyRole.boundToSellersWarranty (role : Article1730SupplyRole) : Bool :=
  match role with
  | .manufacturer | .distributesUnderOwnNameOrAsOwn | .supplier | .wholesaler | .importer => true
  | .other => false

/-- Applies specifically to the warranty of quality. -/
def article1731JudicialSaleExcludesQualityWarranty (saleUnderJudicialAuthority : Bool) : Bool :=
  saleUnderJudicialAuthority

inductive LegalWarrantyClause where
  | addsObligations
  | diminishesEffects
  | excludesWarranty
  deriving Repr, DecidableEq

/-- A seller's own act or omission cannot be excluded under article 1732. -/
def LegalWarrantyClause.withinArticle1732 (clause : LegalWarrantyClause)
    (exemptsSellerForPersonalActOrOmission : Bool) : Bool :=
  match clause with
  | .addsObligations => true
  | .diminishesEffects | .excludesWarranty => !exemptsSellerForPersonalActOrOmission

/--
The undisclosed-defect input covers ownership or quality defects known or
that could not have been unknown to the seller. This is only the art. 1733
restriction; art. 1732 and other mandatory rules apply independently.
-/
def article1733RestrictionBarsLimitation (qualifyingDefectUndisclosed sellerProfessional
    buyerPurchasedAtOwnRisk : Bool) : Bool :=
  qualifyingDefectUndisclosed && (sellerProfessional || !buyerPurchasedAtOwnRisk)

structure BuyerDeliveryAndPaymentFacts where
  tookDelivery : Bool
  paidPriceAtDeliveryTimeAndPlace : Bool
  paidApplicableSaleInstrumentExpenses : Bool
  deriving Repr

def BuyerDeliveryAndPaymentFacts.obligationsMetUnderArticle1734
    (facts : BuyerDeliveryAndPaymentFacts) : Bool :=
  facts.tookDelivery && facts.paidPriceAtDeliveryTimeAndPlace &&
    facts.paidApplicableSaleInstrumentExpenses

inductive Article1735InterestAnchor where
  | delivery
  | expirationOfAgreedPeriod
  deriving Repr, DecidableEq

def article1735InterestAnchor (hasAgreedPeriod : Bool) : Article1735InterestAnchor :=
  if hasAgreedPeriod then .expirationOfAgreedPeriod else .delivery

/-- Applies to failure by a seller of movable property to deliver it. -/
def article1736BuyerMayConsiderResolved (movableProperty sellerFailedToDeliver
    defaultByOperationOfLaw demandPeriodExpiredWithoutDelivery : Bool) : Bool :=
  movableProperty && sellerFailedToDeliver &&
    (defaultByOperationOfLaw || demandPeriodExpiredWithoutDelivery)

end QuebecLaw.Obligations
