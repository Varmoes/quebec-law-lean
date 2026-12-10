import QuebecLaw.Insurers.AuthorizationAndCommercialPractices

namespace QuebecLaw.Insurers.AuthorizationAndCommercialPractices

example : ¬ homeRegulatorCompliant (.outsideQuebecReciprocalUnion True False False False) := by
  simp [homeRegulatorCompliant, HomeRegulatorRoute.compliant]
example : ¬ decisionNotificationCompliant True True .refusal 9 := by
  simp [decisionNotificationCompliant, AuthorizationOutcome.requiresPriorNotice]
example : ¬ thirdPersonPerformanceProhibitionAvailable True True 14 := by
  simp [thirdPersonPerformanceProhibitionAvailable]
example : ¬ complaintReferralCompliant True True true .authority := by
  simp [complaintReferralCompliant, complaintReviewBody]
example : ¬ underwritingContactCompliant False (.distributorRoute True True False) := by
  simp [underwritingContactCompliant, UnderwritingChannel.allowed]

end QuebecLaw.Insurers.AuthorizationAndCommercialPractices
