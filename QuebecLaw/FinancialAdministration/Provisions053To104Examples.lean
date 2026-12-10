import QuebecLaw.FinancialAdministration.Provisions053To104

namespace QuebecLaw.FinancialAdministration.Provisions053To104

example : budgetAdopterQualified False False True := by simp [budgetAdopterQualified]
example : ¬ budgetAdopterQualified True False True := by simp [budgetAdopterQualified]
example : ¬ publicAdministrationSectionExcludedForFund True True True 57 := by
  simp [publicAdministrationSectionExcludedForFund]
example : publicAdministrationSectionExcludedForFund True True True 56 := by
  simp [publicAdministrationSectionExcludedForFund]
example : excessForNextFiscalYear 120 100 = 20 := by rfl
example : excessForNextFiscalYear 100 120 = 0 := by rfl
example : advanceBetweenFundsAllowed false False False True True := by
  simp [advanceBetweenFundsAllowed]
example : ¬ advanceBetweenFundsAllowed true False True True True := by
  simp [advanceBetweenFundsAllowed]
example : ¬ borrowingWithinPlan True True 110 100 := by simp [borrowingWithinPlan]
example : ¬ reissueAvailable True True True := by simp [reissueAvailable]
example : ¬ bodyBorrowingAuthorizations False True False False False := by
  simp [bodyBorrowingAuthorizations]

end QuebecLaw.FinancialAdministration.Provisions053To104
