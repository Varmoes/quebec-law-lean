import QuebecLaw.Obligations.CarriageAndPassengers

namespace QuebecLaw.Obligations

example : (Article2030ContractFacts.mk true true true).meetsCarriageDefinition = true := rfl
example : (Article2030ContractFacts.mk true false true).meetsCarriageDefinition = false := rfl

example : article2031Sequence true .sameMode = some .successive := rfl
example : article2031Sequence true .differentModes = some .combined := rfl
example : article2031Sequence false .differentModes = none := rfl

example : article2032Scope true false = .gratuitousCarriageOutsideChapterPrudenceAndDiligenceOnly :=
  rfl
example : article2032Scope true true = .noExclusionUnderArticle2032 := rfl
example : article2032Scope false false = .noExclusionUnderArticle2032 := rfl

example : article2033PublicCarrierMustCarry true false = true := rfl
example : article2033PublicCarrierMustCarry true true = false := rfl
example : article2033MustFollowInstruction true = true := rfl

example : article2034LiabilityRestrictionComplies true false = false := rfl
example : article2034MustMakeReparationForDelay true false = true := rfl
example : article2034MustMakeReparationForDelay true true = false := rfl

example : article2035Effect true true = ⟨true, true⟩ := rfl
example : article2035Effect true false = ⟨true, false⟩ := rfl

example : Article2036PassengerOperation.embarking.withinCarriageOfPersons = true := rfl
example : Article2036PassengerOperation.disembarking.withinCarriageOfPersons = true := rfl
example : Article2036PassengerOperation.other.withinCarriageOfPersons = false := rfl

example : article2037SafeArrivalDutySatisfied true false = false := rfl
example : article2037CarrierMustMakeReparation (some .bodily) .provenSuperiorForce =
    false := rfl
example : article2037CarrierMustMakeReparation (some .bodily) .provenPassengerHealth =
    false := rfl
example : article2037CarrierMustMakeReparation (some .bodily) .provenPassengerFault =
    false := rfl
example : article2037CarrierMustMakeReparation (some .bodily) .carrierHealth = true := rfl
example : article2037CarrierMustMakeReparation (some .bodily) .subordinateHealth = true := rfl
example : article2037CarrierMustMakeReparation (some .material) .conditionOrWorkingOfVehicle =
    true := rfl
example : article2037CarrierMustMakeReparation none .noProvedDefense = false := rfl

example : Article2038PropertyFacts.carrierLiableForLoss ⟨true, false, false, false⟩
    (.entrustedToCarrier false) = true := rfl
example : Article2038PropertyFacts.carrierLiableForLoss ⟨true, false, false, false⟩
    (.entrustedToCarrier true) = false := rfl
example : Article2038PropertyFacts.carrierLiableForLoss ⟨true, true, true, false⟩
    (.entrustedToCarrier false) = false := rfl
example : Article2038PropertyFacts.carrierLiableForLoss ⟨true, true, true, true⟩
    (.entrustedToCarrier false) = true := rfl
example : Article2038PropertyFacts.carrierLiableForLoss ⟨true, false, false, false⟩
    (.remainedInPassengerCare true) = true := rfl
example : Article2038PropertyFacts.carrierLiableForLoss ⟨true, false, false, false⟩
    (.remainedInPassengerCare false) = false := rfl

example : article2039ResponsibleCarrier (some .successive) true (some 3) (none : Option Nat) =
    some 3 := rfl
example : article2039ResponsibleCarrier (some .combined) true (some 3) (some 1) = some 1 := rfl
example : article2039ResponsibleCarrier none true (some 3) (some 1) = (none : Option Nat) := rfl

end QuebecLaw.Obligations
