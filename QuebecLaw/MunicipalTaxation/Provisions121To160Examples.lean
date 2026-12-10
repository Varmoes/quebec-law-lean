import QuebecLaw.MunicipalTaxation.Provisions121To160

namespace QuebecLaw.MunicipalTaxation.Provisions121To160

example : ¬ IndividualAssessmentDocumentAccess79 True True True False := by
  simp [IndividualAssessmentDocumentAccess79]
example : ¬ MayDiscloseMultiOccupantDocument79_1 True True True False False := by
  simp [MayDiscloseMultiOccupantDocument79_1]
example : MayDiscloseMultiOccupantDocument79_1 True True True False True := by
  simp [MayDiscloseMultiOccupantDocument79_1]
example : ¬ GovernmentPaymentExtract80_2 True True 31 := by simp [GovernmentPaymentExtract80_2]
example : AcceleratedNoticeRequired81 True False 3000000 := by simp [AcceleratedNoticeRequired81]
example : ¬ AcceleratedNoticeRequired81 True True 3000000 := by simp [AcceleratedNoticeRequired81]
example : ¬ DelayedBudgetNotice83 True 60 := by simp [DelayedBudgetNotice83]

end QuebecLaw.MunicipalTaxation.Provisions121To160
