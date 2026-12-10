import QuebecLaw.QuebecSalesTax.Provisions171To270

namespace QuebecLaw.QuebecSalesTax.Provisions171To270

example : commercialConsumptionPurpose ⟨True⟩ True True :=
  ⟨True.intro, True.intro, True.intro⟩

example : firstTourSupplierTaxableConsideration ⟨True⟩ (1/4) 1000 250 :=
  ⟨True.intro, by decide⟩

example : laterTourSupplierTaxableConsideration ⟨True⟩ 250 1000 1200 300 :=
  ⟨True.intro, by decide, by decide⟩

example : fractionalCentTaxRounding ⟨True⟩ 15 16 (1/2) :=
  ⟨True.intro, by decide, by decide, by decide⟩

example : ¬ singleCoinTaxZero ⟨True⟩ True True True 26 0 := by
  intro h
  exact (by decide : ¬ 26 ≤ 25) h.2.2.2.2.1

example : ¬ goodwillExcludedFromBusinessSaleTaxBase ⟨False⟩ True True 100 20 80 := by
  intro h
  exact h.1

end QuebecLaw.QuebecSalesTax.Provisions171To270
