import QuebecLaw.TaxationAct.Provisions5841To6040

namespace QuebecLaw.TaxationAct.Provisions5841To6040

private def verified : Context := ⟨fun _ => True⟩

example : qualifiedDigitizationWageCredit verified True True True 1000 240 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : mediaConversionEligibilityWindow verified 20251231 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ mediaConversionEligibilityWindow verified 20260101 := by
  intro h
  exact (by decide : ¬ 20260101 ≤ 20251231) h.2.2

example : digitizationContractDeemedRepayment verified True False True :=
  ⟨trivial, trivial, id, trivial⟩

example : ¬ digitizationContractDeemedRepayment verified True True True := by
  intro h
  exact h.2.2.1 trivial

example : associatedMediaGroupAgreementCap verified True True 20000000 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : standaloneEthanolMonthlyProductionCeiling verified False 30 24657510 :=
  ⟨trivial, id, rfl⟩

example : ¬ mediaDirectRepaymentBefore2028 ⟨fun _ => False⟩ True 20271231 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions5841To6040
