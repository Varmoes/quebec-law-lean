import QuebecLaw.QuebecPensionPlan.GermanyAgreement

namespace QuebecLaw.QuebecPensionPlan.GermanyAgreement

private def verified : Context := ⟨fun _ => True⟩

example : originLawDuringSecondment verified True True 60 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ originLawDuringSecondment verified True True 61 := by
  intro h
  exact (by decide : ¬ 61 ≤ 60) h.2.2.2.2

example : dualCoverageSeamanLaw verified True false false :=
  ⟨trivial, trivial, rfl⟩

example : germanInsuranceYearRecognizedInQuebec verified True 3 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ germanInsuranceYearRecognizedInQuebec verified True 2 := by
  intro h
  exact (by decide : ¬ 3 ≤ 2) h.2.2

example : effectiveMonthFromLastNotification verified 22 24 :=
  ⟨trivial, rfl⟩

example : notificationTerminationDate verified 2026 20271231 :=
  ⟨trivial, rfl⟩

example : ¬ notificationTerminationDate ⟨fun _ => False⟩ 2026 20271231 := by
  intro h
  exact h.1

end QuebecLaw.QuebecPensionPlan.GermanyAgreement
