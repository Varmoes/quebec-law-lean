import QuebecLaw.PublicEducation.Provisions751To800

namespace QuebecLaw.PublicEducation.Provisions751To800

example : ¬ ministerialDecisionIntervention True True False True True True False False := by
  simp [ministerialDecisionIntervention]

example : ¬ ministerialDecisionIntervention True False False True True False False False := by
  simp [ministerialDecisionIntervention]

example : ministerialDecisionIntervention True False False True True True True False := by
  simp [ministerialDecisionIntervention]

example : fiscalBalanceSubsidyAmount True 120 95 25 := by
  simp [fiscalBalanceSubsidyAmount]

example : ¬ localNeedsReconciliationScope True True 150 120 := by
  simp [localNeedsReconciliationScope]

example : localNeedsReconciliationScope True True 100 120 := by
  simp [localNeedsReconciliationScope]

example : ¬ subsidyWithholdingScope True True True := by
  simp [subsidyWithholdingScope]

example : preRecommendationObservations True True 30 := by
  simp [preRecommendationObservations]

example : ¬ preRecommendationObservations True True 29 := by
  simp [preRecommendationObservations]

end QuebecLaw.PublicEducation.Provisions751To800
