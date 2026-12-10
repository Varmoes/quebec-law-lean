import QuebecLaw.EnvironmentMinistry.Provisions001To057

namespace QuebecLaw.EnvironmentMinistry.Provisions001To057

example : ¬ deputyDelegationValid False True True True := by simp [deputyDelegationValid]
example : ¬ facsimileSignatureAllowed True False := by simp [facsimileSignatureAllowed]
example : ministerCanImplementAtDistributorExpense True True 30 := by
  simp [ministerCanImplementAtDistributorExpense]
example : ¬ ministerCanImplementAtDistributorExpense True True 29 := by
  simp [ministerCanImplementAtDistributorExpense]
example : distributorLatePenaltyWithinCap 1000 150 := by simp [distributorLatePenaltyWithinCap]
example : ¬ distributorLatePenaltyWithinCap 1000 151 := by simp [distributorLatePenaltyWithinCap]
example : ¬ programManagementDelegationGate True True False := by
  simp [programManagementDelegationGate]
example : ¬ committeeQuorum 12 6 := by simp [committeeQuorum]
example : committeeQuorum 12 7 := by simp [committeeQuorum]
example : ¬ mobilityAllocationPower True True True := by simp [mobilityAllocationPower]

end QuebecLaw.EnvironmentMinistry.Provisions001To057
