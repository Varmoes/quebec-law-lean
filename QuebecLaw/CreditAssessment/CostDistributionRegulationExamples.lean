import QuebecLaw.CreditAssessment.CostDistributionRegulation

namespace QuebecLaw.CreditAssessment.CostDistributionRegulation

example : precedingRecordDate 2023 = some 20221231 := by decide

example : allocatedCost 100 [(1, 1), (2, 2)] 1 = some (100 / 3) := by decide

example : allocatedCost 100 [(1, 0), (2, 2)] 1 = some 0 := by decide

example : allocatedCost 100 [(1, 0), (2, 0)] 1 = none := by decide

example : allocatedCost 100 [(1, 1), (1, 2)] 1 = none := by decide

example : allocatedCost 100 [(1, 1), (2, 2)] 3 = none := by decide

example : originalTextCommenced 20220803 = false := by decide

example : originalTextCommenced 20220804 = true := by decide

end QuebecLaw.CreditAssessment.CostDistributionRegulation
