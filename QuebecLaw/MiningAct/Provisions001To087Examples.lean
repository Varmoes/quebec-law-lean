import QuebecLaw.MiningAct.Provisions001To087

open QuebecLaw.MiningAct.Provisions001To087

example : ¬ personMayApplyForAndHoldMiningRight (archivedEditionApplies False) True := by
  simp [personMayApplyForAndHoldMiningRight, archivedEditionApplies]

example : ¬ ownerMineralRightsSurrendered True True True False False := by
  simp [ownerMineralRightsSurrendered]

example : prospectingProhibited True True False False True True := by
  simp [prospectingProhibited]

example : ¬ generalDesignationOpeningReached 31 539 := by
  simp [generalDesignationOpeningReached]

example : generalDesignationOpeningReached 31 540 := by simp [generalDesignationOpeningReached]

example : mapDesignationNoticeMustBeRefused True False False False False False False False True :=
  by simp [mapDesignationNoticeMustBeRefused]

example : ¬ holderWorkNoticeComplies True True True 29 := by simp [holderWorkNoticeComplies]

example : ministerRegistrationNoticeComplies True True True 60 := by
  simp [ministerRegistrationNoticeComplies]

example : ¬ meetsWatercourseReservationThreshold True 224 := by
  simp [meetsWatercourseReservationThreshold]
