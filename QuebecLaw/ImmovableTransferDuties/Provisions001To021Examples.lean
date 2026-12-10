import QuebecLaw.ImmovableTransferDuties.Provisions001To021

namespace QuebecLaw.ImmovableTransferDuties.Provisions001To021

example : ordinaryTaxBase 100 110 125 125 := by unfold ordinaryTaxBase; decide

example : scaledOrdinaryDuty 63000 fiscal2026Thresholds.1 fiscal2026Thresholds.2 =
    3155000 := by decide

example : indexedThreshold 1000 100 105 1100 := by unfold indexedThreshold; decide

example : indexedThreshold 1000 100 104 1000 := by unfold indexedThreshold; decide

example : indexedThreshold 1000 100 99 1000 := by unfold indexedThreshold; decide

example : ¬ enhancedRateGate True False 500001 301 := by simp [enhancedRateGate]

example : enhancedRateGate True True 500001 301 := by simp [enhancedRateGate]

example : ¬ relatedStatusLost True 9000 := by simp [relatedStatusLost]

example : relatedStatusLost True 8999 := by simp [relatedStatusLost]

example : ¬ clawbackDisclosureGate True True 91 := by simp [clawbackDisclosureGate]

end QuebecLaw.ImmovableTransferDuties.Provisions001To021
