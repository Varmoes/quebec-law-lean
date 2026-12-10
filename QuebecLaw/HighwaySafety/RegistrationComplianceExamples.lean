import QuebecLaw.HighwaySafety.RegistrationCompliance

namespace QuebecLaw.HighwaySafety.RegistrationCompliance

example : meetsMinimumExamAndAgeRule 14 True False True := by
  simp [meetsMinimumExamAndAgeRule]

example : ¬ meetsMinimumExamAndAgeRule 15 False True False := by
  simp [meetsMinimumExamAndAgeRule]

example : ¬ minorMeetsConsentRule False False False True := by
  simp [minorMeetsConsentRule]

example : ¬ requiredReportTimingComplies 91 89 := by
  unfold requiredReportTimingComplies
  decide

example : ¬ meetsOrdinaryPostConvictionWait 2 5 6 := by
  unfold meetsOrdinaryPostConvictionWait
  decide

example : ¬ mayAuthorizeRestrictedLicence True False True True True := by
  simp [mayAuthorizeRestrictedLicence]

end QuebecLaw.HighwaySafety.RegistrationCompliance
