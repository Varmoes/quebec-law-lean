import QuebecLaw.HealthInformation.AccessRequestsAndResearch

namespace QuebecLaw.HealthInformation.AccessRequestsAndResearch

example : geneticRelativeAccess True True True True := by simp [geneticRelativeAccess]
example : ¬ deceasedMinorAccess 13 True True True := by simp [deceasedMinorAccess]
example : ¬ responseCompliant True 31 := by simp [responseCompliant]
example : ¬ professionalProviderAccess 20241130 True True False := by
  simp [professionalProviderAccess]
example : ¬ providerRestrictionGate True True True False := by simp [providerRestrictionGate]
example : ¬ researchAuthorizationCriteriaMet True True True True False := by
  simp [researchAuthorizationCriteriaMet]
example : ¬ accessCentreResearchRouteAvailable True True True True True True := by
  simp [accessCentreResearchRouteAvailable]
example : ¬ accessCentreUseCompliant True True True False := by simp [accessCentreUseCompliant]

end QuebecLaw.HealthInformation.AccessRequestsAndResearch
