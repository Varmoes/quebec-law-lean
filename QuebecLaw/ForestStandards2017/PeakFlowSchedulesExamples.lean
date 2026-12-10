import QuebecLaw.ForestStandards2017.PeakFlowSchedules

namespace QuebecLaw.ForestStandards2017.PeakFlowSchedules

example : originalPeakFlowStandardApplies 60_000_000 .rationalTenYearInstantaneous True :=
  ⟨True.intro, by decide⟩

example : ¬ originalPeakFlowStandardApplies 60_000_000 .hp40TwentyYearDaily True :=
  fun facts => (by decide : ¬ (60_000_000 < 60_000_000)) facts.2

example : ¬ originalPeakFlowStandardApplies 60_000_001 .hp40TwentyYearDaily False :=
  fun facts => facts.1

example : originalSchedule6PeakFlowValidationComplies 25_000_000 True False True :=
  ⟨⟨True.intro, by decide⟩, fun _ => Or.inr True.intro⟩

example : ¬ originalSchedule7PeakFlowValidationComplies 150_000_000 True False False := by
  intro facts
  exact (facts.2 (by decide)).elim id id

example : originalSchedule7PeakFlowValidationComplies 150_000_001 True False False :=
  ⟨⟨True.intro, by decide⟩, fun h => False.elim ((by decide : ¬ (150_000_001 ≤ 150_000_000)) h)⟩

example : originalPeakFlowBasinDelineationComplies 20_000 True True True :=
  ⟨True.intro, True.intro, True.intro, rfl⟩

example : ¬ originalSchedule7ExceptionalEventWeightComplies 499 True :=
  fun facts => (by decide : ¬ (500 ≤ 499)) facts.2

end QuebecLaw.ForestStandards2017.PeakFlowSchedules
