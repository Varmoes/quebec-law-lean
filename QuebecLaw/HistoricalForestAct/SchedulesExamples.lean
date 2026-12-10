import QuebecLaw.HistoricalForestAct.Schedules

namespace QuebecLaw.HistoricalForestAct

example : scheduleITerritoryApplies ⟨True, False, True, False⟩ :=
  ⟨True.intro, Or.inl ⟨id, True.intro⟩⟩

example : ¬ scheduleITerritoryApplies ⟨True, True, True, False⟩ := by
  simp [scheduleITerritoryApplies]

example : scheduleITerritoryApplies ⟨True, True, False, True⟩ := by
  simp [scheduleITerritoryApplies]

example : ¬ scheduleITerritoryApplies ⟨False, True, True, True⟩ := by
  simp [scheduleITerritoryApplies]

example : repealScheduleRepeals True True True 239 := by
  simp [repealScheduleRepeals]

example : ¬ repealScheduleRepeals True True True 241 := by
  simp [repealScheduleRepeals]

example : ¬ repealScheduleRepeals True True True 258 := by
  simp [repealScheduleRepeals]

example : ¬ repealScheduleRepeals True True False 239 := by
  simp [repealScheduleRepeals]

end QuebecLaw.HistoricalForestAct
