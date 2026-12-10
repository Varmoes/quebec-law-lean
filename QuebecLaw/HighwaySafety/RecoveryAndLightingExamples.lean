import QuebecLaw.HighwaySafety.RecoveryAndLighting

namespace QuebecLaw.HighwaySafety.RecoveryAndLighting

example : ¬ wideVehicleRuleAppliesFrench 2030 True False False := by
  simp [wideVehicleRuleAppliesFrench]

example : wideVehicleRuleAppliesFrench 2031 False True False := by
  simp [wideVehicleRuleAppliesFrench]

example : ¬ wideVehicleRuleAppliesExpressEnglish 2031 False False := by
  simp [wideVehicleRuleAppliesExpressEnglish]

example : ¬ reflectiveMaterialRequired 2050 4536 True False False := by
  simp [reflectiveMaterialRequired]

example : reflectiveMaterialRequired 2050 4537 True False False := by
  simp [reflectiveMaterialRequired]

example : ¬ combinedLightingCompliant True False True := by simp [combinedLightingCompliant]

example : ¬ greenRotatingLightUseAllowed True False := by simp [greenRotatingLightUseAllowed]

end QuebecLaw.HighwaySafety.RecoveryAndLighting
