import QuebecLaw.Insurers.FederationMembershipAndFunds

namespace QuebecLaw.Insurers.FederationMembershipAndFunds

example : ¬ mutualAdmissionReviewTimely True 16 := by simp [mutualAdmissionReviewTimely]
example : ¬ expulsionProcedureCompliant True 30 True False := by simp [expulsionProcedureCompliant]
example : federationMeetingVotesCompliant True True 3 10 := by simp [federationMeetingVotesCompliant]
example : ¬ federationMeetingVotesCompliant True True 4 10 := by simp [federationMeetingVotesCompliant]
example : guaranteeRepaymentAmount 100 80 = 80 := by decide
example : ¬ annualShareRedemptionWithinCap 51 90 100 90 := by simp [annualShareRedemptionWithinCap]
example : ¬ segregatedRuleTransposedToControlledFund True 429 := by simp [segregatedRuleTransposedToControlledFund]

end QuebecLaw.Insurers.FederationMembershipAndFunds
