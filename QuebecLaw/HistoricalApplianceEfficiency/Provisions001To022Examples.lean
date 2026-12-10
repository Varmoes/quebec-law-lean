import QuebecLaw.HistoricalApplianceEfficiency.Provisions001To022

namespace QuebecLaw.HistoricalApplianceEfficiency.Provisions001To022

example : ¬ applianceWithinDefinition True True True False :=
  fun applies => applies.1

example : innovationExceptionAvailable 5 True True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro, by decide⟩

example : ¬ nonconformingTransactionProhibited True True True True :=
  fun applies => applies.2.2.2 True.intro

example : stampedApplianceMarketingBar True True False True :=
  ⟨True.intro, True.intro, fun removed => removed.2⟩

example : subsequentOffenceFineDoubles 200 400 True True :=
  ⟨True.intro, True.intro, rfl⟩

end QuebecLaw.HistoricalApplianceEfficiency.Provisions001To022
