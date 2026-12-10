import QuebecLaw.LegalAid.HistoricalNotarialAgreement

namespace QuebecLaw.LegalAid.HistoricalNotarialAgreement

example : ¬ agreementGovernsMandate False True True False := by simp [agreementGovernsMandate]

example : ¬ agreementGovernsMandate True True True True := by simp [agreementGovernsMandate]

example : ¬ statementTimingComplies True True True True 31 := by simp [statementTimingComplies]

example : overdueInterestApplies True True True True 30 := by simp [overdueInterestApplies]

example : annualInterestRateComplies True 250 400 := by simp [annualInterestRateComplies]

end QuebecLaw.LegalAid.HistoricalNotarialAgreement
