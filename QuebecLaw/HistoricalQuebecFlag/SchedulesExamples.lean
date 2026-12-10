import QuebecLaw.HistoricalQuebecFlag.Schedules

namespace QuebecLaw.HistoricalQuebecFlag.Schedules

example : repealScheduleApplies True True True :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ repealScheduleApplies True False True :=
  fun h => h.2.2

example : ¬ repealScheduleApplies True True False :=
  fun h => h.1

end QuebecLaw.HistoricalQuebecFlag.Schedules
