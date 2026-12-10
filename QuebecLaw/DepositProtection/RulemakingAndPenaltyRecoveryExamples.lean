import QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery

namespace QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery

example : regulationApprovalBody true = .government := by decide
example : informationPenaltyAmount .other = 1000 := by decide
example : ¬ regulatoryPenaltyWithinCap .naturalPerson 2001 := by simp [regulatoryPenaltyWithinCap,
  authorityOrderPenaltyAmount]
example : ¬ penaltyBarredByPriorStatementOfOffence True True False True := by
  simp [penaltyBarredByPriorStatementOfOffence]
example : ¬ tribunalContestationTimely 60 False True := by simp [tribunalContestationTimely]
example : ¬ directorOrOfficerSolidarilyLiable True True True := by
  simp [directorOrOfficerSolidarilyLiable]
example : ¬ recoveryCertificateMayIssue .finalTribunalConfirmation True True False 29 := by
  simp [recoveryCertificateMayIssue]
example : recoveryCertificateMayIssue .reviewDeadline True False True 0 := by
  simp [recoveryCertificateMayIssue]
example : specificOffenceFineRange .other = (7500, 200000) := by decide

end QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery
