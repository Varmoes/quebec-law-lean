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

end QuebecLaw.MiningArchive
