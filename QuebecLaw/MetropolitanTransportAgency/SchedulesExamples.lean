import QuebecLaw.MetropolitanTransportAgency.Schedules

open QuebecLaw.MetropolitanTransportAgency.Schedules

example : reducedFareApplies True True False 65 := by simp [reducedFareApplies]
example : reducedFareApplies True True True 17 := by simp [reducedFareApplies]
example : ¬ reducedFareApplies True True True 18 := by simp [reducedFareApplies]
example : ¬ reducedFareApplies True False False 70 := by simp [reducedFareApplies]
example : integratedMetroBusMonthlyPassCents true = 4000 := rfl
example : integratedMetroBusMonthlyPassCents false = 7300 := rfl
example : ¬ march1996VersionRepealed True True 125 := by
  simp [march1996VersionRepealed, march1996Exception]
example : march1996VersionRepealed True True 134 := by
  simp [march1996VersionRepealed, march1996Exception]
example : march1997VersionRepealed True True 140 := by simp [march1997VersionRepealed]
example : ¬ march1997VersionRepealed True True 145 := by simp [march1997VersionRepealed]
