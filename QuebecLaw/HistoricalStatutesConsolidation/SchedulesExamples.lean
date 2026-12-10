import QuebecLaw.HistoricalStatutesConsolidation.Schedules

namespace QuebecLaw.HistoricalStatutesConsolidation.Schedules

example : repealScheduleRepealsSection 25 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ repealScheduleRepealsSection 26 True True True :=
  fun h => h.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 25 True False True :=
  fun h => h.2.2.1

example : ¬ repealScheduleRepealsSection 25 True True False :=
  fun h => h.1

end QuebecLaw.HistoricalStatutesConsolidation.Schedules
