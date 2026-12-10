import QuebecLaw.HistoricalMiningAct.Schedules

namespace QuebecLaw.HistoricalMiningAct

example : scheduleINorthwestPoint = ⟨18, 660000, 5090000⟩ := rfl

example :
    scheduleIBoundaryCourse[4]? = some (.east, .meridian 19 340000) := by decide

example : ¬ scheduleITerritoryApplies False True := by simp [scheduleITerritoryApplies]

example : ¬ consolidationRepeals True True True 309 := by simp [consolidationRepeals]
example : ¬ consolidationRepeals True True True 314 := by simp [consolidationRepeals]
example : consolidationRepeals True True True 315 := by simp [consolidationRepeals]
example : ¬ consolidationRepeals True True True 317 := by simp [consolidationRepeals]

end QuebecLaw.HistoricalMiningAct
