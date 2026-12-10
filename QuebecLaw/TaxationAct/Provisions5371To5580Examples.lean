import QuebecLaw.TaxationAct.Provisions5371To5580

namespace QuebecLaw.TaxationAct.Provisions5371To5580

example : claimFilingDeadline 20260501 20260701 = 20260701 := rfl

example : researchTransitionalLimit 73 292 = (1022000000, 365) := rfl

example : researchShortPeriodThreshold 50000 357 = (50000, 1) := rfl

example : proratedNewResearchAllocation 500000 1250000 =
    (500000000000, 1250000) := rfl

example : ¬ researchMinisterAllocation 30 3000000 True True := by
  simp [researchMinisterAllocation]

example : newDeemedAssistanceRepayment True True True := by
  simp [newDeemedAssistanceRepayment]

example : ¬ inApplicableEdition False
    (taxpayerThresholdYearGate 20190101) := by
  simp [inApplicableEdition]

end QuebecLaw.TaxationAct.Provisions5371To5580
