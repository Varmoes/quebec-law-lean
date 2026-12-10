import QuebecLaw.QuebecPensionPlan.Contributions001To012

namespace QuebecLaw.QuebecPensionPlan.Contributions001To012

private def verified : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨False, True⟩

example : nonContinuousEmployment verified 6 True False False := by
  simp [nonContinuousEmployment, Applicability.verified, verified]
example : ¬ nonContinuousEmployment verified 7 True False False := by
  simp [nonContinuousEmployment, Applicability.verified, verified]
example : continuousExemption verified 350000 (some 26) 0 350000 26 := by
  simp [continuousExemption, Applicability.verified, verified]
example : truncatedExemption verified 350000 26 13461 := by
  simp [truncatedExemption, Applicability.verified, verified]
example : combinedRate 2012 = some 5025 := by decide
example : combinedRate 2023 = some 6400 := by decide
example : roundCombinedDeduction verified 49 100 0 := by
  simp [roundCombinedDeduction, roundedHalfUp, Applicability.verified, verified]
example : roundSecondAdditionalDeduction verified 50 100 1 := by
  simp [roundSecondAdditionalDeduction, roundedHalfUp, Applicability.verified, verified]
example : ¬ combinedMinimum verified 101 100 0 := by
  simp [combinedMinimum, Applicability.verified, verified]
example : secondAdditionalDeduction verified 2024 300 900 1000 8 1 := by
  simp [secondAdditionalDeduction, Applicability.verified, verified, Nat.max_def]
example : secondAdditionalCeiling verified 2024 1000 39 1 := by
  simp [secondAdditionalCeiling, Applicability.verified, verified]
example : ¬ secondAdditionalCeiling verified 2024 1000 39 2 := by
  simp [secondAdditionalCeiling, Applicability.verified, verified]
example : ¬ secondAdditionalCeiling unverified 2024 1000 39 1 := by
  simp [secondAdditionalCeiling, Applicability.verified, unverified]

end QuebecLaw.QuebecPensionPlan.Contributions001To012
