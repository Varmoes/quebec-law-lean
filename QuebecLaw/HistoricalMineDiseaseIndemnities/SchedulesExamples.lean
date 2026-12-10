import QuebecLaw.HistoricalMineDiseaseIndemnities.Schedules

namespace QuebecLaw.HistoricalMineDiseaseIndemnities.SchedulesExamples

open QuebecLaw.HistoricalMineDiseaseIndemnities.Schedules

example : repealScheduleApplies True True True 14 :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ repealScheduleApplies True True True 15 :=
  fun repeal => repeal.2.2.2 rfl

example : ¬ repealScheduleApplies True False True 14 :=
  fun repeal => repeal.2.1

end QuebecLaw.HistoricalMineDiseaseIndemnities.SchedulesExamples
