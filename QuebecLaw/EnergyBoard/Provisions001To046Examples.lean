import QuebecLaw.EnergyBoard.Provisions001To046

open QuebecLaw.EnergyBoard.Provisions001To046

example : ¬ stateEntityBound (archivedEditionApplies False) True False False := by
  simp [stateEntityBound, archivedEditionApplies]

example : ¬ commissionerConflictProhibited True True True True := by
  simp [commissionerConflictProhibited]

example : ordinaryCommissionerCountComplies 12 := by simp [ordinaryCommissionerCountComplies]
example : ¬ ordinaryCommissionerCountComplies 13 := by simp [ordinaryCommissionerCountComplies]

example : replacementDisposition true true false false = .recommenceWithThree := rfl
example : replacementDisposition false false false true = .substituteAndContinue := rfl
example : replacementDisposition false true false true = .recommenceWithOne := rfl

example : ¬ decisionTimely True False 61 := by simp [decisionTimely]
example : decisionTimely True True 61 := by simp [decisionTimely]

example : ¬ section59DecisionPublicationRequired True True 19980210 := by
  simp [section59DecisionPublicationRequired]

example : ¬ revisionOrRevocationAvailable True False False True True True := by
  simp [revisionOrRevocationAvailable]
