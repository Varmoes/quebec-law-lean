import QuebecLaw.DepositProtection.AuditsAndAuthorizationReview

namespace QuebecLaw.DepositProtection.AuditsAndAuthorizationReview

example : auditorQualified False False False True True := by simp [auditorQualified]
example : ¬ auditorQualified False False True True True := by simp [auditorQualified]

example : ¬ auditorDismissalNoticeComplies 9 True True False := by
  simp [auditorDismissalNoticeComplies]

example : appraisalSubject true = .propertyGuaranteeingLoan := by decide

example : ¬ ownInitiativeReviewOutcomeComplies .removeConditionsOrRestrictions True True := by
  simp [ownInitiativeReviewOutcomeComplies]

example : ¬ operationNoticeTriggersReview .acquisitionOfAssets True False True := by
  simp [operationNoticeTriggersReview]

example : operationNoticeTriggersReview .nameChanges True False False := by
  simp [operationNoticeTriggersReview]

example : variationDeemedNotSignificant 5 100 := by simp [variationDeemedNotSignificant]
example : ¬ variationDeemedNotSignificant 6 100 := by simp [variationDeemedNotSignificant]

end QuebecLaw.DepositProtection.AuditsAndAuthorizationReview
