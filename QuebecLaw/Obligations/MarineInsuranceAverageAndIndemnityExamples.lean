import QuebecLaw.Obligations.MarineInsuranceAverageAndIndemnity

namespace QuebecLaw.Obligations

example : article2596ParticularAverageLoss true true true = false := rfl
example : article2597ParticularCharges true true false false = true := rfl
example : article2598SalvageRecovery true (.salvorIndependentOfContract true) =
    some .insuredPerilLoss := rfl
example : article2598SalvageRecovery true (.byInsuredOrMandataryOrHiredPersonSolelyToAvertPeril true false) =
    some .particularCharges := rfl
example : article2598SalvageRecovery false (.salvorIndependentOfContract true) = none := rfl
example : MarineGeneralAverageActFacts.article2599IsGeneralAverageAct
    ⟨true, true, false, true, true⟩ = false := rfl
example : article2600RateableContributionAvailable true false = false := rfl
example : article2601InsurerRecoveryBasis (.sacrifice 80) = 80 := rfl
example : article2602NoDutyOnAvoidanceGround false = true := rfl
example : article2603TreatAsSeparatelyOwned 2 = true := rfl
example : article2605SubscriberLiability (.valued 100) 60 40 = some ⟨2400, 100⟩ := rfl
example : article2605SubscriberLiability (.valued 0) 60 40 = none := rfl
example : article2606TotalLossIndemnity (.unvalued 75) = 75 := rfl
example : article2607LostFreightIndemnity (.unvalued 75) 10 40 = some ⟨750, 40⟩ := rfl
example : article2608ShipDamageIndemnity (.repaired ⟨100, 10, 80⟩) = some 80 := rfl
example : article2608ShipDamageIndemnity (.partiallyRepaired ⟨55, 5, 80⟩ 30 60) =
    some 60 := rfl
example : article2608ShipDamageIndemnity (.unrepaired true ⟨40, 10, 50⟩ 20) = none := rfl
example : article2609PartOfGoodsTotallyLost (.valued 70) 20 60 = some ⟨1400, 60⟩ := rfl
example : article2609PartOfGoodsTotallyLost (.unvalued 60) 20 60 = some ⟨20, 1⟩ := rfl
example : MarineGrossDestinationValue.article2610GrossValue (.destinationPrice 10 5 2 1) =
    18 := rfl
example : article2610GoodsDeliveredDamaged (.valued 100) 50 30 = some ⟨2000, 50⟩ := rfl

end QuebecLaw.Obligations
