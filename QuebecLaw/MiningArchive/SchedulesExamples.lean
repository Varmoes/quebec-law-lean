import QuebecLaw.MiningArchive.Schedules

namespace QuebecLaw.MiningArchive

example : geologistsConsolidationRepeals True True True 24 := by
  simp [geologistsConsolidationRepeals]

example : ¬ geologistsConsolidationRepeals True True True 25 := by
  simp [geologistsConsolidationRepeals]

example : miningCompaniesConsolidationRepeals True True True := by
  simp [miningCompaniesConsolidationRepeals]

example : ¬ miningCompaniesConsolidationRepeals True True False := by
  simp [miningCompaniesConsolidationRepeals]

example : miningSettlementConsolidationRepeals .villages True True True 195 := by
  simp [miningSettlementConsolidationRepeals, MiningSettlementSchedule.predecessorChapter]

example : ¬ miningSettlementConsolidationRepeals .towns True True True 195 := by
  simp [miningSettlementConsolidationRepeals, MiningSettlementSchedule.predecessorChapter]

example : ¬ miningSettlementConsolidationRepeals .towns True True False 194 := by
  simp [miningSettlementConsolidationRepeals, MiningSettlementSchedule.predecessorChapter]

end QuebecLaw.MiningArchive
