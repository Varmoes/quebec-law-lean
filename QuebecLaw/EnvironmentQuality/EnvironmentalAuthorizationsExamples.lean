import QuebecLaw.EnvironmentQuality.EnvironmentalAuthorizations

namespace QuebecLaw.EnvironmentQuality.EnvironmentalAuthorizations

example : ¬ InjunctionSubdivisionExclusionApplies True True := by
  simp [InjunctionSubdivisionExclusionApplies]

example : ContaminantReleaseProhibited True False False True := by
  simp [ContaminantReleaseProhibited]

example : ¬ DifferentAuthorizationStandardsProceduralGate True True True 14 := by
  simp [DifferentAuthorizationStandardsProceduralGate]

example : AuthorizationTransferDeemedComplete True True True True := by
  simp [AuthorizationTransferDeemedComplete]

end QuebecLaw.EnvironmentQuality.EnvironmentalAuthorizations
