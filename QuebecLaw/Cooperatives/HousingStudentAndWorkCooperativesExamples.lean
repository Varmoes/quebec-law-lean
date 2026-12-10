import QuebecLaw.Cooperatives.HousingStudentAndWorkCooperatives

open QuebecLaw.Cooperatives.HousingStudentAndWorkCooperatives

example : ¬ immovableTransactionNeedsAuthorization True False False False True := by
  simp [immovableTransactionNeedsAuthorization]

example : ¬ immovableAuthorizationApplicationCoreComplete 34 True True True True True := by
  simp [immovableAuthorizationApplicationCoreComplete]

example : studentSharePriceComplies 2 True := by
  simp [studentSharePriceComplies]

example : ¬ studentCooperativeMemberCategoryEligible False False True False := by
  simp [studentCooperativeMemberCategoryEligible]

example : ¬ workTrialPeriodWithinLimit 251 True True := by
  simp [workTrialPeriodWithinLimit]

example : laidOffWorkerLosesMembership True True False := by
  simp [laidOffWorkerLosesMembership]
