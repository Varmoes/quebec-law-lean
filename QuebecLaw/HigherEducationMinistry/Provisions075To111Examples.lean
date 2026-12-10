import QuebecLaw.HigherEducationMinistry.Provisions075To111

namespace QuebecLaw.HigherEducationMinistry.Provisions075To111

example : committeeCompositionCompliant True True True True True True 1 2 4 1 5 3 :=
  ⟨trivial, trivial, trivial, trivial, trivial, trivial, rfl, rfl, rfl, rfl, rfl, rfl⟩

example : ¬ termAndRenewalsCompliant True 4 2 :=
  fun h => (by decide : ¬ 2 ≤ 1) h.2.2

example : committeeQuorumMet True 9 16 :=
  ⟨trivial, by decide⟩

example : ¬ committeeQuorumMet True 8 16 :=
  fun h => (by decide : ¬ 16 < 2 * 8) h.2

example : ¬ financialAidDraftMayBeReferredForAdvice True True True False :=
  fun h => h.2.2 trivial

example : ¬ adviceDeadlineMaySupportDeeming True True True 29 :=
  fun h => (by decide : ¬ 30 ≤ 29) h.2.2.2

example : annualReportTabledTimely True True False 40 30 :=
  ⟨trivial, trivial, Or.inr ⟨fun h => h, by decide⟩⟩

end QuebecLaw.HigherEducationMinistry.Provisions075To111
