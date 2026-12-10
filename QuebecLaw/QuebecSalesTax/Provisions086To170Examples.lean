import QuebecLaw.QuebecSalesTax.Provisions086To170

namespace QuebecLaw.QuebecSalesTax.Provisions086To170

example : ordinaryPrepaidMailQuebec ⟨True⟩
    True True True True False True 4 :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro, id, by decide⟩

example : ¬ ordinaryPrepaidMailQuebec ⟨True⟩
    True True True True False True 5 := by
  intro h
  exact h.2.2.2.2.2.2 ⟨by decide, True.intro⟩

example : serviceBillingPeriodSupplyDate ⟨True⟩ True 10 12 9 9 :=
  ⟨True.intro, True.intro, rfl⟩

example : copyrightLevyServiceConsideration ⟨True⟩ True True 100 20 80 :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ specifiedPersonDualEstablishment ⟨False⟩ False True True := by
  intro h
  exact h.1

end QuebecLaw.QuebecSalesTax.Provisions086To170
