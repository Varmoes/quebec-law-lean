import QuebecLaw.PrivacyRegulations.CommissionReviewHearings

namespace QuebecLaw.PrivacyRegulations.CommissionReviewHearings

example : ¬ originalRulesApply True 19841012 := by
  unfold originalRulesApply
  decide

example : ¬ originalRulesApply False 19841013 := by
  unfold originalRulesApply
  decide

example : originalHearingNoticeConforms True True True 10 := by
  unfold originalHearingNoticeConforms
  decide

example : ¬ originalHearingNoticeConforms True True True 9 := by
  unfold originalHearingNoticeConforms
  decide

example : ¬ frenchTextDiscretionaryInCameraOrderAuthorized True True False := by
  unfold frenchTextDiscretionaryInCameraOrderAuthorized
  decide

example : privacyHearingMustBeClosed True True True := by
  unfold privacyHearingMustBeClosed
  decide

example : ¬ restrictedDocumentExaminationAuthorized True True True False True := by
  unfold restrictedDocumentExaminationAuthorized
  decide

end QuebecLaw.PrivacyRegulations.CommissionReviewHearings
