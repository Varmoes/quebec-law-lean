import QuebecLaw.LandSurveyors.OutOfProvincePermits

namespace QuebecLaw.LandSurveyors.OutOfProvincePermits

private def verified : Context := ⟨fun _ => True⟩

example : recognizedOutOfProvinceAuthorization verified True True := by
  simp [recognizedOutOfProvinceAuthorization, verified]
example : ¬ recognizedOutOfProvinceAuthorization verified True False := by
  simp [recognizedOutOfProvinceAuthorization]
example : orderExamRequirementMet verified True True True 240 := by
  simp [orderExamRequirementMet, verified]
example : ¬ orderExamRequirementMet verified True True True 241 := by
  simp [orderExamRequirementMet]
example : ¬ initialCommitteeNoticeTimely verified True True True True False 30 := by
  simp [initialCommitteeNoticeTimely]
example : executiveReviewConductedOnTime verified True True 60 15 := by
  simp [executiveReviewConductedOnTime, verified]
example : ¬ executiveReviewConductedOnTime verified True True 60 14 := by
  simp [executiveReviewConductedOnTime]
example : ¬ applicantAppearanceNoticeTimely verified True 4 := by
  simp [applicantAppearanceNoticeTimely]
example : ¬ executiveReviewRequestTimely ⟨fun _ => False⟩ True 30 := by
  simp [executiveReviewRequestTimely]

end QuebecLaw.LandSurveyors.OutOfProvincePermits
