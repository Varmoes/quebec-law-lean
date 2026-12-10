import QuebecLaw.MunicipalHospitalTaxes.Provisions001To007

namespace QuebecLaw.MunicipalHospitalTaxes.Provisions001To007

example : hospitalBedLevyBaseCents True 19781101 2 9000 := by
  simp [hospitalBedLevyBaseCents, historicalScope]

example : receptionBedLevyBaseCents True 19781101 2 5000 := by
  simp [receptionBedLevyBaseCents, historicalScope]

example : ¬ receptionBedLevyBaseCents True 19791221 2 5000 := by
  simp [receptionBedLevyBaseCents, historicalScope]

example : centreLevyWithinRevenueCap True 19781101 5000 50000 := by
  simp [centreLevyWithinRevenueCap, historicalScope]

example : ¬ centreLevyWithinRevenueCap True 19781101 5001 50000 := by
  simp [centreLevyWithinRevenueCap, historicalScope]

end QuebecLaw.MunicipalHospitalTaxes.Provisions001To007
