import QuebecLaw.MunicipalPensionSustainability.Provisions001To037

namespace QuebecLaw.MunicipalPensionSustainability.Provisions001To037

example : basePayrollContributionLimit ⟨True⟩ true 20 100 :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ basePayrollContributionLimit ⟨True⟩ false 20 100 := by
  intro h
  exact (by decide : ¬ (20 : Std.Internal.Rat) ≤ 18) h.2.2

example : additionalObligationValueAndDueDate ⟨True⟩ 90 110 110 20 21 :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ archivedRetireeDeficiencySplit ⟨True⟩ False True 100 55 45 := by
  intro h
  exact h.2.1

example : ministerialNegotiationExtension ⟨True⟩ True 3 1 :=
  ⟨True.intro, True.intro, rfl, by decide⟩

example : ¬ ministerialNegotiationExtension ⟨True⟩ True 3 2 := by
  intro h
  exact (by decide : ¬ 2 ≤ 1) h.2.2.2

end QuebecLaw.MunicipalPensionSustainability.Provisions001To037
