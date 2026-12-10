import QuebecLaw.EnvironmentQuality.ForestOffsetEligibility

open QuebecLaw.EnvironmentQuality.ForestOffsetEligibility

example : ¬ forestProjectEligibilityGate True True True True False True := by
  simp [forestProjectEligibilityGate]

example : ¬ earlyProjectStartWithinCutoff 20221229 := by
  simp [earlyProjectStartWithinCutoff]

example : ¬ inventoryPrecisionComplies 89 95 false := by
  simp [inventoryPrecisionComplies]

example : inventoryPrecisionComplies 90 75 true := by
  simp [inventoryPrecisionComplies]

example : ¬ soilCarbonInventoryRequired 25 False := by
  simp [soilCarbonInventoryRequired]

example : laboratoryAnalysisComplies True False False True := by
  simp [laboratoryAnalysisComplies]

example : ¬ baselineAmendmentAllowed True False False := by
  simp [baselineAmendmentAllowed]
