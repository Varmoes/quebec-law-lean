import QuebecLaw.EnvironmentQuality.EnvironmentalRegulationTransitions

open QuebecLaw.EnvironmentQuality.EnvironmentalRegulationTransitions

example : ¬ compensationRegulationRevoked 20241230 ∧ compensationRegulationRevoked 20241231 := by
  unfold compensationRegulationRevoked formerCompensationRegulationRevocationDate
  decide

example : contractServiceException 20241230 True True True ∧
    ¬ contractServiceException 20241231 True True True := by
  unfold contractServiceException formerCompensationRegulationRevocationDate
  decide

example : continuedCompensationDuty True True False ∧ ¬ continuedCompensationDuty True True True := by
  unfold continuedCompensationDuty
  decide

example : compensationProrationFraction 7 = (7, 12) := rfl

example : preTransitionApprovedRateDeemedInEffect 20180322 True ∧
    ¬ preTransitionApprovedRateDeemedInEffect 20180323 True := by
  unfold preTransitionApprovedRateDeemedInEffect privateWaterworksTransitionDate
  decide

example : transitionalFirstRateNoticeComplies 20190323 True True True ∧
    ¬ transitionalFirstRateNoticeComplies 20190324 True True True := by
  unfold transitionalFirstRateNoticeComplies
  decide

example : pendingRateApplicationContinuesUnderOldAct 20180322 True ∧
    ¬ pendingRateApplicationContinuesUnderOldAct 20180323 True := by
  unfold pendingRateApplicationContinuesUnderOldAct privateWaterworksTransitionDate
  decide

example : ¬ privateWaterworksRegulationReplacesPredecessor 20180322 ∧
    privateWaterworksRegulationReplacesPredecessor 20180323 := by
  unfold privateWaterworksRegulationReplacesPredecessor privateWaterworksTransitionDate
  decide
