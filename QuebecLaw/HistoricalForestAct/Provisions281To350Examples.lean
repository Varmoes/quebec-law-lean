import QuebecLaw.HistoricalForestAct.Provisions281To350

open QuebecLaw.HistoricalForestAct.Provisions281To350

example : historicalApplicability True 20130331 := by simp [historicalApplicability]
example : ¬ historicalApplicability True 20130401 := by simp [historicalApplicability]

example : ¬ contractMayBeMade (historicalApplicability False 20130331) True True False := by
  simp [contractMayBeMade, historicalApplicability]

example : contractContentsComply True True true True False := by simp [contractContentsComply]

example : ¬ carryoverAvailable True True True True False True := by simp [carryoverAvailable]

example : planDeemedConsistent True False True := by simp [planDeemedConsistent]

example : ¬ agencyDivisionRoute True True True False := by simp [agencyDivisionRoute]
