import QuebecLaw.TaxationAct.Provisions6041To6240

namespace QuebecLaw.TaxationAct.Provisions6041To6240

example : biofuelCreditRateTiers ⟨True⟩ 1 (45/100) 1000000 30 :=
  ⟨True.intro, by decide⟩

example : biofuelCreditRateTiers ⟨True⟩ 1 (70/100) 1000000 60 :=
  ⟨True.intro, by decide⟩

example : lodgingExpenditureLimit ⟨True⟩ false none 0 :=
  ⟨True.intro, rfl⟩

example : qualifiedFinancingStandaloneCredit ⟨True⟩ True True 1000 400 :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : pre2013ShortYearAnnualizedExpense ⟨True⟩ True 100 1000 3650 :=
  ⟨True.intro, True.intro, by decide, by decide, by decide⟩

example : ¬ employeeContributionExpenseCaps ⟨True⟩ 0 0 0 0 := by
  intro h
  exact (by decide : ¬ (0 : Std.Internal.Rat) < 0) h.2.1

end QuebecLaw.TaxationAct.Provisions6041To6240
