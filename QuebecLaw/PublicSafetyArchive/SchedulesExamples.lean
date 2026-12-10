import QuebecLaw.PublicSafetyArchive.Schedules

namespace QuebecLaw.PublicSafetyArchive

example : ¬ fireSafetyConsolidationRepeals True True True 186 := by
  simp [fireSafetyConsolidationRepeals]

example : fireSafetyConsolidationRepeals True True True 187 := by
  simp [fireSafetyConsolidationRepeals]

example : ¬ civilProtectionConsolidationRepeals True True True .april2002 196 := by
  simp [civilProtectionConsolidationRepeals, civilProtectionRepealLists]

example : civilProtectionConsolidationRepeals True True True .april2003 191 := by
  simp [civilProtectionConsolidationRepeals, civilProtectionRepealLists]

example : ¬ civilProtectionConsolidationRepeals True True True .april2003 190 := by
  simp [civilProtectionConsolidationRepeals, civilProtectionRepealLists]

example : ¬ disasterProtectionConsolidationRepeals True True True 60 := by
  simp [disasterProtectionConsolidationRepeals]

example : disasterProtectionConsolidationRepeals True True True 59 := by
  simp [disasterProtectionConsolidationRepeals]

end QuebecLaw.PublicSafetyArchive
