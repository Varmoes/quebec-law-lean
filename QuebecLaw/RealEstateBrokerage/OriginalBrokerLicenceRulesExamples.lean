import QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules

namespace QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules

example : ¬ OriginalVersionApplies True 20100430 := by
  simp [OriginalVersionApplies]

example : ¬ BasicBrokerApplicationGate True True True True True 17 := by
  simp [BasicBrokerApplicationGate]

example : RestrictedResidentialProperty True False False 4 := by
  simp [RestrictedResidentialProperty]

example : ¬ RestrictedResidentialProperty True False False 5 := by
  simp [RestrictedResidentialProperty]

example : CommercialLicenceActivityAuthorized True True False False False True := by
  simp [CommercialLicenceActivityAuthorized]

end QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules
