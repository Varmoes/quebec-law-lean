import QuebecLaw.GatineauCharter.Provisions061To120

namespace QuebecLaw.GatineauCharter.Provisions061To120

example : ¬ sectorServiceCentreRequired True True := by simp [sectorServiceCentreRequired]
example : ¬ turnKeyContractOperationPeriodSatisfied 4 := by
  simp [turnKeyContractOperationPeriodSatisfied]
example : dischargeBylawFineCeilingsInDollars true = (50000, 1000000) := by decide
example : ¬ sectorGroupReplacementCapAvailable True True 500 := by
  simp [sectorGroupReplacementCapAvailable]
example : historicalAmalgamationAgreementDateInWindow True 20010614 := by
  simp [historicalAmalgamationAgreementDateInWindow]
example : jointPlanningCommissionBalancedMembership 4 4 := by
  simp [jointPlanningCommissionBalancedMembership]
example : ¬ jointPlanningCommissionQuorumMet 4 8 := by simp [jointPlanningCommissionQuorumMet]

end QuebecLaw.GatineauCharter.Provisions061To120
