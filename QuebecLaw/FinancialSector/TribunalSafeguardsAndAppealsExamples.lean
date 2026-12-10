import QuebecLaw.FinancialSector.TribunalSafeguardsAndAppeals

namespace QuebecLaw.FinancialSector.TribunalSafeguardsAndAppeals

example : ¬ immunityFromProceedings True True False True False := by simp [immunityFromProceedings]

example : ¬ civilDefenceAndDamagesCovered True True True False := by
  simp [civilDefenceAndDamagesCovered]

example : penalOrCriminalDefenceCostCondition False False True := by
  simp [penalOrCriminalDefenceCostCondition]

example : ¬ judicialReviewOrInjunctionBarred True True := by simp [judicialReviewOrInjunctionBarred]

example : appealFilingTimely 30 False False := by simp [appealFilingTimely]

example : ¬ appealFilingTimely 31 True False := by simp [appealFilingTimely]

example : ¬ appealNoticeCommunicated 10 11 := by simp [appealNoticeCommunicated]

example : ¬ executionSuspendedOnAppeal False False := by simp [executionSuspendedOnAppeal]

end QuebecLaw.FinancialSector.TribunalSafeguardsAndAppeals
