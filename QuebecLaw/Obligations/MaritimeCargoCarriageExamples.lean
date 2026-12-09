import QuebecLaw.Obligations.MaritimeCargoCarriage

namespace QuebecLaw.Obligations

example : Article2060CarriageStage.receiptThroughDelivery.withinCarriage = true := rfl
example : Article2060CarriageStage.beforeReceiptIntoCharge.withinCarriage = false := rfl
example : Article2060CarriageStage.afterDelivery.withinCarriage = false := rfl

example : article2061ShipperOwesFreight = true := rfl
example : article2061ReceiverAlsoOwesFreight true true = true := rfl
example : article2061ReceiverAlsoOwesFreight false true = false := rfl
example : article2061ReceiverAlsoOwesFreight true false = false := rfl

example : (Article2062CargoPresentation.mk true true).indemnity 30 10 = 0 := rfl
example : (Article2062CargoPresentation.mk false true).indemnity 30 10 = 10 := rfl
example : (Article2062CargoPresentation.mk true false).indemnity 5 10 = 5 := rfl

example : (Article2063DueDiligence.mk true true true).complies = true := rfl
example : (Article2063DueDiligence.mk true false true).complies = false := rfl
example : (Article2064CargoHandling.mk true true true true true true).complies = true := rfl
example : (Article2064CargoHandling.mk true true true true false true).complies = false := rfl

example : article2064Consent false true true false = .presumedFromSuitableContainerShip := rfl
example : article2064Consent false true true true = .notEstablished := rfl
example : article2064Consent false true false false = .notEstablished := rfl
example : article2064DeckStowageIsFault true false false .notEstablished = true := rfl
example : article2064DeckStowageIsFault true true false .notEstablished = false := rfl
example : article2064DeckStowageIsFault true false true .notEstablished = false := rfl
example : article2064DeckStowageIsFault true false false .established = false := rfl
example : article2064DeckStowageIsFault true false false .presumedFromSuitableContainerShip =
    false := rfl

example : article2065CarrierMustIssueBill true = true := rfl
example : (Article2065BillOfLadingFacts.mk true true true true true).complies = true := rfl
example : (Article2065BillOfLadingFacts.mk true true true false true).complies = false := rfl
example : article2065MayRefuseParticular true false = true := rfl
example : article2065MayRefuseParticular false true = true := rfl
example : article2065MayRefuseParticular false false = false := rfl

example : article2066ClaimAgainstShipper true true true = true := rfl
example : article2066ClaimAgainstShipper false true true = false := rfl
example : article2066ClaimAgainstShipper true true false = false := rfl
example : article2067CarrierNotLiableForLoss true false = true := rfl
example : article2067CarrierNotLiableForLoss false true = true := rfl
example : article2067CarrierNotLiableForLoss false false = false := rfl

example : article2068NoticePreventsPresumption true false .byRemoval = true := rfl
example : article2068NoticePreventsPresumption true false (.afterRemoval 1) = false := rfl
example : article2068NoticePreventsPresumption true true (.afterRemoval 3) = true := rfl
example : article2068NoticePreventsPresumption true true (.afterRemoval 4) = false := rfl
example : article2068NoticePreventsPresumption false true .byRemoval = false := rfl
example : article2068DeliveryPresumption true false true =
    some .conditionIndicatedInBillOfLading := rfl
example : article2068DeliveryPresumption true false false = some .conditionAtShipment := rfl
example : article2068DeliveryPresumption true true true = none := rfl
example : article2068DeliveryPresumption false false true = none := rfl
example : article2068MayRequireConditionStatement true = true := rfl

example : article2069MutualInspectionDuty true false = true := rfl
example : article2069MutualInspectionDuty false true = true := rfl
example : article2069MutualInspectionDuty false false = false := rfl

end QuebecLaw.Obligations
