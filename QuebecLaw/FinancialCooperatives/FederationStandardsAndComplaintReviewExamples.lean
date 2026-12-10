import QuebecLaw.FinancialCooperatives.FederationStandardsAndComplaintReview

namespace QuebecLaw.FinancialCooperatives.FederationStandardsAndComplaintReview

example : federationContractBindsCreditUnion True False True := by
  simp [federationContractBindsCreditUnion]
example : approvalExpresslyRequiredBySection369 .section135FinancialReportContents = true := by decide
example : approvalExpresslyRequiredBySection369 .investments = false := by decide
example : ¬ memberSuspensionOrExpulsionPermitted True False True True True False := by
  simp [memberSuspensionOrExpulsionPermitted]
example : ¬ specialServiceAssessmentPermitted False True := by
  simp [specialServiceAssessmentPermitted]
example : ¬ complaintReceiptNoticeComplies 11 True True True := by
  simp [complaintReceiptNoticeComplies]
example : federationMustTransmitComplaintForReview True True True := by
  simp [federationMustTransmitComplaintForReview]

end QuebecLaw.FinancialCooperatives.FederationStandardsAndComplaintReview
