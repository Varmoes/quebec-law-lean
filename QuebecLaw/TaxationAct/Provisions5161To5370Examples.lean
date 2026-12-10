import QuebecLaw.TaxationAct.Provisions5161To5370

namespace QuebecLaw.TaxationAct.Provisions5161To5370

example : charityQuotaDayProration True 365 30000 30000 := by
  unfold charityQuotaDayProration
  decide

example : charityDisbursementExcessYearWindow True 2026 2031 := by
  unfold charityDisbursementExcessYearWindow
  decide

example : ¬ charityDisbursementExcessYearWindow True 2026 2032 := by
  unfold charityDisbursementExcessYearWindow
  decide

example : informationReturnDeadlineMuseum True True True 6 := by
  unfold informationReturnDeadlineMuseum
  decide

example : ¬ informationReturnDeadlineMuseum True True True 7 := by
  unfold informationReturnDeadlineMuseum
  decide

example : digitalNoticeAssessmentSendingDeeming True True True 100 100 100 := by
  unfold digitalNoticeAssessmentSendingDeeming
  decide

example : ¬ digitalNoticeAssessmentSendingDeeming True True True 100 99 100 := by
  unfold digitalNoticeAssessmentSendingDeeming
  decide

example : farmingFishingInstalmentAmount True True 6000 4000 := by
  unfold farmingFishingInstalmentAmount
  decide

example : ¬ noInstalmentsOnOrAfterDeath True 15 15 True := by
  unfold noInstalmentsOnOrAfterDeath
  decide

example : ¬ individualInstalmentThreshold False 1800 := by
  unfold individualInstalmentThreshold
  decide

end QuebecLaw.TaxationAct.Provisions5161To5370
