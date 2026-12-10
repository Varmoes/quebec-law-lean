import QuebecLaw.ConsumerProtection.OversightAndPermits

namespace QuebecLaw.ConsumerProtection.OversightAndPermits

example : ¬ reserveDepositComplies True True 101 50 := by simp [reserveDepositComplies]

example : ¬ directorSolidaryLiabilityApplies True True True True := by
  simp [directorSolidaryLiabilityApplies]

example : ¬ trustCompanyDisbursementComplies True False := by
  simp [trustCompanyDisbursementComplies]

example : ¬ adverseReportingProhibited False True True True := by
  simp [adverseReportingProhibited]

end QuebecLaw.ConsumerProtection.OversightAndPermits
