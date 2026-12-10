import QuebecLaw.AutomobileInsurance.IncomeReplacement

namespace QuebecLaw.AutomobileInsurance.IncomeReplacement

example : temporaryWorkerGrossBasis (.selfEmployed 100 150) 30 = 180 := by decide
example : ¬ temporaryWorkerDeterminationRequired 180 False := by
  simp [temporaryWorkerDeterminationRequired]
example : ¬ unemployedDeterminationRequired 181 True := by
  simp [unemployedDeterminationRequired, temporaryWorkerDeterminationRequired]
example : unemployedIndemnityEligible 180 True False True := by
  simp [unemployedIndemnityEligible, withinFirst180Days]
example : nonCumulativeIndemnity 100 150 = 150 := by decide
example : olderStudentDelayAmountDollars .postSecondary 3 = 11000 := by decide
example : youngerStudentDelayAmountDollars .elementary 2 = 6000 := by decide
example : earlyEndStudyPaymentPeriod 5 4 6 := by simp [earlyEndStudyPaymentPeriod]
example : resumptionIncomeReplacementPeriod 6 4 6 := by
  simp [resumptionIncomeReplacementPeriod]
example : schoolYearStartAndEnd 2025 = ((2025, 7, 1), (2026, 6, 30)) := by rfl

end QuebecLaw.AutomobileInsurance.IncomeReplacement
