import QuebecLaw.HistoricalBuildingContractorQualifications.Provisions049To096

namespace QuebecLaw.HistoricalBuildingContractorQualifications.Provisions049To096

example : decisionRevisionRequestTimely True True True True True 30 := by
  simp [decisionRevisionRequestTimely]

example : ¬ boardDecisionAppealTimely True True True 31 := by
  simp [boardDecisionAppealTimely]

example : ¬ ownerBuilderLicenceRequired True True True False := by
  simp [ownerBuilderLicenceRequired]

example : ¬ personalOwnerBuilderExemptionApplies True True False True False := by
  simp [personalOwnerBuilderExemptionApplies]

example : defaultLicenceOffenceFineAllowed True True True false true 2800 := by
  simp [defaultLicenceOffenceFineAllowed]

example : ¬ defaultLicenceOffenceFineAllowed True True True false true 2799 := by
  simp [defaultLicenceOffenceFineAllowed]

example : ¬ ticketCostRegulationInForce True 9 True := by
  simp [ticketCostRegulationInForce]

example : ¬ tradeTransitionLicenceEligibility True True True True True True False := by
  simp [tradeTransitionLicenceEligibility]

example : ¬ historicOwnerBuilderWorkLicenceException False True True := by
  simp [historicOwnerBuilderWorkLicenceException]

end QuebecLaw.HistoricalBuildingContractorQualifications.Provisions049To096
