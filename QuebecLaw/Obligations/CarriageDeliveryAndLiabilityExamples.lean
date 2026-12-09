import QuebecLaw.Obligations.CarriageDeliveryAndLiability

namespace QuebecLaw.Obligations

example : CarriageDeliveryStatus.delivered.article2050PrescriptionAnchor = .actualDeliveryDate :=
  rfl
example : CarriageDeliveryStatus.notDelivered.article2050PrescriptionAnchor =
    .expectedDeliveryDate := rfl
example : CarriageDeliveryStatus.delivered.article2050ClaimNoticeWindow =
    .sixtyDaysAfterDelivery := rfl
example : CarriageDeliveryStatus.notDelivered.article2050ClaimNoticeWindow =
    .nineMonthsAfterShipment := rfl
example : article2050ClaimNoticeRequirementMet true false = true := rfl
example : article2050ClaimNoticeRequirementMet false true = true := rfl
example : article2050ClaimNoticeRequirementMet false false = false := rfl

example : SuccessiveOrCombinedCarrierRole.contractingCarrier.mayBeSuedUnderArticle2051 =
    true := rfl
example : SuccessiveOrCombinedCarrierRole.lastCarrier.mayBeSuedUnderArticle2051 = true := rfl
example : SuccessiveOrCombinedCarrierRole.otherCarrier.mayBeSuedUnderArticle2051 = false := rfl

example : article2052CarrierLossValueCap (some 500) 700 = 500 := rfl
example : article2052CarrierLossValueCap none 700 = 700 := rfl

example : Article2053SpecialPropertyKind.money.carrierRequiredToCarry = false := rfl
example : article2053LiabilityNotExcludedByDeclarationRule true true false = true := rfl
example : article2053LiabilityNotExcludedByDeclarationRule true false false = false := rfl
example : article2053LiabilityNotExcludedByDeclarationRule true true true = false := rfl

example : article2054ShipperBearsStorageAndRisks true false = true := rfl
example : article2054ShipperBearsStorageAndRisks true true = false := rfl
example : article2054ShipperMustIndemnifyCarrier true false true = true := rfl
example : article2054ShipperMustIndemnifyCarrier true false false = false := rfl

example : article2055ShipperMustRepairCarrierInjury (some .inherentPropertyDefect) = true := rfl
example : article2055ShipperMustRepairCarrierInjury none = false := rfl
example : article2055CarrierRemainsLiableToThirdPerson (some .inaccurateDeclaration) = true := rfl

example : article2056ChargesPayableBeforeDelivery true = false := rfl
example : article2056ChargesPayableBeforeDelivery false = true := rfl
example : article2056MayClaimPriceForActualCarriage true false = true := rfl
example : article2056MayClaimPriceForActualCarriage false true = true := rfl

example : article2057DeliveryPaymentRequirementMet true false = false := rfl
example : article2057DeliveryPaymentRequirementMet true true = true := rfl
example : article2057ShipperPaysCharges false = true := rfl
example : article2057ShipperPaysCharges true = false := rfl

example : article2058CarrierMayRetainProperty false false true = true := rfl
example : article2058CarrierMayRetainProperty false false false = false := rfl
example : article2058LosesClaimAgainstShipper true false = true := rfl
example : article2058LosesClaimAgainstShipper true true = false := rfl
example : article2058LosesClaimAgainstShipper false false = false := rfl

example : article2059SpecialWaterCarriageRulesApply true true true false = true := rfl
example : article2059SpecialWaterCarriageRulesApply true true false false = false := rfl
example : article2059SpecialWaterCarriageRulesApply true true true true = false := rfl

end QuebecLaw.Obligations
