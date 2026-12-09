import QuebecLaw.ProfessionalCode.OrderContributionAndHistoricalDirectorAllowances

namespace QuebecLaw.ProfessionalCode.OrderContributionAndHistoricalDirectorAllowances

example : contributionCents 2026 2027 = some 3760 := by decide
example : contributionCents 2027 2028 = none := by decide
example : meetingRateCents 210 = 5000 := by decide
example : meetingRateCents 211 = 10000 := by decide
example : telephoneRateCents 3 = 5000 := by decide
example : ¬ historicalAllowanceApplies True 20120101 := by simp [historicalAllowanceApplies]
example : ¬ travelReimbursementApplies True True False := by simp [travelReimbursementApplies]

end QuebecLaw.ProfessionalCode.OrderContributionAndHistoricalDirectorAllowances
