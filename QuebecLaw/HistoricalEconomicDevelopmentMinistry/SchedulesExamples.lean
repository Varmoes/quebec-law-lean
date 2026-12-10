import QuebecLaw.HistoricalEconomicDevelopmentMinistry.Schedules

namespace QuebecLaw.HistoricalEconomicDevelopmentMinistry.Schedules

example : repealScheduleRepealsSection 128 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide, by decide⟩

example : ¬ repealScheduleRepealsSection 129 True True True :=
  fun h => h.2.2.2.1 (by decide)

example : ¬ repealScheduleRepealsSection 134 True True True :=
  fun h => h.2.2.2.1 (by decide)

example : ¬ repealScheduleRepealsSection 179 True True True :=
  fun h => h.2.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 135 True False True :=
  fun h => h.2.2.1

end QuebecLaw.HistoricalEconomicDevelopmentMinistry.Schedules
