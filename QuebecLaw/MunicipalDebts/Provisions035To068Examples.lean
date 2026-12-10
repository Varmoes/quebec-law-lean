import QuebecLaw.MunicipalDebts.Provisions035To068

namespace QuebecLaw.MunicipalDebts.Provisions035To068

example : ¬ debentureRegistrationRequestSatisfied True True False := by
  simp [debentureRegistrationRequestSatisfied]
example : sinkingFundInterestRateWithinRange 150 := by simp [sinkingFundInterestRateWithinRange]
example : ¬ sinkingFundInterestRateWithinRange 351 := by simp [sinkingFundInterestRateWithinRange]
example : municipalBondRefinancingCapAndTermSatisfied 50 100 20 := by
  simp [municipalBondRefinancingCapAndTermSatisfied]
example : ¬ municipalBondRefinancingCapAndTermSatisfied 50 100 21 := by
  simp [municipalBondRefinancingCapAndTermSatisfied]
example : creditorConventionEffective True 2 3 := by simp [creditorConventionEffective]

end QuebecLaw.MunicipalDebts.Provisions035To068
