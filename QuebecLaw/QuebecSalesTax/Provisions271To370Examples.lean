import QuebecLaw.QuebecSalesTax.Provisions271To370

namespace QuebecLaw.QuebecSalesTax.Provisions271To370

example : ordinaryTaxPayableDate 20250115 20250111 = 20250111 := rfl

example : ordinaryConsiderationDueDate 20250209 20250207 20250208 20250210 =
    20250207 := rfl

example : ¬ foreignBankOrdinarySupplyPeriod 20080622 := by
  simp [foreignBankOrdinarySupplyPeriod]

example : ¬ depositCountsOnApplication False := by simp [depositCountsOnApplication]

example : collegeMealPlanExemption True True 1 10 := by
  simp [collegeMealPlanExemption]

example : ¬ collegeMealPlanExemption True True 1 9 := by
  simp [collegeMealPlanExemption]

example : ¬ inApplicableEdition False (ordinaryCharitySupplyExemption True False) := by
  simp [inApplicableEdition]

end QuebecLaw.QuebecSalesTax.Provisions271To370
