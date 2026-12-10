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

example : experimentalForestEstablishmentAvailable True True 500 := by
  simp [experimentalForestEstablishmentAvailable]

example : ¬ experimentalForestEstablishmentAvailable True True 501 := by
  simp [experimentalForestEstablishmentAvailable]

example : allowableCutMethodRequired True True 800 := by
  simp [allowableCutMethodRequired]

example : ¬ allowableCutMethodRequired True True 799 := by
  simp [allowableCutMethodRequired]
