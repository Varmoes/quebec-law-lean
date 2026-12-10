import QuebecLaw.QuebecSalesTax.Provisions571To690

namespace QuebecLaw.QuebecSalesTax.Provisions571To690

example : multipleUnitCompletionLimit ⟨True⟩ True 100 99 :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ multipleUnitCompletionLimit ⟨True⟩ True 100 101 := by
  intro h
  exact (by decide : ¬ 101 ≤ 100) h.2.2

example : increasedImmovableCommercialUse ⟨True⟩ True True True (1/4) (1/2) 1000 250 :=
  ⟨True.intro, True.intro, True.intro, True.intro, by decide, by decide⟩

example : decreasedImmovableCommercialUse ⟨True⟩ True False True (1/2) (1/4) 1000 250 :=
  ⟨True.intro, True.intro, id, True.intro, by decide, by decide⟩

example : publicServiceElectionPeriod ⟨True⟩ 10 50 10 50 :=
  ⟨True.intro, rfl, rfl⟩

example : ¬ masterPensionEntityJointElection ⟨False⟩ True True True True := by
  intro h
  exact h.1

end QuebecLaw.QuebecSalesTax.Provisions571To690
