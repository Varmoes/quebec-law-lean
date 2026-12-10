import QuebecLaw.FinancialCooperatives.RecordsAuditsAndReports

open QuebecLaw.FinancialCooperatives.RecordsAuditsAndReports

example : retentionRequired 5 False True := Or.inr ⟨trivial, by decide⟩

example : ¬ retentionRequired 5 True False := by
  simp [retentionRequired]

example : ¬ annualAuditRequired True True := fun h => h.2 trivial

example : auditorMustAttend 0 10 5 True :=
  ⟨trivial, Or.inr (by decide), by decide⟩

example : ¬ auditorMustAttend 2 10 4 True := fun h => by
  have impossible := h.2.2
  omega

example : materialErrorResponseCompliant True True True False True 60 :=
  fun _ => ⟨trivial, by decide, Or.inr trivial⟩

example : annualFinancialMaterial True False True False False :=
  ⟨fun _ => trivial, False.elim, fun h => h.1 trivial⟩
