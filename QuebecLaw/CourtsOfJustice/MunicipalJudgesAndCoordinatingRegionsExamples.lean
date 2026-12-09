import QuebecLaw.CourtsOfJustice.MunicipalJudgesAndCoordinatingRegions

namespace QuebecLaw.CourtsOfJustice.MunicipalJudgesAndCoordinatingRegions

example : ¬ scheduleAmendmentWaitingPeriodMet 14 := by
  simp [scheduleAmendmentWaitingPeriodMet]

example : ¬ assignmentOrResidenceChangeAvailable True True True False := by
  simp [assignmentOrResidenceChangeAvailable]

example : appointmentChangeAppealTimely True True 15 := by
  simp [appointmentChangeAppealTimely]

example : chiefMunicipalJudgeHoldsOver True False := by
  simp [chiefMunicipalJudgeHoldsOver]

example : ¬ coordinatingJudgeTermComplies True True True 3 7 := by
  simp [coordinatingJudgeTermComplies]

example : ¬ coordinatingRegionReportComplies True True True 1 := by
  simp [coordinatingRegionReportComplies]

example : remunerationOrderEffectiveDate 20241001 (some 20240701) = 20240701 := rfl

end QuebecLaw.CourtsOfJustice.MunicipalJudgesAndCoordinatingRegions
