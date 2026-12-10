import QuebecLaw.QuebecSalesTax.Provisions1081To1220

namespace QuebecLaw.QuebecSalesTax.Provisions1081To1220

example : newHomePurchaseRebate ⟨True⟩ 250000 20000 (9975/2) :=
  ⟨True.intro, Or.inr ⟨by decide, by decide, by decide⟩⟩

example : longTermLeaseClassification ⟨True⟩ True False 20 :=
  ⟨True.intro, True.intro, Or.inl (by decide)⟩

example : accessibleVehicleSupplyRebate ⟨True⟩ True True True 4 2000 (1/10) 200 :=
  ⟨True.intro, True.intro, True.intro, True.intro, by decide, by decide⟩

example : qualifyingNonProfitFundingThreshold ⟨True⟩ True (2/5) :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ cooperativeShareRebateApplication ⟨True⟩ True 3 := by
  intro h
  exact (by decide : ¬ (3 : Std.Internal.Rat) ≤ 2) h.2.2

end QuebecLaw.QuebecSalesTax.Provisions1081To1220
