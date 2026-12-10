import QuebecLaw.MetropolitanTransitNetwork.Provisions055To107

namespace QuebecLaw.MetropolitanTransitNetwork.Provisions055To107

example : ¬ NetworkBudgetBalancedExpenditureCeilingSatisfied 99 100 := by
  simp [NetworkBudgetBalancedExpenditureCeilingSatisfied]

example : NetworkSuretyMinisterialAuthorizationRequired 100000 := by
  simp [NetworkSuretyMinisterialAuthorizationRequired]

example : ¬ NetworkMunicipalContributionTerritorialGate True True True False := by
  simp [NetworkMunicipalContributionTerritorialGate]

example : networkBylawOffenceFineCeilingDollars false true = 2000 := rfl

end QuebecLaw.MetropolitanTransitNetwork.Provisions055To107
