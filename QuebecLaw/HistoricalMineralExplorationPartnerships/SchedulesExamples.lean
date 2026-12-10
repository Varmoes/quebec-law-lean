import QuebecLaw.HistoricalMineralExplorationPartnerships.Schedules

namespace QuebecLaw.HistoricalMineralExplorationPartnerships.Schedules

example : declarationFormParticulars 10000 1000 10 True True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro, rfl, rfl, rfl⟩

example : ¬ shareholderReceiptFormParticulars True True True True False :=
  fun facts => facts.2.2.2.2

example : ¬ proxyFormParticulars False True True True True :=
  fun facts => facts.1

example : priorConsolidationRepealedAtCommencement 12 12 True True :=
  ⟨True.intro, True.intro, rfl⟩

end QuebecLaw.HistoricalMineralExplorationPartnerships.Schedules
