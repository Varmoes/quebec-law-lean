import QuebecLaw.HighwaySafety.SpeedAndLaneUse

namespace QuebecLaw.HighwaySafety.SpeedAndLaneUse

example : ¬ threeLaneCentreTurnLaneUseCompliant False True False := by
  simp [threeLaneCentreTurnLaneUseCompliant]

example : speedWithinGeneralLimits .autoroute 60 none none False := by
  simp [speedWithinGeneralLimits, SpeedRoad.defaultMinimum, SpeedRoad.defaultMaximum]

example : ¬ speedWithinGeneralLimits .autoroute 101 none none False := by
  simp [speedWithinGeneralLimits, SpeedRoad.defaultMinimum, SpeedRoad.defaultMaximum]

example : excessSpeedThresholdMet 60 100 := by simp [excessSpeedThresholdMet]
example : ¬ excessSpeedThresholdMet 95 170 := by simp [excessSpeedThresholdMet]
example : excessSpeedSuspensionDays 2 2 = 60 := by decide

example : ¬ schoolZoneLimitCompliant 51 True := by simp [schoolZoneLimitCompliant]

end QuebecLaw.HighwaySafety.SpeedAndLaneUse
