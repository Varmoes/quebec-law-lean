import QuebecLaw.LandSurvey.Provisions001To022

namespace QuebecLaw.LandSurvey.Provisions001To022

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : originalTownshipLineControls verified True True := by
  simp [originalTownshipLineControls, verified]
example : ¬ originalTownshipLineControls unverified True True := by
  simp [originalTownshipLineControls, unverified]
example : ¬ outerOrCentralLineMayBeReestablished verified True False True := by
  simp [outerOrCentralLineMayBeReestablished]
example : ¬ customaryDelimitationContinues verified True True True True := by
  simp [customaryDelimitationContinues]
example : municipalityMayPetitionForConcessionSurvey verified True True True := by
  simp [municipalityMayPetitionForConcessionSurvey, verified]
example : boundaryMarkerSurveyApplicationAvailable verified True True 5 10 := by
  simp [boundaryMarkerSurveyApplicationAvailable, verified]
example : ¬ boundaryMarkerSurveyApplicationAvailable verified True True 4 10 := by
  simp [boundaryMarkerSurveyApplicationAvailable]
example : ¬ surveyExpensePaymentAuthorized verified True True False := by
  simp [surveyExpensePaymentAuthorized]

end QuebecLaw.LandSurvey.Provisions001To022
