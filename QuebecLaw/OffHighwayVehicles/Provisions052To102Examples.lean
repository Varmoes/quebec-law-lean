import QuebecLaw.OffHighwayVehicles.Provisions052To102

namespace QuebecLaw.OffHighwayVehicles.Provisions052To102

example : ¬ necessaryWorkerOffHighwayRoadwayUseWithinLimit True 1001 := by
  simp [necessaryWorkerOffHighwayRoadwayUseWithinLimit]
example : ordinaryTrailDistanceMinimumMet true 30 := by simp [ordinaryTrailDistanceMinimumMet]
example : ¬ ordinaryTrailDistanceMinimumMet false 30 := by simp [ordinaryTrailDistanceMinimumMet]
example : ¬ privateTrailLandownerOrLesseeActionBarApplies True True True := by
  simp [privateTrailLandownerOrLesseeActionBarApplies]
example : ¬ offHighwayPilotDurationSatisfied 3 2 False := by simp [offHighwayPilotDurationSatisfied]
example : offHighwayPilotDurationSatisfied 3 2 True := by simp [offHighwayPilotDurationSatisfied]

end QuebecLaw.OffHighwayVehicles.Provisions052To102
