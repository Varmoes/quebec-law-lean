import QuebecLaw.QuebecSalesTax.Provisions001To085

namespace QuebecLaw.QuebecSalesTax.Provisions001To085

private def verified : Context := ⟨fun _ => True⟩

example : algebraicFormulaNegativeDeemedNil verified True False (-50) 0 :=
  ⟨trivial, trivial, id, by decide, rfl⟩

example : taxOnQuebecSupply verified True false 10000 (1995 / 2) :=
  ⟨trivial, trivial, by decide⟩

example : taxOnQuebecSupply verified True true 10000 0 :=
  ⟨trivial, trivial, rfl⟩

example : ¬ partnershipProfitShareMajority verified 50 100 := by
  intro h
  exact (by decide : ¬ (100 : Std.Internal.Rat) < 50 * 2) h.2

example : investmentLimitedPartnershipNonResidence verified True False 95 100 :=
  ⟨trivial, trivial, id, by decide, by decide⟩

example : intangibleLowValueLocationBranch verified True True True True 300 :=
  ⟨trivial, trivial, trivial, trivial, trivial, by decide⟩

example : ¬ intangibleLowValueLocationBranch verified True True True True 301 := by
  intro h
  exact (by decide : ¬ (301 : Std.Internal.Rat) ≤ 300) h.2.2.2.2.2

example : ¬ quebecImmovableSupply ⟨fun _ => False⟩ True True := by
  intro h
  exact h.1

end QuebecLaw.QuebecSalesTax.Provisions001To085
