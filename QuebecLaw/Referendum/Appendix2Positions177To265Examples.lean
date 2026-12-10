import QuebecLaw.Referendum.Appendix2Positions177To265

namespace QuebecLaw.Referendum.Appendix2Positions177To265

example : regulatedExpenseActorAllowed False True True 100000 := by
  simp [regulatedExpenseActorAllowed]

example : ¬ regulatedExpenseActorAllowed False True True 100001 := by
  simp [regulatedExpenseActorAllowed]

example : ¬ advertisementAttributionRestrictionApplies True 100000 := by
  simp [advertisementAttributionRestrictionApplies]

example : advertisementAttributionRestrictionApplies True 100001 := by
  simp [advertisementAttributionRestrictionApplies]

example : referendumCountForCap 300 325 = 325 := by decide

example : ¬ contestedClaimPaymentAllowed True True True False True False := by
  simp [contestedClaimPaymentAllowed]

example : ¬ oathScheduleReferenceRetained True 509 := by
  simp [oathScheduleReferenceRetained]

example : ¬ adaptedRuleApplies True True False False := by
  simp [adaptedRuleApplies]

end QuebecLaw.Referendum.Appendix2Positions177To265
