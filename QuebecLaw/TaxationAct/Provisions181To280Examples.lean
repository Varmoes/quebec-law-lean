import QuebecLaw.TaxationAct.Provisions181To280

namespace QuebecLaw.TaxationAct.Provisions181To280

private def verified : Context := ⟨fun _ => True⟩

example : estimatedPaymentConversion verified True True 100 (3 / 2) 150 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : historicalIssueDateBand1978To1979 verified 19791023 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ historicalIssueDateBand1978To1979 verified 19791024 := by
  intro h
  exact (by decide : ¬ 19791024 < 19791024) h.2.2

example : specifiedShareholderThreshold verified True True 10 100 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ specifiedShareholderThreshold verified True True 9 100 := by
  intro h
  exact (by decide : ¬ 100 ≤ 10 * 9) h.2.2.2.2

example : businessPropertyIncomeDeductionLimit verified 300 250 250 :=
  ⟨trivial, by decide⟩

example : ¬ cryptoassetDefinition ⟨fun _ => False⟩ True True True := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions181To280
