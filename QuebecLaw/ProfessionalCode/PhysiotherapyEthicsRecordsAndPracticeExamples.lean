import QuebecLaw.ProfessionalCode.PhysiotherapyEthicsRecordsAndPractice

namespace QuebecLaw.ProfessionalCode.PhysiotherapyEthicsRecordsAndPractice

example : ¬ groupPrivacyComplies True True False := by
  simp [groupPrivacyComplies]

example : accessResponseComplies True True 30 := by
  simp [accessResponseComplies]

example : ¬ commentsHandlingComplies True True True True 31 := by
  simp [commentsHandlingComplies]

example : ¬ billingPracticeComplies True True True True True := by
  simp [billingPracticeComplies]

example : ¬ participantConsentComplies True True True True False True True := by
  simp [participantConsentComplies]

example : ¬ publicContentPermitted False False False False False False True := by
  simp [publicContentPermitted]

example : advertisedPriceComplies True True 90 := by
  simp [advertisedPriceComplies]

example : ¬ investigationContactComplies True True False := by
  simp [investigationContactComplies]

end QuebecLaw.ProfessionalCode.PhysiotherapyEthicsRecordsAndPractice
