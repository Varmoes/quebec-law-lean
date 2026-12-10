import QuebecLaw.CreditAssessment.InformationSecurityRegulation

namespace QuebecLaw.CreditAssessment.InformationSecurityRegulation

example : regulationApplies False False False False True := by
  simp [regulationApplies]

example : ¬ monitoringDesignationComplies True True False True := by
  simp [monitoringDesignationComplies]

example : initialNoticeRequired False False True := by
  simp [initialNoticeRequired]

example : ¬ initialNoticeTimely 25 := by
  simp [initialNoticeTimely]

example : ¬ followUpTimingComplies 4 False := by
  simp [followUpTimingComplies]

example : section12PenaltyDollars true = 250 := rfl

example : section13PenaltyDollars false = 2500 := rfl

example : commencementDateYYYYMMDD = 20250423 := rfl

end QuebecLaw.CreditAssessment.InformationSecurityRegulation
