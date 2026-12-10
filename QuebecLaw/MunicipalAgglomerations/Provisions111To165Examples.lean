import QuebecLaw.MunicipalAgglomerations.Provisions111To165

namespace QuebecLaw.MunicipalAgglomerations.Provisions111To165

example : ¬ agglomerationObjectionTimely 31 True := by
  simp [agglomerationObjectionTimely]

example : adaptedFiscalPotentialEqualsStatutorySum 265 100 100 := by
  simp [adaptedFiscalPotentialEqualsStatutorySum]

example : ¬ longueuilWaterPurificationExclusiveJurisdictionApplies True := by
  simp [longueuilWaterPurificationExclusiveJurisdictionApplies]

example : quebecAuthenticatedBylawCopyRequired "22" := by
  simp [quebecAuthenticatedBylawCopyRequired]

example : ¬ longueuilAuthenticatedBylawCopyRequired "22" := by
  simp [longueuilAuthenticatedBylawCopyRequired]

example : ¬ agglomerationActDelegationPermitted True True True True := by
  simp [agglomerationActDelegationPermitted]

end QuebecLaw.MunicipalAgglomerations.Provisions111To165
