import QuebecLaw.PetroleumLandRegulation.Provisions057To112

namespace QuebecLaw.PetroleumLandRegulation.Provisions057To112

example : ¬ geochemicalWorkCommencementTimely False True 12 := by
  simp [geochemicalWorkCommencementTimely]

example : geochemicalWorkCommencementTimely True True 12 := by
  simp [geochemicalWorkCommencementTimely]

example : ¬ geochemicalWorkCommencementTimely True True 13 := by
  simp [geochemicalWorkCommencementTimely]

example : ¬ geochemicalStartNoticeTimely True True 6 := by
  simp [geochemicalStartNoticeTimely]

example : geochemicalWeeklyReportsTimely True true False True := by
  simp [geochemicalWeeklyReportsTimely]

example : ¬ geophysicalSurveyAuthorizationExemption True True True False := by
  simp [geophysicalSurveyAuthorizationExemption]

example : ¬ geochemicalSurveyAuthorizationExemption True True False := by
  simp [geochemicalSurveyAuthorizationExemption]

example : ¬ stratigraphicSitePositionLegallyPermitted True False False := by
  simp [stratigraphicSitePositionLegallyPermitted]

example : defectiveSafetySystemRequiresSuspension True True False True := by
  simp [defectiveSafetySystemRequiresSuspension]

example : ¬ ordinarySampleSubmissionTimely True 181 True := by
  simp [ordinarySampleSubmissionTimely]

example : ordinarySurveySealingTimely True 30 True := by
  simp [ordinarySurveySealingTimely]

end QuebecLaw.PetroleumLandRegulation.Provisions057To112
