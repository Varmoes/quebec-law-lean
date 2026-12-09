import QuebecLaw.Obligations.MarineInsuranceVoyage

namespace QuebecLaw.Obligations

example : Article2557NeutralityFacts.neutralCharacterWarrantyBreached
    ⟨true, false, false, false, false, false, false⟩ = true := rfl
example : Article2557NeutralityFacts.neutralCharacterWarrantyBreached
    ⟨true, false, true, true, false, false, false⟩ = true := rfl
example : Article2557NeutralityFacts.shipPapersWarrantyBreached
    ⟨true, false, true, false, true, false, false⟩ = false := rfl
example : Article2557NeutralityFacts.insurerMaySeekAnnulmentForPapersBreach
    ⟨true, true, true, false, false, true, false⟩ true = true := rfl
example : Article2557NeutralityFacts.insurerMaySeekAnnulmentForPapersBreach
    ⟨true, true, true, false, false, true, false⟩ false = false := rfl

example : article2558ImpliedNationalityWarranty = false := rfl
example : article2559DayWarrantySatisfied true = true := rfl
example : article2559DayWarrantySatisfied false = false := rfl

example : Article2560VoyageSeaworthinessFacts.satisfiesWarranties ⟨true, false, false, true⟩ =
    true := rfl
example : Article2560VoyageSeaworthinessFacts.satisfiesWarranties ⟨true, true, false, true⟩ =
    false := rfl
example : Article2560VoyageSeaworthinessFacts.satisfiesWarranties ⟨true, false, false, false⟩ =
    false := rfl
example : article2561TimeContractImpliedSeaworthinessWarranty = false := rfl
example : article2561TimeContractExcludesLoss true true true = true := rfl
example : article2561TimeContractExcludesLoss true false true = false := rfl
example : article2561TimeContractExcludesLoss true true false = false := rfl
example : article2562DeemedSeaworthy true = true := rfl

example : article2563ImpliedMovablePropertySeaworthinessWarranty = false := rfl
example : article2563ShipWarrantySatisfied true true = true := rfl
example : article2563ShipWarrantySatisfied true false = false := rfl
example : article2564ImpliedLawfulnessWarrantySatisfied true true = false := rfl
example : article2564ImpliedLawfulnessWarrantySatisfied true false = true := rfl
example : article2564ImpliedLawfulnessWarrantySatisfied false false = false := rfl
example : article2565MaySeekAnnulmentForDelayedStart true true false = true := rfl
example : article2565MaySeekAnnulmentForDelayedStart true true true = false := rfl
example : article2565MaySeekAnnulmentForDelayedStart false true false = false := rfl

example : article2566RiskExcludedAtDeparture true false = true := rfl
example : article2566RiskExcludedAtDeparture false true = true := rfl
example : article2566RiskExcludedAtDeparture false false = false := rfl
example : article2567ChangeOfVoyageDischargeTime (some 5) true true true = some 5 := rfl
example : article2567ChangeOfVoyageDischargeTime (some 5) false true true = none := rfl
example : article2567ChangeOfVoyageDischargeTime (some 5) true false true = none := rfl
example : article2568DeviationDischargeTime (.specifiedInContract true) (some 6) false =
    some 6 := rfl
example : article2568DeviationDischargeTime (.customaryWhenNoCourseSpecified true)
    (some 6) true = none := rfl
example : article2568DeviationDischargeTime (.specifiedInContract false) (some 6) false =
    none := rfl

example : article2569NamedStopsDeviation true false false = true := rfl
example : article2569NamedStopsDeviation true true false = false := rfl
example : article2570UnnamedStopsDeviation true false false = true := rfl
example : article2570UnnamedStopsDeviation true false true = false := rfl
example : article2571DelayDischargeTime true (some 7) false = some 7 := rfl
example : article2571DelayDischargeTime true (some 7) true = none := rfl
example : article2571DelayDischargeTime false (some 7) false = none := rfl

example : Article2572DeviationOrDelayGround.savingHumanLife.excusesDeviationOrDelay = true := rfl
example : Article2572DeviationOrDelayGround.excusesDeviationOrDelay (.causedByBarratry true) =
    true := rfl
example : Article2572DeviationOrDelayGround.excusesDeviationOrDelay (.causedByBarratry false) =
    false := rfl
example : Article2572DeviationOrDelayGround.other.excusesDeviationOrDelay = false := rfl

example : article2573CompliesWithResumptionDuty false false false = true := rfl
example : article2573CompliesWithResumptionDuty true true true = true := rfl
example : article2573CompliesWithResumptionDuty true true false = false := rfl
example : article2574InsurerLiabilityContinues true true = true := rfl
example : article2574InsurerLiabilityContinues true false = false := rfl

end QuebecLaw.Obligations
