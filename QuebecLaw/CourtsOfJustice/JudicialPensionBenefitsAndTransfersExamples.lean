import QuebecLaw.CourtsOfJustice.JudicialPensionBenefitsAndTransfers

namespace QuebecLaw.CourtsOfJustice.JudicialPensionBenefitsAndTransfers

example : deferredPensionEligible True False False 2 := by unfold deferredPensionEligible; decide
example : ¬ deferredPensionEligible True False True 2 := by unfold deferredPensionEligible; decide
example : ¬ serviceCredited True True True True 20161231 := by unfold serviceCredited; decide
example : annualPension 200000 10 2200 = 22000 := by decide
example : averageSelectedSalary [100, 200, 300] = some 200 := by decide
example : averageSelectedSalary [] = none := by decide
example : paragraphFourReduction 20000 500 3 = 500 := by decide
example : paragraphFourReduction 20000 250 3 = 300 := by decide
example : pensionPaymentStarts true 20501231 20510501 = 20510501 := rfl
example : interimDeathPayee false = .heirs := rfl
example : ordinarySpousePension 600 = 300 := by decide
example : ¬ spouseAtDeath False True False 2 := by unfold spouseAtDeath; decide
example : spouseAtDeath False True True 1 := by unfold spouseAtDeath; decide
example : reduceHypotheticalSpouseBasis 64 False := by unfold reduceHypotheticalSpouseBasis; decide
example : electedPensionAmounts 1000 .sixtyPercent = (965, 579) := by decide
example : pensionPerEligibleChild 1000 true 5 = some 80 := by decide
example : pensionPerEligibleChild 1000 false 4 = some 200 := by decide
example : ¬ childInitiallyEligible True True False 25 := by unfold childInitiallyEligible; decide
example : childLaterEligible True True 24 := by unfold childLaterEligible; decide
example : ¬ adultChildPensionContinues True False 25 := by unfold adultChildPensionContinues; decide
example : refundAfterLastPension true 120 90 = some 30 := by decide
example : refundAfterLastPension false 120 90 = none := rfl
example : annuallyIndexedPension 1000 (2 / 100) = 1020 := by decide
example : ¬ partitionRulesApplyAfterRefund True 20001231 := by unfold partitionRulesApplyAfterRefund; decide
example : unseizableAmount 120 true = 60 := by decide
example : presidingJusticeTransferEligible True True 20040630 20200316 := by unfold presidingJusticeTransferEligible; decide
example : ¬ presidingJusticeTransferEligible True True 20040629 20200316 := by unfold presidingJusticeTransferEligible; decide
example : ¬ otherManagementBenefitsTransferEligible True True 20200316 := by unfold otherManagementBenefitsTransferEligible; decide
example : ¬ spouseMaySubstituteTransferApplication True True False 20200317 := by unfold spouseMaySubstituteTransferApplication; decide
example : transferredContributionTotal 80 10 2 = 92 := by decide
example : ¬ montrealContributionDeemedPaid True True True 20240401 := by unfold montrealContributionDeemedPaid; decide

end QuebecLaw.CourtsOfJustice.JudicialPensionBenefitsAndTransfers
