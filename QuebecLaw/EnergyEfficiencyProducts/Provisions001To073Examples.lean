import QuebecLaw.EnergyEfficiencyProducts.Provisions001To073

namespace QuebecLaw.EnergyEfficiencyProducts.Provisions001To073

example : energyEfficiencyProductDefinitionMet True False True True :=
  ⟨True.intro, True.intro, Or.inr True.intro⟩

example : ¬ energyEfficiencyProductDefinitionMet True True True False :=
  fun applies => applies.1

example : energyProductInnovativeStandardExceptionAvailable 5 True True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro, by decide⟩

example : ¬ energyProductInnovativeStandardExceptionAvailable 6 True True True True True :=
  fun applies => (by decide : ¬ 6 ≤ 5) applies.2.2.2.2.2

example : ¬ nonconformingEnergyProductTransactionProhibited True True True True :=
  fun applies => applies.2.2.2 True.intro

example : energyProductSpecialStampMarketingRestrictionApplies True True False True :=
  ⟨True.intro, True.intro, fun cleared => cleared.2⟩

example : ¬ energyProductSpecialStampMarketingRestrictionApplies True True True True :=
  fun applies => applies.2.2 ⟨True.intro, True.intro⟩

example : energyProductRepeatOffenceFineDoubled 1500 3000 True True :=
  ⟨True.intro, True.intro, rfl⟩

end QuebecLaw.EnergyEfficiencyProducts.Provisions001To073
