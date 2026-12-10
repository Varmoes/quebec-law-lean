import QuebecLaw.QuebecPensionPlan.Provisions289To360

namespace QuebecLaw.QuebecPensionPlan.Provisions289To360

example : interestStartMonth 10 9 = 14 := rfl

example : benefitUnderpaymentTrueUp 900 700 = 200 := rfl

example : partitionAmountRatio 25 100 6 12 := by
  simp [partitionAmountRatio]

example : ¬ partitionAmountRatio 26 100 6 12 := by
  simp [partitionAmountRatio]

example : ordinarySurvivorStartMonth 10 30 = 18 := rfl

example : disabilityWaitingMonths true = 1 := rfl

example : ¬ inApplicableEdition False (retirementApplicationAdvanceLimit 12) := by
  simp [inApplicableEdition]

end QuebecLaw.QuebecPensionPlan.Provisions289To360
