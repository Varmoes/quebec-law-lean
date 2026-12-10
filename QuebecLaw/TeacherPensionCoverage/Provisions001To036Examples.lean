import QuebecLaw.TeacherPensionCoverage.Provisions001To036

namespace QuebecLaw.TeacherPensionCoverage.Provisions001To036

example : section6PurchaseYears ⟨True⟩ 11 8 4 := ⟨True.intro, rfl⟩

example : section6PurchaseYears ⟨True⟩ 4 8 8 := ⟨True.intro, rfl⟩

example : contributingTeacherCredit ⟨True⟩ True 10000 4 560 :=
  ⟨True.intro, True.intro, by decide⟩

example : guaranteedAnnuityElection ⟨True⟩ True 10 :=
  ⟨True.intro, True.intro, Or.inr (Or.inl rfl)⟩

example : ¬ juneSingleInstalment ⟨True⟩ 7 1 := by
  intro h
  exact (by decide : ¬ 7 = 6) h.2.1

example : ¬ historicalOverrideScope ⟨False⟩ 2 := by
  intro h
  exact h.1

end QuebecLaw.TeacherPensionCoverage.Provisions001To036
