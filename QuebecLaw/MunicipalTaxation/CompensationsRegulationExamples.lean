import QuebecLaw.MunicipalTaxation.CompensationsRegulation

namespace QuebecLaw.MunicipalTaxation.CompensationsRegulation

example : ¬ section255Exclusion False True False := fun h => h.1
example : ¬ section255Exclusion True True True := fun h => h.2.2 trivial
example : aggregateRateRoundedToSixDecimals True 1 3 333333 := ⟨trivial, by decide, rfl⟩
example : aggregateRateRoundedToSixDecimals True 1 2000000 1 := ⟨trivial, by decide, rfl⟩
example : ¬ aggregateRateRoundedToSixDecimals True 1 0 0 := fun h => (by decide : ¬ 0 < 0) h.2.1
example : laterDemandPaymentDeadlineDays True 2999 90 := ⟨trivial, rfl⟩
example : laterDemandPaymentDeadlineDays True 3000 100 := ⟨trivial, rfl⟩
example : ¬ additionalCompensationPaidTimely True 151 := fun h => (by decide : ¬ 151 ≤ 150) h.2
example : ¬ interestMeetsMinimum True 4 := fun h => (by decide : ¬ 5 ≤ 4) h.2
example : wholeDollarRounding True 149 1 := ⟨trivial, rfl⟩
example : wholeDollarRounding True 150 2 := ⟨trivial, rfl⟩
example : stateImmovableCompensationUsesRate True 1000000 10000 13500000000 := ⟨trivial, rfl⟩
example : historicalSection255Multiplier True 2024 4 82 :=
  ⟨trivial, by decide, by decide, .inr ⟨rfl, rfl⟩⟩
example : ¬ historicalSection255Multiplier True 2025 4 82 :=
  fun h => (by decide : ¬ 2025 ≤ 2024) h.2.2.1

end QuebecLaw.MunicipalTaxation.CompensationsRegulation
