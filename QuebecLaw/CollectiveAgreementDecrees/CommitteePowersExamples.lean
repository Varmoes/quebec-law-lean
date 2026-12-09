import QuebecLaw.CollectiveAgreementDecrees.CommitteePowers

namespace QuebecLaw.CollectiveAgreementDecrees.CommitteePowers

example : wageViolationRecovery 150 100 10 := by unfold wageViolationRecovery; decide
example : mayContinueEmployeeSuit True 15 := ⟨trivial, by decide⟩
example : ¬ mayContinueEmployeeSuit True 14 :=
  fun continuing => (by decide : ¬ 15 ≤ 14) continuing.2
example : withinHalfPercent 400 2 := by unfold withinHalfPercent; decide
example : ¬ withinHalfPercent 400 3 := by unfold withinHalfPercent; decide
example : ¬ trainingMutualLevyAuthorized True True True 400 2 :=
  fun authorized => authorized.2.2.1 trivial
example : compliantRecordAccess True False False := ⟨trivial, id⟩
example : ¬ compliantRecordAccess True True False := fun access => access.2 trivial

end QuebecLaw.CollectiveAgreementDecrees.CommitteePowers
