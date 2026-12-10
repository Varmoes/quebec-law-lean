import QuebecLaw.MunicipalTaxation.Provisions161To200

namespace QuebecLaw.MunicipalTaxation.Provisions161To200

example : assessmentReviewTardyNoticeWindowDays false 3000000 = 120 := rfl

example : assessmentReviewTardyNoticeWindowDays true 3000000 = 60 := rfl

example : ¬ AssessmentReviewIrresistibleForceExtensionSatisfied True True 61 := by
  simp [AssessmentReviewIrresistibleForceExtensionSatisfied]

example : ¬ AssessmentRollAlterationAgreementConditionsSatisfied False True True True := by
  simp [AssessmentRollAlterationAgreementConditionsSatisfied]

end QuebecLaw.MunicipalTaxation.Provisions161To200
