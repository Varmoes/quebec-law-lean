import QuebecLaw.AccessAndPrivacy.CommissionReportingAndReviewApplications

namespace QuebecLaw.AccessAndPrivacy.CommissionReportingAndReviewApplications

example : recommendationResponseAvailable133 true true true false .notifyGovernment = true :=
  by decide
example : recommendationResponseAvailable133 true true true false .specialReportToNationalAssembly =
    false := by decide
example : designatedCommitteeStudyTimely134 60 = true := by decide
example : designatedCommitteeStudyTimely134 61 = false := by decide
example : exclusiveCommissionJurisdiction134_2 .privateSectorPrivacyDisagreement = true := by decide
example : adjudicativeInquiryAuthority134_3 true true .powerToOrderImprisonment = false := by decide
example : listedRequesterReviewGround135 .french (.denialWholeOrPart false) = false := by decide
example : listedRequesterReviewGround135 .english (.denialWholeOrPart false) = true := by decide
example : reviewDeadlineSatisfied135 31 true = true := by decide
example : thirdPartyReviewAvailable136 true true 16 = false := by decide
example : accessDecisionSuspended136 true true false = false := by decide
example : accessDecisionSuspended136 true false false = true := by decide
example : collectiveReviewNoticeComplete137 [true, false] = false := by decide
example : reviewNoticesSufficient137 true true false = false := by decide

end QuebecLaw.AccessAndPrivacy.CommissionReportingAndReviewApplications
