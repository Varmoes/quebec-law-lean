import QuebecLaw.Obligations.MaritimeCarriageLiability

namespace QuebecLaw.Obligations

example : article2070ClauseIsNull .deckContainerOnFittedShip false true = true := rfl
example : article2070ClauseIsNull .deckCargo true false = false := rfl
example : article2071Liability true true true = false := rfl
example : article2071Liability true false true = true := rfl
example : article2072CarrierDefence (.fire false) = true := rfl
example : article2072CarrierDefence (.fire true) = false := rfl
example : article2073FaultBarsShipperExemption true false = false := rfl
example : article2074CarrierLimit ⟨100, 80, false, true, false⟩ = some 100 := rfl
example : article2074CarrierLimit ⟨100, 120, false, false, false⟩ = some 120 := rfl
example : article2074CarrierLimit ⟨100, 80, false, true, true⟩ = none := rfl
example : article2074DeclarationBinds ⟨100, 80, false, true, true⟩ true = false := rfl
example : article2075FreightExcluded false true = true := rfl
example : article2076DisposalAndShipperLiability true false = false := rfl
example : article2077KnownDangerousCargo true true true =
    .disposalPermittedWithoutLiabilitySubjectToGeneralAverage := rfl
example : article2078ResolvedWithoutDamages false true = false := rfl
example : article2079Prescription true = (.scheduledDelivery, 1) := rfl
example : article2079Prescription false = (.actualDelivery, 1) := rfl

end QuebecLaw.Obligations
