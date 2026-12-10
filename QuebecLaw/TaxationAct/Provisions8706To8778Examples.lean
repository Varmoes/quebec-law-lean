import QuebecLaw.TaxationAct.Provisions8706To8778

namespace QuebecLaw.TaxationAct.Provisions8706To8778

private def verified : Context := ⟨fun _ => True⟩

example : processingPropertyDeduction verified True 100 100 35 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : processingPropertyDeduction verified True 1000 100 65 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : loggingIncomeExempt verified True false 365 65000 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ loggingIncomeExempt verified True false 365 65001 :=
  fun h => (by decide : ¬ (65001 : Std.Internal.Rat) ≤ 65000) h.2.2

example : excessLoggingTaxReduction verified 100 50 50 true .partOneTax :=
  ⟨trivial, by decide, by decide, rfl⟩

end QuebecLaw.TaxationAct.Provisions8706To8778
