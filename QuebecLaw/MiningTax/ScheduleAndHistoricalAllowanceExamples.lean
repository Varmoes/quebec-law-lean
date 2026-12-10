import QuebecLaw.MiningTax.ScheduleAndHistoricalAllowance

namespace QuebecLaw.MiningTax

example : ¬ consolidationRepeals True True True 103 "a" := by simp [consolidationRepeals]
example : ¬ consolidationRepeals True True True 106 "" := by simp [consolidationRepeals]
example : consolidationRepeals True True True 107 "" := by simp [consolidationRepeals]
example : ¬ consolidationRepeals True True False 107 "" := by simp [consolidationRepeals]

open HistoricalAllowance

example : ¬ diamondDrillingEligible True True .waterSupply := by
  simp [diamondDrillingEligible, drillingExcluded]

example : explorationDriftEligible True True 20 150 200 := by
  simp [explorationDriftEligible]

example : ¬ explorationDriftEligible True True 20 149 200 := by
  simp [explorationDriftEligible]

example : drillingOrGeologicalCostEligible True True False False True := by
  simp [drillingOrGeologicalCostEligible]

example : ¬ reportingComplies True True True True False := by
  simp [reportingComplies]

end QuebecLaw.MiningTax
