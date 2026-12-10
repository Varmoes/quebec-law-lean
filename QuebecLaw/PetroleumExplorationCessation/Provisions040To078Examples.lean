import QuebecLaw.PetroleumExplorationCessation.Provisions040To078

namespace QuebecLaw.PetroleumExplorationCessation.Provisions040To078Examples

open QuebecLaw.PetroleumExplorationCessation.Provisions040To078

example : ¬ pilotProjectDuration False 3 2 True :=
  fun project => project.1

example : pilotProjectDuration True 3 2 True :=
  ⟨True.intro, by decide, by decide, fun _ => True.intro⟩

example : ¬ pilotSiteAccessGate True True True True True False False :=
  fun access => (access.2.2.2 True.intro).elim id id

example : subsequentOffenceFine True True 7500 15000 :=
  ⟨True.intro, True.intro, rfl⟩

example : deemedLicenceForSection10 True "CZ017" "2009PG556" :=
  ⟨True.intro, by decide⟩

example : ¬ deemedLicenceForSection10 True "CZ017" "2009PG551" :=
  fun licence => (by decide : some "2009PG556" ≠ some "2009PG551") licence.2

end QuebecLaw.PetroleumExplorationCessation.Provisions040To078Examples
