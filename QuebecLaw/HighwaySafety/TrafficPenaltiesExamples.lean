import QuebecLaw.HighwaySafety.TrafficPenalties

namespace QuebecLaw.HighwaySafety.TrafficPenalties

example : ¬ sharedStreetSpeedComplies True 21 := by simp [sharedStreetSpeedComplies]

example : ¬ snowRemovalSupervisionRequired True True False 50 900 := by
  simp [snowRemovalSupervisionRequired]

example : freePlaySignageDutyComplies False True False := by simp [freePlaySignageDutyComplies]

example : fineBoundsBySection "508.1" = some (100, 100) := rfl

example : ¬ trafficOffenceUnder509 False True True := by simp [trafficOffenceUnder509]

end QuebecLaw.HighwaySafety.TrafficPenalties
