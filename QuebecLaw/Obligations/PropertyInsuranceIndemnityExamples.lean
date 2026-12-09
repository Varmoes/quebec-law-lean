import QuebecLaw.Obligations.PropertyInsuranceIndemnity

namespace QuebecLaw.Obligations

example : article2490ValuationMethod false = .ordinaryValuation := rfl
example : article2490ValuationMethod true = .policyValuationFormula := rfl
example : Article2491PolicyValuation.unvalued.valueEvidence = .coverageAmountDoesNotProveValue :=
  rfl
example : Article2491PolicyValuation.valueEvidence (.valued 4000) =
    .agreedValueConclusiveBetweenInsurerAndInsured 4000 := rfl

example : article2492OverinsuranceEffect true 8000 7000 = some ⟨7000, false, true⟩ := by decide
example : article2492OverinsuranceEffect false 8000 7000 = none := by decide
example : article2492OverinsuranceEffect true 7000 7000 = none := by decide

example : article2493UnderinsuranceAlonePermitsRefusal = false := rfl
example : article2493Indemnity 3000 5000 .total = some ⟨3000, 1⟩ := by decide
example : article2493Indemnity 3000 5000 (.partialLoss 1000) = some ⟨3000000, 5000⟩ := by decide
example : article2493Indemnity 5000 5000 .total = none := by decide

example : article2494MaySalvageAndRecoverProperty (some .repair) true = true := rfl
example : article2494MaySalvageAndRecoverProperty (some .replace) false = false := rfl
example : article2494MaySalvageAndRecoverProperty none true = false := rfl

example : article2495MayAbandonDamagedProperty false = false := rfl
example : article2495MayAbandonDamagedProperty true = true := rfl
example : Article2495CooperationFacts.complies ⟨true, true, true⟩ = true := rfl
example : Article2495CooperationFacts.complies ⟨true, true, false⟩ = false := rfl

example : Article2496ChoiceFacts.insuredMayChooseInsurers ⟨true, true, true, 2000, 1500⟩ =
    true := by decide
example : Article2496ChoiceFacts.insuredMayChooseInsurers ⟨true, true, true, 1500, 1500⟩ =
    false := by decide
example : Article2496ChoiceFacts.insuredMayChooseInsurers ⟨true, false, true, 2000, 1500⟩ =
    false := by decide
example : article2496WithinChosenInsurersLiability 500 500 = true := by decide
example : article2496WithinChosenInsurersLiability 501 500 = false := by decide
example : article2496SuspensionClauseInopposable true = true := rfl
example : article2496SpecificCoverageIsPrimary true = true := rfl
example : article2496ProportionalContribution true 1000 3000 10000 =
    some ⟨3000000, 10000⟩ := by decide
example : article2496ProportionalContribution false 1000 3000 10000 = none := by decide

example : Article2497CreditorFacts.eligibleForIndemnityAtRank ⟨true, true, true⟩ = true := rfl
example : Article2497CreditorFacts.eligibleForIndemnityAtRank ⟨true, true, false⟩ = false := rfl
example : article2497AllocableAtAssessedRank 1000 800 400 = 600 := by decide
example : article2497AllocableAtAssessedRank 1000 200 400 = 200 := by decide
example : article2497PriorPaymentDischargesInsurer true true = true := rfl
example : article2497PriorPaymentDischargesInsurer true false = false := rfl
example : article2497PriorPaymentDischargesInsurer false true = false := rfl

end QuebecLaw.Obligations
