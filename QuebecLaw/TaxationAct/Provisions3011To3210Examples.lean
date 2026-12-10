import QuebecLaw.TaxationAct.Provisions3011To3210

namespace QuebecLaw.TaxationAct.Provisions3011To3210

example : partnershipPatronageDividendAllocation ⟨True⟩ True True 20251231 (1/4) 100 25 :=
  ⟨True.intro, True.intro, True.intro, by decide, by decide⟩

example : ¬ partnershipPatronageDividendAllocation ⟨True⟩ True True 20260101 (1/4) 100 25 := by
  intro h
  exact (by decide : ¬ 20260101 < 20260101) h.2.2.2.1

example : forestProducerDeductionLimit ⟨True⟩ True True True 20251231 200000 170000 :=
  ⟨True.intro, True.intro, True.intro, True.intro, by decide, by decide⟩

example : ¬ oldestLossUsedFirst ⟨True⟩ True True := by
  intro h
  exact h.2 True.intro True.intro

example : ordinaryLargeProjectLimit ⟨True⟩ True 1000000 150000 :=
  ⟨True.intro, True.intro, by decide⟩

end QuebecLaw.TaxationAct.Provisions3011To3210
