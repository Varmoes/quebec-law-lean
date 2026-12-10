import QuebecLaw.HistoricalRegionsMinistry.Schedules

namespace QuebecLaw.HistoricalRegionsMinistry.Schedules

example : (archivedAreaDescription "Corporation de développement économique communautaire Côte-des-Neiges/Notre-Dame-de-Grâce").isSome := by decide

example : archivedAreaDescription "Unlisted centre" = none := rfl

example (description : ServiceAreaDescription) :
    ¬ historicalCentreServesLocation "Corporation de développement économique communautaire Côte-des-Neiges/Notre-Dame-de-Grâce"
      description False True :=
  fun h => h.2.2

example : repealScheduleRepealsSection 1 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide, by decide⟩

example : ¬ repealScheduleRepealsSection 57 True True True :=
  fun h => h.2.2.2.1 rfl

example : ¬ repealScheduleRepealsSection 69 True True True :=
  fun h => h.2.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 1 True False True :=
  fun h => h.2.2.1

end QuebecLaw.HistoricalRegionsMinistry.Schedules
