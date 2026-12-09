import QuebecLaw.Obligations.SaleWarranties

namespace QuebecLaw.Obligations

example : (ImmovablePublicLawWarrantyFacts.mk true false false false).coveredUnderArticle1725 =
    true := rfl
example : (ImmovablePublicLawWarrantyFacts.mk true true false false).coveredUnderArticle1725 =
    false := rfl
example : (ImmovablePublicLawWarrantyFacts.mk true false true false).coveredUnderArticle1725 =
    false := rfl
example : (ImmovablePublicLawWarrantyFacts.mk true false false true).coveredUnderArticle1725 =
    false := rfl

example : (SoldPropertyDefectFacts.mk true true false false false).coveredUnderArticle1726 =
    true := rfl
example : (SoldPropertyDefectFacts.mk true false true false false).coveredUnderArticle1726 =
    true := rfl
example : (SoldPropertyDefectFacts.mk true true false true false).coveredUnderArticle1726 =
    false := rfl
example : (SoldPropertyDefectFacts.mk true true false false true).coveredUnderArticle1726 =
    false := rfl
example : (SoldPropertyDefectFacts.mk false true false false false).coveredUnderArticle1726 =
    false := rfl

example : Article1727LossCause.latentDefectExistingAtSale.effect =
    .sellerBearsLossAndRestoresPrice := rfl
example : Article1727LossCause.superiorForce.effect = .deductPropertyValueInConditionAtLoss :=
  rfl
example : Article1727LossCause.faultOfBuyer.effect = .deductPropertyValueInConditionAtLoss :=
  rfl
example : article1727ClaimAfterValueDeduction 600 250 = 350 := by decide
example : article1727ClaimAfterValueDeduction 200 250 = 0 := by decide
example : article1728AdditionalReparationDue true = true := rfl

example : article1729Presumption true true false = .defectPresumedPresentAtSale := rfl
example : article1729Presumption true true true = .rebuttedByBuyersImproperUse := rfl
example : article1729Presumption false true false = .doesNotArise := rfl

example : Article1730SupplyRole.distributesUnderOwnNameOrAsOwn.boundToSellersWarranty =
    true := rfl
example : Article1730SupplyRole.importer.boundToSellersWarranty = true := rfl
example : Article1730SupplyRole.other.boundToSellersWarranty = false := rfl
example : article1731JudicialSaleExcludesQualityWarranty true = true := rfl

example : LegalWarrantyClause.addsObligations.withinArticle1732 false = true := rfl
example : LegalWarrantyClause.excludesWarranty.withinArticle1732 false = true := rfl
example : LegalWarrantyClause.diminishesEffects.withinArticle1732 true = false := rfl
example : article1733RestrictionBarsLimitation true false true = false := rfl
example : article1733RestrictionBarsLimitation true false false = true := rfl
example : article1733RestrictionBarsLimitation true true true = true := rfl

example : (BuyerDeliveryAndPaymentFacts.mk true true true).obligationsMetUnderArticle1734 =
    true := rfl
example : (BuyerDeliveryAndPaymentFacts.mk true false true).obligationsMetUnderArticle1734 =
    false := rfl
example : article1735InterestAnchor false = .delivery := rfl
example : article1735InterestAnchor true = .expirationOfAgreedPeriod := rfl
example : article1736BuyerMayConsiderResolved true true true false = true := rfl
example : article1736BuyerMayConsiderResolved true true false true = true := rfl
example : article1736BuyerMayConsiderResolved false true true false = false := rfl
example : article1736BuyerMayConsiderResolved true true false false = false := rfl

end QuebecLaw.Obligations
