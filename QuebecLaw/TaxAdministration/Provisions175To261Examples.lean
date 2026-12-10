import QuebecLaw.TaxAdministration.Provisions175To261

namespace QuebecLaw.TaxAdministration.Provisions175To261

example : taxPreparerFilingAllowance ⟨True⟩ 5 5 :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ taxPreparerFilingAllowance ⟨True⟩ 6 0 := by
  intro h
  exact (by decide : ¬ 6 ≤ 5) h.2.1

example : lateInformationReturnPenalty ⟨True⟩ 501 101 2500 :=
  ⟨True.intro, by decide⟩

example : lateInformationReturnPenalty ⟨True⟩ 50 1 100 :=
  ⟨True.intro, by decide⟩

example : ¬ privilegeApplicationDeadline ⟨True⟩ True 15 := by
  intro h
  exact (by decide : ¬ 15 ≤ 14) h.2.2

example : ¬ electronicSearchAuthority ⟨False⟩ True False := by
  intro h
  exact h.1

end QuebecLaw.TaxAdministration.Provisions175To261
