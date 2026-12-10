import QuebecLaw.Cooperatives.BoardEligibilityAndDecisions

namespace QuebecLaw.Cooperatives.BoardEligibilityAndDecisions

example : ¬ specialCategoryPositionsWithinCap 2 5 := by simp [specialCategoryPositionsWithinCap]
example : ¬ directorTermLengthComplies 3 False := by simp [directorTermLengthComplies]
example : directorResignationEffectiveDate 20261210 (some 20261214) = 20261214 := by decide
example : borrowingOrSecurityAuthorizationComplies 9 6 True := by
  simp [borrowingOrSecurityAuthorizationComplies]
example : ¬ outsideOrdinaryCourseDispositionAuthorizationComplies 9 6 True := by
  simp [outsideOrdinaryCourseDispositionAuthorizationComplies]
example : ¬ directorNoticeWaived False True True := by simp [directorNoticeWaived]
example : ¬ presentDirectorDeemedToAcquiesce True True False := by
  simp [presentDirectorDeemedToAcquiesce]
example : employeeDirectorAttendancePayment 80 100 = 0 := by decide
example : ¬ owesCivilDamages True True True := by simp [owesCivilDamages]

end QuebecLaw.Cooperatives.BoardEligibilityAndDecisions
