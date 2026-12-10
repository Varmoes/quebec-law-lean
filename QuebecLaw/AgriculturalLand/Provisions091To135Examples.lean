import QuebecLaw.AgriculturalLand.Provisions091To135

open QuebecLaw.AgriculturalLand.Provisions091To135

example : ¬ unauthorizedAgriculturalZoneActProhibited True True True := by
  simp [unauthorizedAgriculturalZoneActProhibited]

example : ¬ zoningAdmissibilityGate False True True False := by
  simp [zoningAdmissibilityGate]

example : ¬ individualApplicationMayBeSuspended 37 True True := by
  simp [individualApplicationMayBeSuspended]

example : observationPeriodDays true = 45 := rfl

example : ¬ unexpectedAdverseDecisionNoticeComplies 9 True := by
  simp [unexpectedAdverseDecisionNoticeComplies]

example : ¬ authorizationLapses True False True := by
  simp [authorizationLapses]
