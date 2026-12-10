import QuebecLaw.HistoricalSharedServices.Schedules

namespace QuebecLaw.HistoricalSharedServices.Schedules

example : repealScheduleRepealsSection 109 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ repealScheduleRepealsSection 110 True True True :=
  fun h => h.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 109 True False True :=
  fun h => h.2.2.1

example : ¬ repealScheduleRepealsSection 109 True True False :=
  fun h => h.1

end QuebecLaw.HistoricalSharedServices.Schedules
