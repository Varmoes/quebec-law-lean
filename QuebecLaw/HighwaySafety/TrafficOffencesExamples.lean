import QuebecLaw.HighwaySafety.TrafficOffences

namespace QuebecLaw.HighwaySafety.TrafficOffences

example : sidecarChildMeetsThreshold 145 9 := by
  unfold sidecarChildMeetsThreshold
  decide

example : ¬ sidecarChildMeetsThreshold 144 10 := by
  unfold sidecarChildMeetsThreshold
  decide

example : ¬ soundReadingHasPresumptiveAccuracy True True True True := by
  simp [soundReadingHasPresumptiveAccuracy]

example : nightScooterVisibilityComplies False False False True := by
  simp [nightScooterVisibilityComplies]

example : ¬ lowSpeedVehicleRouteComplies 50 True True := by
  simp [lowSpeedVehicleRouteComplies]

example : ¬ autonomousVehicleOperationProhibited True True True True := by
  simp [autonomousVehicleOperationProhibited]

end QuebecLaw.HighwaySafety.TrafficOffences
