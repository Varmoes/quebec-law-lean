import QuebecLaw.HistoricalForestAct.Provisions001To070

namespace QuebecLaw.HistoricalForestAct.Provisions001To070

example : ¬ forestManagementPermitRequired True False False := fun h => h.1

example : ¬ forestPermitIssuanceBlockedByArrears True True True :=
  fun h => h.2.2 True.intro

example : historicalForestDuesInterestAccrues 30 True True :=
  ⟨True.intro, True.intro, by decide⟩

example : researchForestPermitDuesAmount 14 2 28 True :=
  ⟨True.intro, rfl⟩

example : ¬ forestBiologicalRefugeActivityAuthorizationAvailable True True True False True :=
  fun h => h.2.2.2 True.intro

example : ¬ sugarBushRevocationPriorNoticeComplies 9 True False False True :=
  fun h => (by decide : ¬ (10 ≤ 9)) h.2.2.1

end QuebecLaw.HistoricalForestAct.Provisions001To070
