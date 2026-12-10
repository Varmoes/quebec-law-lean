import QuebecLaw.PublicTransitAuthorities.Provisions058To114

namespace QuebecLaw.PublicTransitAuthorities.Provisions058To114

example : ¬ advisoryCommitteeSizeSatisfied 8 := by simp [advisoryCommitteeSizeSatisfied]
example : ¬ transitSuspensionDisciplineRulesApply 20 False := by
  simp [transitSuspensionDisciplineRulesApply]
example : transitSuspensionDisciplineRulesApply 21 False := by
  simp [transitSuspensionDisciplineRulesApply]
example : ordinaryLineDecisionEffectiveDay 20 none = 35 := by decide
example : ¬ transitFareCommencementDelaySatisfied True True False 10 := by
  simp [transitFareCommencementDelaySatisfied]
example : transitFareCommencementDelaySatisfied True True True 10 := by
  simp [transitFareCommencementDelaySatisfied]
example : ¬ transitManagementCorporationSubscriptionWithinCap 101 False := by
  simp [transitManagementCorporationSubscriptionWithinCap]

end QuebecLaw.PublicTransitAuthorities.Provisions058To114
