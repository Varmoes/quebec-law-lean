import QuebecLaw.MiningTax.Provisions226To269

namespace QuebecLaw.MiningTax.Provisions226To269

example : regulationCommencementMatches ⟨True⟩ 20251001 20251101 (some 20251101) := by
  simp [regulationCommencementMatches, Nat.max_def]

example : ¬ regulationMayApplyFromFiscalYearStart ⟨True⟩ False True 2025 2025 := by
  simp [regulationMayApplyFromFiscalYearStart]

example : ¬ financeMinisterExercisesRevenueMinisterFunctions ⟨False⟩ True := by
  simp [financeMinisterExercisesRevenueMinisterFunctions]

end QuebecLaw.MiningTax.Provisions226To269
