import QuebecLaw.CreeInuitNaskapiEducation.Provisions351To400

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions351To400

example : ordinarySchoolPaymentAuthorized True False True 50 :=
  ⟨trivial, Or.inr ⟨trivial, by decide⟩⟩

example : ¬ ordinarySchoolPaymentAuthorized True False True 51 :=
  fun h => h.2.elim (fun b => b) (fun c => (by decide : ¬ 51 ≤ 50) c.2)

example : auditSummaryNoticeTimely True True 7 :=
  ⟨trivial, trivial, by decide⟩

example : specialAuditRequired True False True False 5 :=
  ⟨trivial, Or.inr (Or.inr ⟨trivial, by decide⟩)⟩

example : ¬ specialAuditRequired True False True False 4 :=
  fun h => h.2.elim (fun c => c) (fun other =>
    other.elim (fun s => s) (fun r => (by decide : ¬ 5 ≤ 4) r.2))

example : accountShortfallPaidTimely True True True 15 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ordinaryBudgetBalanceMet True 120 100 20 :=
  ⟨trivial, rfl⟩

example : valuationChangeNoticeTimely True True True 15 :=
  ⟨trivial, trivial, trivial, by decide⟩

end QuebecLaw.CreeInuitNaskapiEducation.Provisions351To400
