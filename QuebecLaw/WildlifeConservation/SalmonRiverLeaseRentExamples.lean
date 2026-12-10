import QuebecLaw.WildlifeConservation.SalmonRiverLeaseRent

namespace QuebecLaw.WildlifeConservation.SalmonRiverLeaseRent

example : annualRent2026 (16 / 10) 1 .resident 1 0 = 8438 / 100 := by decide
example : annualRent2026 (16 / 10) 1 .nonresident 1 0 = 35086 / 100 := by decide
example : annualRent2025 (16 / 10) 1 .resident 1 0 = 8281 / 100 := by decide

example : ¬ originalCommencementApplies 30 20250401 := by
  simp [originalCommencementApplies]

example : originalCommencementApplies 30 20270401 := by
  simp [originalCommencementApplies]

example : originalCommencementApplies 4 20250401 := by
  simp [originalCommencementApplies]

example : ¬ accessibilityWithinScale 7 := by
  unfold accessibilityWithinScale
  decide

end QuebecLaw.WildlifeConservation.SalmonRiverLeaseRent
