import QuebecLaw.FinancialAdministration.Provisions105To156

namespace QuebecLaw.FinancialAdministration.Provisions105To156

example : ¬ exchangeNeedsIndividualMinisterAuthorization True False :=
  fun facts => facts.1 True.intro

example : ¬ bodyFinancialTransactionDelegationPermitted 1 True True True :=
  fun facts => (by decide : ¬ (2 ≤ 1)) facts.1

example : bodyShortTermOrCreditLineLoanDelegationPermitted False True True :=
  ⟨Or.inr True.intro, True.intro⟩

example : ¬ recentFeeExcludedFromIndexation True True False False := by
  rintro (h | ⟨_, h | h⟩)
  · exact h
  · exact h True.intro
  · exact h

example : governmentFiscalYearDates 2025 2026 4 1 3 31 :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

example : publicAccountsOrdinaryTablingTimely 2026 20261231 True :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ publicAccountsResumptionTablingTimely 16 True :=
  fun facts => (by decide : ¬ (16 ≤ 15)) facts.2

end QuebecLaw.FinancialAdministration.Provisions105To156
