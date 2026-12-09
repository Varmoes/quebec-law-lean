import QuebecLaw.CourtsOfJustice.JudicialPensionPartition

namespace QuebecLaw.CourtsOfJustice.JudicialPensionPartition

example : statementTimely 20 110 := ⟨by decide, by decide⟩
example : transferTimely 30 150 := ⟨by decide, by decide⟩
example : ¬ transferTimely 30 29 := fun h => (by decide : ¬ 30 ≤ 29) h.1
example : proportionalAllocation 5 2 10 = some 1 := by decide
example : proportionalAllocation 5 2 0 = none := by decide
example : weightedActuarialValue 100 200 = 120 := by decide
example : annualCompoundedAmount 100 (1 / 10) 2 = 121 := by decide
example : earlyReductionAmount 1000 150 = 350 := by decide
example : lateReductionAmount 1000 12 = 1060 := by decide
example : discontinuedAdvantageRefund 110 50 100 80 = some 70 := by decide

end QuebecLaw.CourtsOfJustice.JudicialPensionPartition
