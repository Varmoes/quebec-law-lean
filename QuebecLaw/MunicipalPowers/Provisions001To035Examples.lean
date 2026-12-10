import QuebecLaw.MunicipalPowers.Provisions001To035

namespace QuebecLaw.MunicipalPowers.Provisions001To035

example : ¬ MunicipalPowersActApplies True True := by
  simp [MunicipalPowersActApplies]

example : ¬ CooperativeLocalFacilityMayBeEstablishedOrOperated True True False False := by
  simp [CooperativeLocalFacilityMayBeEstablishedOrOperated]

example : ¬ MunicipalRenewableEnterpriseOperationPermitted True True True True False := by
  simp [MunicipalRenewableEnterpriseOperationPermitted]

example : MunicipalRenewableInvestmentCapSatisfied 40 60 100 := by
  simp [MunicipalRenewableInvestmentCapSatisfied]

example : ¬ MunicipalWaterworksOperationContractConditions True True True 26 := by
  simp [MunicipalWaterworksOperationContractConditions]

end QuebecLaw.MunicipalPowers.Provisions001To035
