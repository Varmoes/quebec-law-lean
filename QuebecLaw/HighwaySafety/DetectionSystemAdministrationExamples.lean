import QuebecLaw.HighwaySafety.DetectionSystemAdministration

namespace QuebecLaw.HighwaySafety.DetectionSystemAdministration

example : monitoringPurpose .section303point2 = some .speed := rfl

example : penaltyRuleListed .section303point2 = false := rfl

example : severityIndex 1 1 2 4 8 = some (60, 16) := by decide

example : severityIndex 0 0 0 0 0 = none := rfl

example : scheduledAmount 24 = some 90 := by decide

example : ¬ administrativeSpeedPenaltyMayApply False True True False False .section328 90 10 := by
  simp [administrativeSpeedPenaltyMayApply]

example : ¬ photographSupportsAccuracy True True True False True .authorizedSpeedLimit := by
  simp [photographSupportsAccuracy]

end QuebecLaw.HighwaySafety.DetectionSystemAdministration
