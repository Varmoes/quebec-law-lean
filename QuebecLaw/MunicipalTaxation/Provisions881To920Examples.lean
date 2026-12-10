import QuebecLaw.MunicipalTaxation.Provisions881To920

namespace QuebecLaw.MunicipalTaxation.Provisions881To920

example : ¬ historicLavalLoanChargeApplies True True True 1980 := by
  simp [historicLavalLoanChargeApplies]

example : ¬ ordinaryMunicipalFiscalEffectApplies 1979 False := by
  simp [ordinaryMunicipalFiscalEffectApplies]

example : historicalExcessReductionFraction 1982 = some (1, 3) := by decide
example : historicalExcessReductionFraction 1985 = none := by decide
example : historicalTransportExpenseShare 300 20 60 = some (6000, 60) := by decide
example : historicalTransportExpenseShare 300 0 0 = none := by decide

example : ¬ historicalAssessmentActValidationApplies True True True True := by
  simp [historicalAssessmentActValidationApplies]

end QuebecLaw.MunicipalTaxation.Provisions881To920
