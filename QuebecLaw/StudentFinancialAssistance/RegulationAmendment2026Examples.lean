import QuebecLaw.StudentFinancialAssistance.RegulationAmendment2026

namespace QuebecLaw.StudentFinancialAssistance.RegulationAmendment2026

example : ¬ amendmentHasCommenced 20260624 := by
  unfold amendmentHasCommenced
  decide

example : amendmentHasCommenced 20260625 := by
  unfold amendmentHasCommenced
  decide

example : amendmentApplies True 20260625 2026 :=
  ⟨trivial, by unfold amendmentHasCommenced; decide, by decide⟩

example : ¬ amendmentApplies True 20260625 2025 :=
  fun h => (by decide : ¬ 2026 ≤ 2025) h.2.2

example : ¬ amendmentApplies False 20260625 2026 :=
  fun h => h.1

end QuebecLaw.StudentFinancialAssistance.RegulationAmendment2026
