import QuebecLaw.DepositProtection.ProtectedFinancialContractsOriginal

open QuebecLaw.DepositProtection.ProtectedFinancialContractsOriginal

example : financialGuarantee True False True := by
  simp [financialGuarantee]

example : ¬ eligibleAcquirer True True True True True True True := by
  simp [eligibleAcquirer]

example : ¬ measureWithinSection5CarveOut True True True True True := by
  simp [measureWithinSection5CarveOut]

example : ¬ measureAvailableAfterCutoff True True True True := by
  simp [measureAvailableAfterCutoff]

example : earlierAvailability 12 9 = 9 := rfl

example : ¬ transferComplies True False False True True := by
  simp [transferComplies]

example : transitionalReadingApplies 20190612 := by
  simp [transitionalReadingApplies]

example : ¬ transitionalReadingApplies 20190613 := by
  simp [transitionalReadingApplies]
