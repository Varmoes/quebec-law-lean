import QuebecLaw.EnvironmentQuality.HistoricalMunicipalRecyclingCompensation

open QuebecLaw.EnvironmentQuality.HistoricalMunicipalRecyclingCompensation

example : ¬ historicalRule False (laterCompensationPeriod 2025) := fun h => h.1

example : ¬ retailPackagingContributor false false 928 .retailPackagingAdder := by
  simp [retailPackagingContributor]

example : groupClassification 3000 true .nearbyMedium := rfl

example : groupClassification 25001 false .distantLarge := rfl

example : baseEligibleCostExact 10000 9355 1 := ⟨by decide, by decide⟩

example : laterPaymentsCompliant 2025 100 30 60 100 :=
  Or.inr ⟨by decide, by decide, by decide, by decide⟩

example : laterFinalPaymentMonth 2024 = some 13 := rfl

example : laterFinalPaymentMonth 2025 = some 18 := rfl

example : laterCompensationExact 1000 3 200 4200 6 :=
  ⟨by decide, by decide⟩

example : societeIndemnityExact 200000000 3000000 1 :=
  ⟨by decide, by decide⟩
