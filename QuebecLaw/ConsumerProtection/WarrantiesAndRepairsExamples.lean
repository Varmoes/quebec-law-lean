import QuebecLaw.ConsumerProtection.WarrantiesAndRepairs

namespace QuebecLaw.ConsumerProtection.WarrantiesAndRepairs

example : ¬ subsequentPurchaserWarranty ⟨20261004, True⟩ True True := by
  simp [subsequentPurchaserWarranty, goodWorkingOrderRulesApply]

example : subsequentPurchaserWarranty ⟨20261005, True⟩ True True := by
  simp [subsequentPurchaserWarranty, goodWorkingOrderRulesApply]

example : ¬ repairProposalResponse ⟨20251004, True⟩ 10 True True True True := by
  simp [repairProposalResponse, repairAvailabilityRulesApply]

example : repairProposalResponse ⟨20251005, True⟩ 10 True True True True := by
  simp [repairProposalResponse, repairAvailabilityRulesApply]

example : ¬ repairProposalResponse ⟨20251005, True⟩ 11 True True True True := by
  simp [repairProposalResponse, repairAvailabilityRulesApply]

example : ¬ warrantyChargeAllowed True False := by simp [warrantyChargeAllowed]

example : warrantyTimeExtension 390 365 25 := by simp [warrantyTimeExtension]

end QuebecLaw.ConsumerProtection.WarrantiesAndRepairs
