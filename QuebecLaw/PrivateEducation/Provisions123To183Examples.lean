import QuebecLaw.PrivateEducation.Provisions123To183

namespace QuebecLaw.PrivateEducation.Provisions123To183

example : cancellationRefundTimely ⟨True⟩ True 10 := by
  simp [cancellationRefundTimely]

example : ¬ cancellationRefundTimely ⟨True⟩ True 11 := by
  simp [cancellationRefundTimely]

example : ¬ permitDecisionContestTimely ⟨True⟩ True True True 30 := by
  simp [permitDecisionContestTimely]

example : ¬ designatedPersonMayEnterCoveredDwelling ⟨True⟩ True True True False False := by
  simp [designatedPersonMayEnterCoveredDwelling]

example : commissionQuorumMet ⟨True⟩ 5 9 := by
  simp [commissionQuorumMet]

example : ¬ revocationMayProceedForSection78_1Noncompliance ⟨True⟩ False True True := by
  simp [revocationMayProceedForSection78_1Noncompliance]

end QuebecLaw.PrivateEducation.Provisions123To183
