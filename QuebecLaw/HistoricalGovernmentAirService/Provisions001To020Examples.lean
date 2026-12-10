import QuebecLaw.HistoricalGovernmentAirService.Provisions001To020

namespace QuebecLaw.HistoricalGovernmentAirService.Provisions001To020

private def verified : HistoricalContext := ⟨fun _ => True⟩

example : ¬ governmentFundUseDesignationRequirementMet verified False True := by
  simp [governmentFundUseDesignationRequirementMet]
example : ¬ creditBelongsToFund verified .goodsOrServicesRevenue True True := by
  simp [creditBelongsToFund]
example : ¬ fundCommitmentsComply verified True True 101 50 100 := by
  simp [fundCommitmentsComply]
example : advanceToConsolidatedFundAuthorized verified True True True True := by
  simp [advanceToConsolidatedFundAuthorized, verified]
example : ¬ advanceToConsolidatedFundAuthorized verified True False True True := by
  simp [advanceToConsolidatedFundAuthorized]
example : financialAdministrationRuleAppliesWithAdaptations verified (.section 28) := by
  simp [financialAdministrationRuleAppliesWithAdaptations, referenceListed, verified]
example : ¬ financialAdministrationRuleAppliesWithAdaptations verified (.section 29) := by
  simp [financialAdministrationRuleAppliesWithAdaptations, referenceListed]
example : ¬ fundEstablishedWithinDesignatedDepartment ⟨fun _ => False⟩ True := by
  simp [fundEstablishedWithinDesignatedDepartment]

end QuebecLaw.HistoricalGovernmentAirService.Provisions001To020
