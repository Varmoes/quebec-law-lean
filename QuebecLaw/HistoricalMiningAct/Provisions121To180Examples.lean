import QuebecLaw.HistoricalMiningAct.Provisions121To180

namespace QuebecLaw.HistoricalMiningAct.Provisions121To180

example : ¬ historicalPetroleumExplorationLicenceTerm 5 False :=
  fun facts => facts.1

example : historicalPetroleumExplorationGroupingAreaComplies 90000 true True :=
  ⟨True.intro, by decide⟩

example : ¬ historicalPetroleumExplorationGroupingAreaComplies 90000 false True :=
  fun facts => (by decide : ¬ (90000 ≤ 75000)) facts.2

example : historicalPetroleumExplorationWorkBaseMinimum 1 1000 300000 True :=
  ⟨True.intro, by decide, by decide, by decide⟩

example : historicalPetroleumExplorationWorkBaseMinimum 2 14000 1400000 True :=
  ⟨True.intro, by decide, by decide, by decide⟩

example : historicalPetroleumOperatingLeaseAreaComplies 150 True True True :=
  ⟨True.intro, True.intro, by decide, Or.inr True.intro⟩

example : ¬ historicalPetroleumRoyaltyRateComplies 499 True False True :=
  fun facts => (by decide : ¬ (500 ≤ 499)) facts.2.2.2.1

end QuebecLaw.HistoricalMiningAct.Provisions121To180
