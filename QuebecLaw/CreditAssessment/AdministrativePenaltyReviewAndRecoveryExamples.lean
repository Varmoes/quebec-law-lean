import QuebecLaw.CreditAssessment.AdministrativePenaltyReviewAndRecovery

namespace QuebecLaw.CreditAssessment.AdministrativePenaltyReviewAndRecovery

example : dailyContinuingFailureCount true 3 = 3 := rfl

example : ¬ administrativePenaltyBarredByPriorOffenceNotice True True True False True := by
  simp [administrativePenaltyBarredByPriorOffenceNotice]

example : ¬ ordinaryPenaltyInterestStarted True 30 := by simp [ordinaryPenaltyInterestStarted]

example : ¬ reviewRequestTimely True 31 := by simp [reviewRequestTimely]

example : ¬ tribunalChallengeTimely True True True 61 := by simp [tribunalChallengeTimely]

end QuebecLaw.CreditAssessment.AdministrativePenaltyReviewAndRecovery
