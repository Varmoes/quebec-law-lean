import QuebecLaw.HighwaySafety.TrafficRequirements

namespace QuebecLaw.HighwaySafety.TrafficRequirements

example : deviceSuspensionDays 1 = 3 := by decide
example : deviceSuspensionDays 2 = 7 := by decide
example : deviceSuspensionDays 3 = 30 := by decide

example : ¬ pedestrianSignalCrossingMayBegin .steadyOrangeHand True := by
  simp [pedestrianSignalCrossingMayBegin]

example : ¬ approachingSchoolBusStopCompliant 5000 True False True := by
  simp [approachingSchoolBusStopCompliant]

example : approachingSchoolBusStopCompliant 5001 True False True := by
  simp [approachingSchoolBusStopCompliant]

example : combinationVehicleCount 4 true = 3 := by decide

end QuebecLaw.HighwaySafety.TrafficRequirements
