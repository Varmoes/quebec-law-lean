import QuebecLaw.HistoricalForestAct.Provisions421To490

namespace QuebecLaw.HistoricalForestAct.Provisions421To490

example : ¬ historicalWoodPlantPermitRequired True False :=
  fun h => h.1

example : historicalWoodPlantControlChangeNoticeComplies 60 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ historicalForestRepeatFineDoublingApplies True True True :=
  fun h => h.2.2 True.intro

example : historicalForestProsecutionTimely False True True True True :=
  ⟨True.intro, fun _ => ⟨True.intro, True.intro⟩,
    fun h => False.elim (h True.intro)⟩

example : ¬ historicalForestUnclaimedTimberSaleAuthorizationCore 7 True True False True True :=
  fun h => (by decide : ¬ (7 < 7)) h.2.2.2.2.1

end QuebecLaw.HistoricalForestAct.Provisions421To490
