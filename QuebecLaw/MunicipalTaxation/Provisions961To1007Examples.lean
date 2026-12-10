import QuebecLaw.MunicipalTaxation.Provisions961To1007

namespace QuebecLaw.MunicipalTaxation.Provisions961To1007

example : historicalFinalTaxAccountTwoInstalmentOfferRequired True 200 := by
  simp [historicalFinalTaxAccountTwoInstalmentOfferRequired]

example : ¬ historicalMontrealBusinessRentalCapPositiveGate True True 250000 1981 := by
  simp [historicalMontrealBusinessRentalCapPositiveGate]

example : historicalMontrealSection278Fiscal1980ReferenceDate = 19791231 := rfl

example : ¬ historicalGovernmentTransferSupportYears 1983 := by
  simp [historicalGovernmentTransferSupportYears]

end QuebecLaw.MunicipalTaxation.Provisions961To1007
