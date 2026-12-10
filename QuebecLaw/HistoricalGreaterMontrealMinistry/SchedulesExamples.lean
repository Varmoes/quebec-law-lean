import QuebecLaw.HistoricalGreaterMontrealMinistry.Schedules

namespace QuebecLaw.HistoricalGreaterMontrealMinistry.Schedules

example : (archivedTerritorialEntities .french).length = 112 := by decide

example : (archivedTerritorialEntities .english).length = 112 := by decide

example : historicalGreaterMontrealIncludesLocation .english "Indian Reserve of Kahnawake"
    True True :=
  ⟨True.intro, by decide, True.intro⟩

example : ¬ historicalGreaterMontrealIncludesLocation .french "Ville de Montréal" False True :=
  fun h => h.2.2

example : repealScheduleRepealsSection 1 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide, by decide⟩

example : ¬ repealScheduleRepealsSection 24 True True True :=
  fun h => h.2.2.2.1 rfl

example : ¬ repealScheduleRepealsSection 31 True True True :=
  fun h => h.2.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 1 True False True :=
  fun h => h.2.2.1

end QuebecLaw.HistoricalGreaterMontrealMinistry.Schedules
