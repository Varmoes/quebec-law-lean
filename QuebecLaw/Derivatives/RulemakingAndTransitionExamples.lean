import QuebecLaw.Derivatives.RulemakingAndTransition

namespace QuebecLaw.Derivatives.RulemakingAndTransition

example : repealedUnder227 (.section "1.6") := by simp [repealedUnder227]
example : ¬ repealedUnder227 (.section "1.7") := by simp [repealedUnder227]
example : ¬ entitlementToRegistration .dealer 20090201 True True True := by
  simp [entitlementToRegistration]
example : governingHistoricalDate .boardProceeding 20090131 true true = some 20090131 := rfl
example : governingHistoricalDate .inspectionOrInvestigation 20090201 true true = none := rfl
example : transitionalMeasureEffectiveDate 20090401 (some 20090501) = 20090501 := rfl
example : ¬ transitionalMeasureMayApplyFrom True 20080619 := by
  simp [transitionalMeasureMayApplyFrom]
example : administeringBody = .authority := rfl
example : ¬ repealScheduleApplies 240 True True := by simp [repealScheduleApplies]

end QuebecLaw.Derivatives.RulemakingAndTransition
