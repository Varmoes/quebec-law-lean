import QuebecLaw.ProfessionalCode.FranceSocialWorkerPermits

namespace QuebecLaw.ProfessionalCode.FranceSocialWorkerPermits

example : rulesForApplication 20230719 false = .former := by decide
example : rulesForApplication 20230719 true = .currentWithAdaptations := by decide
example : rulesForApplication 20230720 false = .current := by decide

example : initialDecisionConforms 90 true True True False False := by
  simp [initialDecisionConforms]

example : ¬ initialDecisionConforms 61 false True True False False := by
  simp [initialDecisionConforms]

example : ¬ reviewNoticeConforms 14 True True := by
  simp [reviewNoticeConforms]

example : ¬ finalReviewDeliveryConforms 31 True := by
  simp [finalReviewDeliveryConforms]

example :
    (Application.mk True True True 17 True True True True True True True
      False False False False True).meetsSelectedConditions := by
  simp [Application.meetsSelectedConditions]

example :
    ¬ (Application.mk True True True 17 True True True True True True True
      True False False False True).meetsSelectedConditions := by
  simp [Application.meetsSelectedConditions]

end QuebecLaw.ProfessionalCode.FranceSocialWorkerPermits
