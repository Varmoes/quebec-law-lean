import QuebecLaw.ConsumerProtection.PermitReviewAndRegulations

namespace QuebecLaw.ConsumerProtection.PermitReviewAndRegulations

example : ¬ dealerOrRecyclerPermitSanctionAvailable True True True True := by
  simp [dealerOrRecyclerPermitSanctionAvailable]

example : ¬ adversePermitPriorNoticeComplies True True 9 := by
  simp [adversePermitPriorNoticeComplies]

example : permitRemainsInForcePendingRenewal True False := by
  simp [permitRemainsInForcePendingRenewal]

example : securityPriority false = [.consumerClaim, .fine, .monetaryAdministrativePenalty] := rfl

example : (securityPriority true).length = 5 := rfl

end QuebecLaw.ConsumerProtection.PermitReviewAndRegulations
