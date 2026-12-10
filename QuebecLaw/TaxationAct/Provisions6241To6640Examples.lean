import QuebecLaw.TaxationAct.Provisions6241To6640

namespace QuebecLaw.TaxationAct.Provisions6241To6640

example : regionalTaxAssistanceLimit ⟨True⟩ 5000 100000 10 20 7500 :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ regionalTaxAssistanceLimit ⟨True⟩ 5000 100000 0 0 5000 := by
  intro h
  exact (by decide : ¬ (0 : Std.Internal.Rat) < 0) h.2.1

example : buildingCreditStandaloneBalance ⟨True⟩ True 100000 50000 :=
  ⟨True.intro, True.intro, by decide⟩

example : technologyCorporateRepayment ⟨True⟩ True 20221231 :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ technologyCorporateRepayment ⟨True⟩ True 20230101 := by
  intro h
  exact (by decide : ¬ 20230101 < 20230101) h.2.2

example : modernInvestmentLowVitalityRates ⟨True⟩ True false true (25/100) :=
  ⟨True.intro, True.intro, by decide⟩

end QuebecLaw.TaxationAct.Provisions6241To6640
