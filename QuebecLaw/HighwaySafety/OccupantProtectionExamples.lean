import QuebecLaw.HighwaySafety.OccupantProtection

namespace QuebecLaw.HighwaySafety.OccupantProtection

example : ¬ doorOpeningPermitted True False := by
  unfold doorOpeningPermitted
  decide

example : immediateSuspensionPeriodCorrect True false 7 := by
  unfold immediateSuspensionPeriodCorrect enforcementPeriodDays
  decide

example : immediateImpoundPeriodCorrect True true 30 := by
  unfold immediateImpoundPeriodCorrect enforcementPeriodDays
  decide

example : ¬ immediateImpoundPeriodCorrect True true 7 := by
  unfold immediateImpoundPeriodCorrect enforcementPeriodDays
  decide

example : suspensionLiftAvailable True True False True False := by
  unfold suspensionLiftAvailable
  decide

example : ¬ deviceUseRestrictionSatisfied False True True True False False := by
  unfold deviceUseRestrictionSatisfied
  decide

example : deviceUseRestrictionSatisfied True False True True False False := by
  unfold deviceUseRestrictionSatisfied
  decide

example : ¬ earphoneRestrictionSatisfied true 1 False := by
  unfold earphoneRestrictionSatisfied
  decide

end QuebecLaw.HighwaySafety.OccupantProtection
