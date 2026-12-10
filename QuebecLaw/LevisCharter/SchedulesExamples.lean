import QuebecLaw.LevisCharter.Schedules

open QuebecLaw.LevisCharter.Schedules

example : withinCityTerritory True True := by simp [withinCityTerritory]
example : boroughCouncillorAllocation True .desjardins 6 := by
  simp [boroughCouncillorAllocation]
example : ¬ boroughCouncillorAllocation True .chutesDeLaChaudiereOuest 5 := by
  simp [boroughCouncillorAllocation]
example : continuedActApplies .villeDeSaintRomuald1994 True True := by
  simp [continuedActApplies]
example : ¬ continuedActApplies .villeDeLevis1994 True False := by
  simp [continuedActApplies]
example : schedulePrevails True True := by simp [schedulePrevails]
example : restrictionBySpecificityAloneBarred True True True True True := by
  simp [restrictionBySpecificityAloneBarred]
example : predecessorScheduleRepealed True := by simp [predecessorScheduleRepealed]
example : predecessorSectionRepealed True 102 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True 103 := by simp [predecessorSectionRepealed]
