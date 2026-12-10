import QuebecLaw.PublicEducation.Provisions501To550

namespace QuebecLaw.PublicEducation.Provisions501To550

example : centreBudgetSubmissionComplies ⟨True⟩ True True True := by
  simp [centreBudgetSubmissionComplies]

example : ¬ foreignMarketOrCurrencyBorrowingAuthorized ⟨True⟩ True False True := by
  simp [foreignMarketOrCurrencyBorrowingAuthorized]

example : schoolTaxAssessmentBaseComplies ⟨True⟩ True 30000 5000 := by
  simp [schoolTaxAssessmentBaseComplies]

example : schoolTaxRateCapComplies ⟨True⟩ 40000 35000 := by
  simp [schoolTaxRateCapComplies, Nat.min_def]

example : ¬ frenchUseDutyForPersonnelApplies ⟨True⟩ True True True False True := by
  simp [frenchUseDutyForPersonnelApplies]

end QuebecLaw.PublicEducation.Provisions501To550
