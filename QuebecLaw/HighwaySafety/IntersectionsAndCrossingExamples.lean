import QuebecLaw.HighwaySafety.IntersectionsAndCrossing

namespace QuebecLaw.HighwaySafety.IntersectionsAndCrossing

example : ¬ automatedFlaggerPassageComplies True True False True := by
  simp [automatedFlaggerPassageComplies]

example : ¬ rightTurnOnRedPermitted False True True True := by
  simp [rightTurnOnRedPermitted]

example : ¬ amberRequiresStopping False False True := by
  simp [amberRequiresStopping]

example : ¬ allWayStopRuleApplies True True := by
  simp [allWayStopRuleApplies]

example : ¬ stopSignPassageComplies True True True False := by
  simp [stopSignPassageComplies]

example : amberWarningLightsPermitted True False False := by
  simp [amberWarningLightsPermitted]

end QuebecLaw.HighwaySafety.IntersectionsAndCrossing
