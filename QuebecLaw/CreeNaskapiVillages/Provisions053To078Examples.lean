import QuebecLaw.CreeNaskapiVillages.Provisions053To078

open QuebecLaw.CreeNaskapiVillages.Provisions053To078

example : ¬ specialNoticeMayBeOmitted True True False := by
  unfold specialNoticeMayBeOmitted
  decide

example : ¬ publicNoticeDefaultTimingComplies 6 False := by
  unfold publicNoticeDefaultTimingComplies
  decide

example : municipalFineCap true true = 4000 := rfl

example : ¬ pollScheduleComplies 2 8 90 7 12 True := by
  unfold pollScheduleComplies
  decide

example : ¬ bylawQuashingApplicationGate 4 True True True True True := by
  unfold bylawQuashingApplicationGate
  decide

example : zoningApprovalThreshold 20 10 6 ∧ ¬ zoningApprovalThreshold 20 9 9 := by
  unfold zoningApprovalThreshold
  decide

example : roadWidthComplies 9 True ∧ ¬ roadWidthComplies 8 True := by
  unfold roadWidthComplies
  decide

example : waterworksTerritorialGate 50 False True ∧
    ¬ waterworksTerritorialGate 51 False True := by
  unfold waterworksTerritorialGate
  decide
