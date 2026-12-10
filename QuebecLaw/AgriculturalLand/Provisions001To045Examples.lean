import QuebecLaw.AgriculturalLand.Provisions001To045

namespace QuebecLaw.AgriculturalLand.Provisions001To045

example : mapleSuitabilityPresumed True True 40 := by simp [mapleSuitabilityPresumed]
example : ¬ mapleSuitabilityPresumed True True 39 := by simp [mapleSuitabilityPresumed]
example : sugarBush True True 8 2 := by simp [sugarBush]
example : ¬ sugarBush True True 39 10 := by simp [sugarBush]
example : usesAgglomerationAsRcm .quebec = true := rfl
example : usesAgglomerationAsRcm .levis = false := rfl
example : ¬ commissionHasQuorum 2 := by simp [commissionHasQuorum]
example : ¬ singleMemberMayDecide True True := by simp [singleMemberMayDecide]
example : ¬ applicationConditionAllowed True False True 9 := by
  simp [applicationConditionAllowed]
example : priorOrderNoticeCompliant False True False False 0 := by
  simp [priorOrderNoticeCompliant]
example : ¬ priorOrderNoticeCompliant False False False True 9 := by
  simp [priorOrderNoticeCompliant]
example : ¬ commissionReviewAllowed True True False False := by
  simp [commissionReviewAllowed]
example : ¬ inspectionEntryAllowed True True True True False := by
  simp [inspectionEntryAllowed]
example : annualActivityReportCompliant True True True 30 := by
  simp [annualActivityReportCompliant]

end QuebecLaw.AgriculturalLand.Provisions001To045
