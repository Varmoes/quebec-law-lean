import QuebecLaw.ManagementPersonnelPension.Provisions185To276

namespace QuebecLaw.ManagementPersonnelPension.Provisions185To276

example : retroactiveRegulationWindow ⟨True⟩ 12 := ⟨True.intro, by decide⟩

example : ¬ retroactiveRegulationWindow ⟨True⟩ 13 := by
  intro h
  exact (by decide : ¬ 13 ≤ 12) h.2

example : ¬ correctionalBalanceDeadline ⟨True⟩ True 31 := by
  intro h
  exact (by decide : ¬ 31 ≤ 30) h.2.2

example : ¬ recentServiceCreditLimit ⟨True⟩ True False 12 := by
  intro h
  exact h.2.2.1

example : annualTransferRate ⟨True⟩ 100000 2720 := ⟨True.intro, by decide⟩

example : policeTransferDepositCap ⟨True⟩ True 12000 9000 9000 :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ policeTransferDepositCap ⟨False⟩ True 12000 9000 9000 := by
  intro h
  exact h.1

end QuebecLaw.ManagementPersonnelPension.Provisions185To276
