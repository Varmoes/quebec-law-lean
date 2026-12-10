import QuebecLaw.EnvironmentQuality.Provisions631To675

namespace QuebecLaw.EnvironmentQuality.Provisions631To675

example : ¬ AssessmentRegisterCoversDocument True True True False := by
  simp [AssessmentRegisterCoversDocument]

example : EnvironmentalDecisionContestationAvailable True True False False := by
  simp [EnvironmentalDecisionContestationAvailable]

example : ¬ EnvironmentalDecisionContestationAvailable True True True False := by
  simp [EnvironmentalDecisionContestationAvailable]

example : ¬ AccreditationTransferDeemedComplete False True False 90 := by
  simp [AccreditationTransferDeemedComplete]

end QuebecLaw.EnvironmentQuality.Provisions631To675
