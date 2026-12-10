import QuebecLaw.PetroleumExplorationCessation.Provisions001To039

namespace QuebecLaw.PetroleumExplorationCessation.Provisions001To039

example : ¬ petroleumCessationBrineDefinition 400 True True :=
  fun facts => Nat.lt_irrefl _ facts.2.2

example : ¬ petroleumCessationWellClosureDutyApplies True True True True :=
  fun facts => facts.2.2.2 True.intro

example : petroleumCessationClosureNoticeTimely 209 0 none (some 120) True :=
  ⟨True.intro, by decide⟩

example : ¬ petroleumCessationWellClosureCompletionTimely 24 12 true False True :=
  fun facts => facts.2.2.1 (by decide)

example : petroleumCessationWellClosureCompletionTimely 48 12 false True True :=
  ⟨True.intro, by decide, fun _ => True.intro, by decide⟩

example : ¬ petroleumCessationGeneralClosureExpenseCompensationWithinCap 100 76 True True :=
  fun facts => (by decide : ¬ (100 * 76 ≤ 75 * 100)) facts.2.2

example : petroleumCessationCompensationNetAfterQualifyingReductions 90 10 15 65 True :=
  ⟨True.intro, by decide⟩

end QuebecLaw.PetroleumExplorationCessation.Provisions001To039
