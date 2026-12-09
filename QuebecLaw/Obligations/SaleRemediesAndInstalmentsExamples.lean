import QuebecLaw.Obligations.SaleRemediesAndInstalments

namespace QuebecLaw.Obligations

example : article1737Consequences (.sellerCannotDeliverSpecifiedQuantity false) =
    [.buyerMayObtainPriceReduction] := rfl
example : article1737Consequences (.sellerCannotDeliverSpecifiedQuantity true) =
    [.buyerMayObtainPriceReduction, .buyerMayObtainResolution] := rfl
example : article1737Consequences .excessDelivered = [.buyerMustPayForOrReturnExcess] := rfl

example : (Article1738OwnershipClaimNotice.mk true true true).complies = true := rfl
example : (Article1738OwnershipClaimNotice.mk true false true).complies = false := rfl
example : sellerMayRelyOnLateWarrantyNotice true true = false := rfl
example : sellerMayRelyOnLateWarrantyNotice false true = true := rfl
example : article1739DefectNoticeAnchor false = .discoveryOfDefect := rfl
example : article1739DefectNoticeAnchor true = .whenBuyerCouldSuspectSeriousnessAndExtent := rfl
example : article1739DefectNoticeComplies true true = true := rfl
example : article1739DefectNoticeComplies false true = false := rfl

example : (Article1740MovableSaleFacts.mk true true true false).sellerMayConsiderResolved =
    true := rfl
example : (Article1740MovableSaleFacts.mk true true false true).sellerMayConsiderResolved =
    true := rfl
example : (Article1740MovableSaleFacts.mk true false true true).sellerMayConsiderResolved =
    false := rfl
example : article1740SellerMayStopDelivery true true = true := rfl
example : article1740SellerMayStopDelivery false true = false := rfl

example : Article1741RevendicationFacts.sellerMayResolveAndRevendicate
    ⟨true, 30, true, true, false, false⟩ = true := rfl
example : Article1741RevendicationFacts.sellerMayResolveAndRevendicate
    ⟨true, 31, true, true, false, false⟩ = false := rfl
example : Article1741RevendicationFacts.sellerMayResolveAndRevendicate
    ⟨true, 30, true, true, true, false⟩ = false := rfl
example : Article1741RevendicationFacts.sellerMayResolveAndRevendicate
    ⟨true, 30, true, true, false, true⟩ = false := rfl

example : article1742SellerMayApplyForResolution true true true = true := rfl
example : article1742SellerMayApplyForResolution true false true = false := rfl
example : article1742SellerMayApplyForResolution true true false = false := rfl

private def complyingDemand : Article1743ResolutoryDemandFacts := ⟨true, true, true, true⟩

example : article1743MayRetakeUnderResolutoryClause complyingDemand true false true = true := rfl
example : article1743MayRetakeUnderResolutoryClause complyingDemand false false true = false := rfl
example : article1743MayRetakeUnderResolutoryClause complyingDemand true true true = false := rfl
example : article1743MayRetakeUnderResolutoryClause
    { complyingDemand with demandRegisteredInLandRegister := false } true false true = false := rfl
example : article1743RetakenPropertyFreeOfCharge true false = false := rfl
example : article1743RetakenPropertyFreeOfCharge true true = true := rfl

example : article1744PresumesSuspensiveCondition true = true := rfl
example : article1744DefaultTrialConditionFulfilled false true false = true := rfl
example : article1744DefaultTrialConditionFulfilled true true false = false := rfl
example : article1744DefaultTrialConditionFulfilled false false false = false := rfl
example : article1744DefaultTrialConditionFulfilled false true true = false := rfl

example : article1745IsInstalmentSale true true = true := rfl
example : article1745IsInstalmentSale false true = false := rfl
example : article1745ReservationEffect true .unpublished = .notOpposableToThirdPersons := rfl
example : article1745ReservationEffect true (.published true) = .opposableFromSaleDate := rfl
example : article1745ReservationEffect true (.published false) =
    .publishedWithoutSaleDateRetroactivity := rfl
example : article1745ReservationEffect false .unpublished = .outsideSpecialPublicationRule := rfl
example : article1745UnpublishedTransferBar true false = true := rfl
example : article1745UnpublishedTransferBar true true = false := rfl

example : article1746DefaultRiskPassesToBuyer false false = true := rfl
example : article1746DefaultRiskPassesToBuyer true false = false := rfl
example : article1746DefaultRiskPassesToBuyer false true = false := rfl

example : article1747BalanceBecomesDue true false false = true := rfl
example : article1747BalanceBecomesDue false true false = true := rfl
example : article1747BalanceBecomesDue false true true = false := rfl

example : article1748AvailableOptions false true = [] := rfl
example : article1748AvailableOptions true false = [.demandOverdueInstalments, .takeBackProperty] :=
  rfl
example : article1748AvailableOptions true true =
    [.demandOverdueInstalments, .takeBackProperty, .demandEntireBalance] := rfl

end QuebecLaw.Obligations
