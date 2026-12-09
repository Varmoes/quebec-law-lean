import QuebecLaw.CourtBailiffs.BailiffTrustAccountsAndIndemnity

namespace QuebecLaw.CourtBailiffs.BailiffTrustAccountsAndIndemnity

example : municipalExceptionFrench True True := by simp [municipalExceptionFrench]

example : ¬ municipalExceptionEnglish True True False := by simp [municipalExceptionEnglish]

example : ¬ generalDepositDutyComplies True False False False True True := by
  simp [generalDepositDutyComplies]

example : ¬ indemnityLimitComplies 25001 := by simp [indemnityLimitComplies]

example : indemnityProRataComplies 50000 10000 25000 5000 := by
  simp [indemnityProRataComplies]

end QuebecLaw.CourtBailiffs.BailiffTrustAccountsAndIndemnity
