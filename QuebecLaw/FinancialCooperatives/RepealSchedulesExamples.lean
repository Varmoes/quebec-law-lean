import QuebecLaw.FinancialCooperatives.RepealSchedules

namespace QuebecLaw.FinancialCooperatives.RepealSchedules

example : initialConsolidationRepealApplies 730 True True := by
  simp [initialConsolidationRepealApplies]

example : ¬ initialConsolidationRepealApplies 731 True True := by
  simp [initialConsolidationRepealApplies]

example : ¬ listedProvisionForApril2002 (.wholeSection 712) := by
  unfold listedProvisionForApril2002 listedWholeSectionForApril2002
  decide

example : april2002UpdateRepealApplies (.paragraph 712 1) True True := by
  simp [april2002UpdateRepealApplies, listedProvisionForApril2002]

example : ¬ april2002UpdateRepealApplies (.wholeSection 730) True False := by
  simp [april2002UpdateRepealApplies]

end QuebecLaw.FinancialCooperatives.RepealSchedules
