import QuebecLaw.HistoricalFloralEmblem.Schedules

namespace QuebecLaw.HistoricalFloralEmblem.Schedules

example : repealScheduleApplies True True True :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ repealScheduleApplies True False True :=
  fun h => h.2.2

end QuebecLaw.HistoricalFloralEmblem.Schedules
