import QuebecLaw.MontrealCharter.Provisions251To300

namespace QuebecLaw.MontrealCharter.Provisions251To300

example : ¬ boroughServiceBylawPublicNoticeTiming 7 6 := by
  simp [boroughServiceBylawPublicNoticeTiming]
example : partialTerritoryLoanVoterApprovalRequired True True 25 := by
  simp [partialTerritoryLoanVoterApprovalRequired]
example : quarterBudgetAppropriationDeemed True 10 1 := by simp [quarterBudgetAppropriationDeemed]
example : ¬ sectorPropertyBurdenIncreaseWithinDefaultCap 100 106 := by
  simp [sectorPropertyBurdenIncreaseWithinDefaultCap]
example : ¬ sectorGroupReplacementIncreaseCapAvailable True True 500 := by
  simp [sectorGroupReplacementIncreaseCapAvailable]
example : ¬ historicalTransitionCommitteeCompositionSatisfied False True 7 := by
  simp [historicalTransitionCommitteeCompositionSatisfied]

end QuebecLaw.MontrealCharter.Provisions251To300
