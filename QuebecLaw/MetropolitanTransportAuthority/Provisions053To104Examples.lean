import QuebecLaw.MetropolitanTransportAuthority.Provisions053To104

namespace QuebecLaw.MetropolitanTransportAuthority.Provisions053To104

example : ¬ authorityBoardQuorumMet 4 8 True := by simp [authorityBoardQuorumMet]
example : authorityBoardQuorumMet 5 8 True := by simp [authorityBoardQuorumMet]
example : standardizedValueContributionInCentsFraction 3000 = (3000, 100) := by decide
example : ¬ authorityLoanApprovalGate True True False False := by simp [authorityLoanApprovalGate]
example : authorityLoanApprovalGate True True False True := by simp [authorityLoanApprovalGate]
example : ¬ transportDuesWorkThresholdInSnapshot 954496 := by
  simp [transportDuesWorkThresholdInSnapshot]
example : transportDuesWorkThresholdInSnapshot 954497 := by
  simp [transportDuesWorkThresholdInSnapshot]

end QuebecLaw.MetropolitanTransportAuthority.Provisions053To104
