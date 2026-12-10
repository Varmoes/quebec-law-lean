import QuebecLaw.EnvironmentQuality.WaterAndForestOffsetSchedules

namespace QuebecLaw.EnvironmentQuality.WaterAndForestOffsetSchedules

example : physicalVulnerability 0 false = .low := by decide
example : physicalVulnerability 1 false = .medium := by decide
example : physicalVulnerability 0 true = .high := by decide
example : physicalVulnerability 2 false = .high := by decide
example : stratumAreaDeviationIsAccepted 5 := by unfold stratumAreaDeviationIsAccepted; decide
example : consumptionFactor .planting = (285 / 10, .gasoline) := by decide

end QuebecLaw.EnvironmentQuality.WaterAndForestOffsetSchedules
