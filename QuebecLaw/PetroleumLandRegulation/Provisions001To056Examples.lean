import QuebecLaw.PetroleumLandRegulation.Provisions001To056

open QuebecLaw.PetroleumLandRegulation.Provisions001To056

example : ¬ regulationScopeApplies (archivedEditionApplies False) True True := by
  simp [regulationScopeApplies, archivedEditionApplies]

example : ¬ siteAccessProhibited True True False True := by simp [siteAccessProhibited]

example : ¬ communityProgramRequired True True True False := by simp [communityProgramRequired]

example : meterCalibrationDeadlinesMet 15 30 := by simp [meterCalibrationDeadlinesMet]
example : ¬ meterCalibrationDeadlinesMet 15 31 := by simp [meterCalibrationDeadlinesMet]

example : ¬ originalSurveyStartNoticeTimely 6 := by simp [originalSurveyStartNoticeTimely]

example : weeklySurveyReportsComply True True true False True := by
  simp [weeklySurveyReportsComply]

example : specifiedSurveyIncidentNoticeTimely 24 := by simp [specifiedSurveyIncidentNoticeTimely]
example : ¬ specifiedSurveyIncidentNoticeTimely 25 := by simp [specifiedSurveyIncidentNoticeTimely]
