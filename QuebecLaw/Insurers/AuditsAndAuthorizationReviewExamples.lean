import QuebecLaw.Insurers.AuditsAndAuthorizationReview

namespace QuebecLaw.Insurers.AuditsAndAuthorizationReview

example : declarationContact true = .reciprocalUnionRepresentative := by decide
example : ¬ dismissalNoticeComplies 9 True True False := by simp [dismissalNoticeComplies]
example : ¬ financialSituationReportRequired .auditor True False False := by
  simp [financialSituationReportRequired]
example : foreignInsurerAuditScope true = .canadaWideActivities := by decide
example : requiredAppraisalTarget true = .propertyGuaranteeingLoan := by decide
example : ¬ groupControlSubjectToSemiannualNotice True True True False := by
  simp [groupControlSubjectToSemiannualNotice]
example : groupControlSubjectToSemiannualNotice True False True True := by
  simp [groupControlSubjectToSemiannualNotice]
example : ¬ ownInitiativeReviewOutcomeComplies .removeConditionsOrRestrictions True True := by
  simp [ownInitiativeReviewOutcomeComplies]
example : operationNoticeRequiresReview .mutualCompanyWithdrawsFromFederation True False False True :=
  by simp [operationNoticeRequiresReview]
example : ¬ operationNoticeRequiresReview .ceasesControl True True False False := by
  simp [operationNoticeRequiresReview]

end QuebecLaw.Insurers.AuditsAndAuthorizationReview
