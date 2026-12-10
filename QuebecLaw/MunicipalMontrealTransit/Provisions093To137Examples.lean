import QuebecLaw.MunicipalMontrealTransit.Provisions093To137

namespace QuebecLaw.MunicipalMontrealTransit.Provisions093To137

example : ¬ historicalMunicipalCarrierContractAuthorized False True True True True True := by
  simp [historicalMunicipalCarrierContractAuthorized]

example : ¬ historicalMunicipalCarrierContractAuthorized True True True True True False := by
  simp [historicalMunicipalCarrierContractAuthorized]

example : ¬ historicalSchoolCarrierEquipmentRuleComplies True True False := by
  simp [historicalSchoolCarrierEquipmentRuleComplies]

example : historicalSection95DisappliedForSignedContract True True True := by
  simp [historicalSection95DisappliedForSignedContract]

example : historicalTransitActMinisterAssignment True 10 False True := by
  simp [historicalTransitActMinisterAssignment]

example : historicalTransitContractProvisionsEffectiveFrom = 19831116 := by decide

end QuebecLaw.MunicipalMontrealTransit.Provisions093To137
