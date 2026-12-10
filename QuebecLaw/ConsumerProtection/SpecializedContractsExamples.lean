import QuebecLaw.ConsumerProtection.SpecializedContracts

namespace QuebecLaw.ConsumerProtection.SpecializedContracts

example : ¬ debtSettlementReceiptAllowed .section21412AB
    ⟨True, True, True, True, False, False⟩ := by
  simp [debtSettlementReceiptAllowed, DebtService.receiptAllowed]

example : ¬ trustWithdrawalAllowed False (.merchantFees True) := by
  simp [trustWithdrawalAllowed]

example : ¬ debtSettlementRuleApplies False True .section195 := by
  simp [debtSettlementRuleApplies, ifRuleApplies]

example : contractFormationIrrelevantToPractice True False := by
  simp [contractFormationIrrelevantToPractice]

example : ¬ advertisedPriceCompliant ⟨True, True, False, False, True, True, True, True⟩ := by
  simp [advertisedPriceCompliant, PriceAdvertisement.compliant]

example : ¬ manufacturerWarrantyDisclosureCompliant 20261005 True False := by
  simp [manufacturerWarrantyDisclosureCompliant]

example : plannedObsolescenceTradingProhibited True True False False := by
  simp [plannedObsolescenceTradingProhibited]

end QuebecLaw.ConsumerProtection.SpecializedContracts
