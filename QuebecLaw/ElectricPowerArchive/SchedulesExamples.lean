import QuebecLaw.ElectricPowerArchive.Schedules

namespace QuebecLaw.ElectricPowerArchive

example : rateDPriceMatches True True .firstFortyKWhPerDay 7065 := by
  simp [rateDPriceMatches, rateDPriceMillicents]

example : ¬ rateDPriceMatches True True .remainingEnergyPerKWh 7065 := by
  simp [rateDPriceMatches, rateDPriceMillicents]

example : ¬ rateDPriceMatches False True .dailyAccess 46154 := by
  simp [rateDPriceMatches, rateDPriceMillicents]

example : ¬ hydroQuebecConsolidationRepeals True True True 37 "a" := by
  simp [hydroQuebecConsolidationRepeals]

example : hydroQuebecConsolidationRepeals True True True 37 "" := by
  simp [hydroQuebecConsolidationRepeals]

example : ¬ powerExportConsolidationRepeals True True False := by
  simp [powerExportConsolidationRepeals]

end QuebecLaw.ElectricPowerArchive
