import QuebecLaw.GatineauCharter.Schedules

open QuebecLaw.GatineauCharter.Schedules

example : withinCityTerritory True True := by simp [withinCityTerritory]
example : actingMayorHasAuthority True True True False True False := by
  simp [actingMayorHasAuthority]
example : ¬ actingMayorHasAuthority True True True True True True := by
  simp [actingMayorHasAuthority]
example : governingPartyLeader True True True := by simp [governingPartyLeader]
example : ¬ oppositionLeader True True True True False := by simp [oppositionLeader]
example : oppositionLeader True True True False False := by simp [oppositionLeader]
example : predecessorScheduleRepealed True := by simp [predecessorScheduleRepealed]
example : predecessorSectionRepealed True 77 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True 78 := by simp [predecessorSectionRepealed]
