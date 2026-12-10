import QuebecLaw.MunicipalRemuneration.Provisions001To036

namespace QuebecLaw.MunicipalRemuneration.Provisions001To036

example : remunerationBylawVoteGate True 6 9 := by simp [remunerationBylawVoteGate]
example : ¬ remunerationBylawVoteGate False 9 9 := by simp [remunerationBylawVoteGate]
example : remunerationNoticeTimingAndPublication True True True True 21 := by
  simp [remunerationNoticeTimingAndPublication]
example : ¬ remunerationNoticeTimingAndPublication True True True False 21 := by
  simp [remunerationNoticeTimingAndPublication]
example : expenseAllowanceExactRelation 60000 expenseAllowanceCap2026 20769 := by
  unfold expenseAllowanceExactRelation
  decide
example : annualCapIndexationRelation 100 200 203 102 := by
  unfold annualCapIndexationRelation
  decide
example : externalAllowanceProportionalDeduction 100 80 40 160 10 := by
  simp [externalAllowanceProportionalDeduction]
example : ¬ chargeableExpenseGate False False True 101 100 := by simp [chargeableExpenseGate]

end QuebecLaw.MunicipalRemuneration.Provisions001To036
