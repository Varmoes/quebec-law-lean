import QuebecLaw.QuebecPensionPlan.ContributionTables2009

namespace QuebecLaw.QuebecPensionPlan.ContributionTables2009

example : deductionCents .annual52 6730 = some 0 := by native_decide
example : deductionCents .annual52 6731 = some 1 := by native_decide
example : deductionCents .annual12 1716999 = some 83449 := by native_decide
example : deductionCents .annual12 1717000 = none := by native_decide
example : nonContinuousDeductionCents true 176 8 = some 8 := by native_decide
example : nonContinuousDeductionCents false 1459 3 = some 3 := by native_decide

end QuebecLaw.QuebecPensionPlan.ContributionTables2009
