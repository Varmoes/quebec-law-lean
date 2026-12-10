import QuebecLaw.ConsumerProtection.ContractFormationAndWarranties

namespace QuebecLaw.ConsumerProtection.ContractFormationAndWarranties

example : ¬ writtenContractsChapterApplies .section58 True True := by
  simp [writtenContractsChapterApplies]

example : ¬ nonFrenchContractPermitted False True := by simp [nonFrenchContractPermitted]

example : ¬ signingPresentationCompliant False .technological True False := by
  simp [signingPresentationCompliant]

example : ¬ duplicateDeliveryCompliant True True .technological True True False := by
  simp [duplicateDeliveryCompliant]

example : ¬ workingOrderWarrantyApplies 20261004 True True .heatPump False := by
  simp [workingOrderWarrantyApplies, workingOrderRulesCommenced]

example : workingOrderWarrantyApplies 20261005 True True .heatPump False := by
  simp [workingOrderWarrantyApplies, workingOrderRulesCommenced, WorkingOrderGood.qualifies]

example : ¬ workingOrderRepairCompliant True False True False := by
  simp [workingOrderRepairCompliant]

end QuebecLaw.ConsumerProtection.ContractFormationAndWarranties
