import QuebecLaw.HistoricalPublicInfrastructure.Provisions001To009

namespace QuebecLaw.HistoricalPublicInfrastructure.Provisions001To009

example : draftCapitalBudgetSubmissionTimely True 20121201 1201 := by
  simp [draftCapitalBudgetSubmissionTimely, historicalScope]

example : ¬ draftCapitalBudgetSubmissionTimely True 20121202 1202 := by
  simp [draftCapitalBudgetSubmissionTimely, historicalScope]

example : ¬ draftCapitalBudgetSubmissionTimely True 20131113 1113 := by
  simp [draftCapitalBudgetSubmissionTimely, historicalScope]

example : maintenanceDeficitRedistributionRequired True 20121201 59 1000 := by
  simp [maintenanceDeficitRedistributionRequired, historicalScope]

example : ¬ maintenanceDeficitRedistributionRequired True 20121201 60 1000 := by
  simp [maintenanceDeficitRedistributionRequired, historicalScope]

end QuebecLaw.HistoricalPublicInfrastructure.Provisions001To009
