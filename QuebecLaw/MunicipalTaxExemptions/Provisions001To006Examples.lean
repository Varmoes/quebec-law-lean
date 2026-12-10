import QuebecLaw.MunicipalTaxExemptions.Provisions001To006

namespace QuebecLaw.MunicipalTaxExemptions.Provisions001To006

example : ¬ wholesaleTaxOrLicenceProhibited 19791221 True True True := by
  simp [wholesaleTaxOrLicenceProhibited, historicallyApplicable]

example : ¬ insuranceAgentTaxProhibited 19791220 False True True := by
  simp [insuranceAgentTaxProhibited, historicallyApplicable]

example : associationLicenceOrBusinessTaxProhibited 19791220 .french True True False True False False := by
  simp [associationLicenceOrBusinessTaxProhibited, historicallyApplicable]

example : ¬ associationLicenceOrBusinessTaxProhibited 19791220 .english True True False True False False := by
  simp [associationLicenceOrBusinessTaxProhibited, historicallyApplicable]

example : workerNonresidenceLevyProhibited 19791220 5000 True True True := by
  simp [workerNonresidenceLevyProhibited, historicallyApplicable]

example : similarEstablishmentsRateWithinCaps 19791220 True True 20000 30000 := by
  simp [similarEstablishmentsRateWithinCaps, historicallyApplicable]

example : ¬ similarEstablishmentsRateWithinCaps 19791220 True True 40000 50001 := by
  simp [similarEstablishmentsRateWithinCaps, historicallyApplicable]

example : ¬ outsidePrincipalPlaceRateWithinCaps 19791220 True True True 5000 10001 := by
  simp [outsidePrincipalPlaceRateWithinCaps, historicallyApplicable]

end QuebecLaw.MunicipalTaxExemptions.Provisions001To006
