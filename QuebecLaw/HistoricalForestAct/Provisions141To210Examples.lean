import QuebecLaw.HistoricalForestAct.Provisions141To210

namespace QuebecLaw.HistoricalForestAct.Provisions141To210

example : annualActivityReportDueBeforeNovemberFirst True 20121031 1031 := by
  simp [annualActivityReportDueBeforeNovemberFirst, historicalScope]

example : ¬ annualActivityReportDueBeforeNovemberFirst True 20121101 1101 := by
  simp [annualActivityReportDueBeforeNovemberFirst, historicalScope]

example : ¬ ministerMustIssueManagementPermit True 20130401 True True := by
  simp [ministerMustIssueManagementPermit, historicalScope]

example : ¬ ministerMustIssueManagementPermit False 20130331 True True := by
  simp [ministerMustIssueManagementPermit, historicalScope]

example : netTimberDues True 20130331 15 10 50 100 := by
  simp [netTimberDues, historicalScope]

example : ¬ netTimberDues True 20130331 15 10 151 0 := by
  simp [netTimberDues, historicalScope]

example : ¬ ordinaryAgreementExtensionGate True 20130331 True True true 5 := by
  simp [ordinaryAgreementExtensionGate, historicalScope]

example : ¬ activityMayCarryForwardWithoutReapproval True 20130331 True True False := by
  simp [activityMayCarryForwardWithoutReapproval, historicalScope]

end QuebecLaw.HistoricalForestAct.Provisions141To210
