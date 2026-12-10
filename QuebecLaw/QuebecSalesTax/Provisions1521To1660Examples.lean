import QuebecLaw.QuebecSalesTax.Provisions1521To1660

namespace QuebecLaw.QuebecSalesTax.Provisions1521To1660

example : ordinaryInstalmentBaseMinimum ⟨True⟩ 5000 3500 3500 :=
  ⟨True.intro, by decide⟩

example : ¬ smallInstalmentBaseDeemedNil ⟨True⟩ 3000 0 := by
  intro h
  exact (by decide : ¬ (3000 : Std.Internal.Rat) < 3000) h.2.1

example : annualElectionThreshold ⟨True⟩ True False 1500000 :=
  ⟨True.intro, True.intro, Or.inr (by decide)⟩

example : specifiedNetTaxFormula ⟨True⟩ 100 130 (-30) :=
  ⟨True.intro, by decide⟩

example : specifiedRecipientEvasionPenalty ⟨True⟩ True 700 350 :=
  ⟨True.intro, True.intro, by decide⟩

example : retailAlcoholSpecificTax ⟨True⟩ true 1000 63 :=
  ⟨True.intro, by decide⟩

end QuebecLaw.QuebecSalesTax.Provisions1521To1660
