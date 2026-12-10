import QuebecLaw.EnvironmentQuality.LandfillOffsetEligibility

open QuebecLaw.EnvironmentQuality.LandfillOffsetEligibility

example : ¬ landfillThresholdMet 50000 100 := by
  simp [landfillThresholdMet]

example : ¬ landfillThresholdMet 49999 1500000 := by
  simp [landfillThresholdMet]

example : eligibilityTermYears = 10 := rfl

example : ¬ reductionAttributable True False True := by
  simp [reductionAttributable]

example : reportingLengthComplies 18 true := by
  simp [reportingLengthComplies]

example : ¬ reportingLengthComplies 18 false := by
  simp [reportingLengthComplies]

example : netEmissionReduction 40 50 = -10 := rfl
