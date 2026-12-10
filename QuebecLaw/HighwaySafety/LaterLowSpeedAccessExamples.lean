import QuebecLaw.HighwaySafety.LaterLowSpeedAccess

namespace QuebecLaw.HighwaySafety.LaterLowSpeedAccess

example : ¬ historicalApplicability 20170719 True := by simp [historicalApplicability]
example : ¬ historicalApplicability 20140113 False := by simp [historicalApplicability]

example : historicRule 20140113 True (grandfatheredPublicRoadAccess True True True True) := by
  simp [historicRule, historicalApplicability, grandfatheredPublicRoadAccess]

example : roadMovementPermitted 70 False True := by simp [roadMovementPermitted]
example : ¬ gradePermitted 1500 := by simp [gradePermitted]
example : ¬ headlightsCompliant True True False := by simp [headlightsCompliant]

example : ¬ ownerEquipmentFine True .triangle 61 := by
  simp [ownerEquipmentFine, EquipmentViolation.fineRange]

example : scheduleANoticeCompliant True True True 13 18 := by simp [scheduleANoticeCompliant]

example : ¬ signInstallationAuthorized True True (.scheduleCDirection False) True := by
  simp [signInstallationAuthorized, RegulatorySign.hasRequiredContent]

end QuebecLaw.HighwaySafety.LaterLowSpeedAccess
