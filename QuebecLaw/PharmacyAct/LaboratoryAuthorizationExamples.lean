import QuebecLaw.PharmacyAct.LaboratoryAuthorization

namespace QuebecLaw.PharmacyAct.LaboratoryAuthorization

example : authorizationScope True 20210124 True True False True False "S-5" := by
  simp [authorizationScope, historicalRegulationApplies]

example : ¬ authorizationScope True 20210125 True True False True False "S-5" := by
  simp [authorizationScope, historicalRegulationApplies]

example : ¬ advanceAvailabilityRequirement True 20210124 True True := by
  simp [advanceAvailabilityRequirement]

example : ¬ documentationRequirement True 20210124 True False := by
  simp [documentationRequirement]

example : ¬ historicalAuthorizationGate True 20210124 True True True False False
    False True False "S-4.2" := by
  simp [historicalAuthorizationGate, councilMembershipRequirement, historicalRegulationApplies]

end QuebecLaw.PharmacyAct.LaboratoryAuthorization
