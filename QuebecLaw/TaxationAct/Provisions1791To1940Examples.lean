import QuebecLaw.TaxationAct.Provisions1791To1940

namespace QuebecLaw.TaxationAct.Provisions1791To1940

example : globalForeignResourceLimit ⟨True⟩ 120 100 100 :=
  ⟨True.intro, by decide⟩

example : ordinaryMealExpenseLimit ⟨True⟩ True True 100 80 40 :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : registeredAccommodationExpenseFraction ⟨True⟩ True 1000 30 60 500 :=
  ⟨True.intro, True.intro, by decide, by decide, by decide, by decide⟩

example : resourcePropertyDeathBasis ⟨True⟩ True 10000 10000 10000 :=
  ⟨True.intro, True.intro, rfl, rfl⟩

example : securedDebtFairValueDeduction ⟨True⟩ 120000 60000 60000 :=
  ⟨True.intro, by decide⟩

example : ¬ capitalPropertyDeathBasis ⟨False⟩ True 10 10 10 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions1791To1940
