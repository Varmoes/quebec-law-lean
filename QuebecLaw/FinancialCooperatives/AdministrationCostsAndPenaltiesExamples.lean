import QuebecLaw.FinancialCooperatives.AdministrationCostsAndPenalties

namespace QuebecLaw.FinancialCooperatives.AdministrationCostsAndPenalties

example : IndependentUnionAssessment 10 20 100 = some 30 := by
  decide

example : ¬ RegulatoryPenaltyWithinCeiling true 2001 := by
  simp [RegulatoryPenaltyWithinCeiling, OrderNonCompliancePenalty]

example : ¬ ParallelPenaltyBarApplies True True True False True := by
  simp [ParallelPenaltyBarApplies]

example : PenaltyReviewContestTimely True True 60 := by
  simp [PenaltyReviewContestTimely]

end QuebecLaw.FinancialCooperatives.AdministrationCostsAndPenalties
