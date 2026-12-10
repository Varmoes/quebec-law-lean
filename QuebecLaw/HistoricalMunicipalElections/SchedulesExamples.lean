import QuebecLaw.HistoricalMunicipalElections.Schedules

namespace QuebecLaw.HistoricalMunicipalElections.Schedules

private def completeNotice : VacancyNotice := ⟨True, True, True, True, True⟩

example : scheduleANoticeRoute True True True .montreal :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ scheduleANoticeRoute True True True .other :=
  fun h => h.2.2.2 rfl

example : scheduleANoticeMeetsModeledRequirements True completeNotice 8 :=
  ⟨trivial, by decide, trivial, trivial, trivial, trivial, trivial⟩

example : ¬ scheduleANoticeMeetsModeledRequirements True completeNotice 9 :=
  fun h => (by decide : ¬ 9 ≤ 8) h.2.1

example : consolidationRepealsPredecessor True True True 122 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ consolidationRepealsPredecessor True True True 123 :=
  fun h => h.2.2.2 rfl

example : ¬ consolidationRepealsPredecessor True True False 122 :=
  fun h => h.2.2.1

end QuebecLaw.HistoricalMunicipalElections.Schedules
