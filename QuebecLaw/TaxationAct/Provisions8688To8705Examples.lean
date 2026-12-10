import QuebecLaw.TaxationAct.Provisions8688To8705

namespace QuebecLaw.TaxationAct.Provisions8688To8705

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : gasDistributionDefaultUtilityTax applies True True 5625000 750000000 := by
  simp [gasDistributionDefaultUtilityTax, applies, Nat.min_def]

example : gasDistributionDefaultUtilityTax applies True True 5625015 750001000 := by
  simp [gasDistributionDefaultUtilityTax, applies, Nat.min_def]

example : ¬ associatedOperatorSystemSuballocationCap applies True True True 101 100 := by
  simp [associatedOperatorSystemSuballocationCap, applies]

example : ¬ publicOperatorUtilityTaxExemption inapplicable True True False False := by
  simp [publicOperatorUtilityTaxExemption, inapplicable]

example : publicOwnerUtilityTaxProportionalPayment applies True True True 30 100 3 10 := by
  simp [publicOwnerUtilityTaxProportionalPayment, applies]

end QuebecLaw.TaxationAct.Provisions8688To8705
