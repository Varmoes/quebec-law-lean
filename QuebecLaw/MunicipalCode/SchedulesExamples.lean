import QuebecLaw.MunicipalCode.Schedules

namespace QuebecLaw.MunicipalCode.Schedules

example : formerCodeVersionDate = 19840101 := rfl

example : ¬ formerProvisionRepealed ⟨2, false⟩ True :=
  fun h => h.2 (.inl (by decide))

example : ¬ formerProvisionRepealed ⟨16, true⟩ True :=
  fun h => h.2 (.inr ⟨rfl, rfl⟩)

example : formerProvisionRepealed ⟨16, false⟩ True := by
  refine ⟨trivial, ?_⟩
  unfold exemptFromConsolidationRepeal
  decide

example : ¬ formerProvisionRepealed ⟨831, false⟩ True :=
  fun h => h.2 (.inl (by decide))

example : ¬ formerProvisionRepealed ⟨832, false⟩ True :=
  fun h => h.2 (.inl (by decide))

example : ¬ formerProvisionRepealed ⟨33, false⟩ False := fun h => h.1

end QuebecLaw.MunicipalCode.Schedules
